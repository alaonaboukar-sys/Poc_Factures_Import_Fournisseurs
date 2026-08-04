from datetime import datetime


class InvoiceRepository:

    def __init__(self, conn):

        self.conn = conn

    def create_invoice(self, invoice, supplier):

        cursor = self.conn.cursor()

        sql = """
        INSERT INTO purchase_invoice
        (
            code,
            reference,
            date,
            create_date,
            partner,
            total_amount,
            validated,
            memo
        )
        VALUES
        (%s,%s,%s,%s,%s,%s,%s,%s)
        """

        values = (
            invoice["numero"],
            invoice["numero"],
            invoice["date"],
            datetime.now(),
            supplier["Id"],
            invoice["total_ttc"],
            0,
            "Import automatique IA"
        )

        cursor.execute(sql, values)

        invoice_id = cursor.lastrowid

        cursor.close()

        return invoice_id

    def create_invoice_line(self, invoice_id, product, line):

        cursor = self.conn.cursor()

        sql = """
        INSERT INTO purchase_invoice_line
        (
            piece,
            product,
            description,
            quantity,
            price,
            discount,
            vat
        )
        VALUES
        (%s,%s,%s,%s,%s,%s,%s)
        """

        values = (
            invoice_id,
            product["Id"],
            line["description"],
            line["quantite"],
            line["prix_unitaire"],
            0,
            product["vat"]
        )

        cursor.execute(sql, values)

        cursor.close()