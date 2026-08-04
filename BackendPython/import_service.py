from processor import process_document
from erp_mapper import ERPMapper
from invoice_repostory import InvoiceRepository
from db import get_connection
class ImportService:

    def __init__(self):
        
        self.mapper = ERPMapper()

    def import_invoice(self, filepath):

        conn = get_connection()

        try:

            repository = InvoiceRepository(conn)

            invoice = process_document(filepath)

            supplier = self.mapper.resolve_supplier(
                invoice["fournisseur"]
            )

            if supplier is None:
                raise Exception("Fournisseur introuvable")

            invoice_id = repository.create_invoice(
                invoice,
                supplier
            )

            imported_products = 0
            missing_products = []

            for line in invoice["lignes"]:

                product = self.mapper.resolve_product(
                    line["description"],
                    line["prix_unitaire"]
                )

                if product is None:

                    missing_products.append(
                        line["description"]
                    )

                    continue

                repository.create_invoice_line(
                    invoice_id,
                    product,
                    line
                )

                imported_products += 1

            conn.commit()

            return {

                "success": True,

                "invoice_id": invoice_id,

                "supplier": supplier["name"],

                "products_imported": imported_products,

                "products_missing": missing_products

            }

        except Exception as e:

            conn.rollback()

            return {

                "success": False,

                "error": str(e)

            }

        finally:

            conn.close()