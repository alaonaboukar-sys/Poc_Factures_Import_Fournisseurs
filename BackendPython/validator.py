class InvoiceValidator:

    def validate(self, data):

        warnings = []

        # Vérification des champs obligatoires
        self.check_required_fields(data, warnings)

        # Vérification cohérence HT + TVA = TTC
        self.check_totals(data, warnings)

        # Vérification cohérence lignes / total HT
        self.check_lines(data, warnings)

        # Détection de montants suspects
        self.check_suspicious_amounts(data, warnings)

        # Calcul score qualité
        score = self.calculate_score(warnings)

        data["quality_score"] = score
        data["warnings"] = warnings

        return data

    def check_required_fields(self, data, warnings):

        required_fields = [
            "numero",
            "date",
            "fournisseur"
        ]

        for field in required_fields:

            if not data.get(field):
                warnings.append(f"{field} manquant")

    def check_totals(self, data, warnings):

        ht = data.get("total_ht")
        tva = data.get("total_tva")
        ttc = data.get("total_ttc")

        if ht is not None and tva is not None and ttc is not None:

            calculated = round(ht + tva, 2)

            if abs(calculated - ttc) > 0.05:

                warnings.append(
                    f"Incohérence des totaux : {ht} + {tva} != {ttc}"
                )

    def check_lines(self, data, warnings):

        lignes = data.get("lignes", [])

        if not lignes:
            return

        total_lignes = 0

        for ligne in lignes:

            montant = ligne.get("total")

            if isinstance(montant, (int, float)):
                total_lignes += montant

        total_ht = data.get("total_ht")

        if total_ht is not None:

            if abs(total_lignes - total_ht) > 1:

                warnings.append(
                    "Somme des lignes différente du total HT"
                )

    def check_suspicious_amounts(self, data, warnings):

        # Totaux généraux

        for field in ["total_ht", "total_tva", "total_ttc"]:

            value = data.get(field)

            if isinstance(value, (int, float)):

                if value > 1_000_000:

                    warnings.append(
                        f"Montant très élevé détecté dans {field} : {value}"
                    )

        # Lignes

        lignes = data.get("lignes", [])

        for i, ligne in enumerate(lignes, start=1):

            prix = ligne.get("prix_unitaire")
            total = ligne.get("total")

            if isinstance(prix, (int, float)):

                if prix > 10000:

                    warnings.append(
                        f"Ligne {i} : prix unitaire suspect ({prix})"
                    )

            if isinstance(total, (int, float)):

                if total > 100000:

                    warnings.append(
                        f"Ligne {i} : total suspect ({total})"
                    )

    def calculate_score(self, warnings):

        score = 100

        score -= len(warnings) * 10

        if score < 0:
            score = 0

        return score