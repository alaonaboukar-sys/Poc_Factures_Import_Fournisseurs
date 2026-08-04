from rapidfuzz import process

from repository import Repository


class ERPMapper:

    def __init__(self):

        self.repo = Repository()

    def resolve_supplier(self, supplier_name):

        # 1. Recherche exacte
        supplier = self.repo.find_supplier_by_name(supplier_name)

        if supplier is not None:

            print("✓ Fournisseur trouvé exactement")

            return supplier

        # 2. Recherche approximative
        suppliers = self.repo.get_all_suppliers()

        names = [s["name"] for s in suppliers]

        result = process.extractOne(supplier_name, names)

        if result:

            best_name, score, index = result

            print(f"Meilleure correspondance : {best_name}")
            print(f"Score : {score}")

            if score >= 85:

                print("✓ Fournisseur associé")

                return suppliers[index]

        # 3. Création automatique

        print("Création d'un nouveau fournisseur...")

        new_id = self.repo.create_supplier(supplier_name)

        return self.repo.find_supplier_by_id(new_id)
    def resolve_product(self, description, price):

        # Recherche exacte
        product = self.repo.find_product_by_name(description)

        if product:

            print("✓ Produit trouvé exactement")

            return product

        # Recherche approximative
        products = self.repo.get_all_products()

        names = [p["name"] for p in products]

        result = process.extractOne(description, names)

        if result:

            best_name, score, index = result

            print(f"Produit proche : {best_name}")
            print(f"Score : {score}")

            if score >= 80:

                return products[index]

        print("Création automatique du produit")

        new_id = self.repo.create_product(description, price)

        return self.repo.find_product_by_id(new_id)