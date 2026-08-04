from db import get_connection
from rapidfuzz import process

class Repository:

    def find_supplier_by_name(self, name):

        conn = get_connection()

        try:

            with conn.cursor() as cursor:

                sql = """
                    SELECT *
                    FROM commercial_partner
                    WHERE name = %s
                """

                cursor.execute(sql, (name,))

                return cursor.fetchone()

        finally:

            conn.close()


    def find_product_by_name(self, name):

        conn = get_connection()

        try:

            with conn.cursor() as cursor:

                sql = """
                    SELECT *
                    FROM commercial_product
                    WHERE name = %s
                """

                cursor.execute(sql, (name,))

                return cursor.fetchone()

        finally:

            conn.close()
    def create_supplier(self, name):

        conn = get_connection()

        try:

             with conn.cursor() as cursor:

                sql = """
                    INSERT INTO commercial_partner
                    (name, supplier)
                    VALUES (%s, 1)
                    """

                cursor.execute(sql, (name,))

                conn.commit()

                return cursor.lastrowid

        finally:

                conn.close()        
    def get_all_suppliers(self):

        conn = get_connection()

        try:

            with conn.cursor() as cursor:

                cursor.execute("""
                    SELECT *
                    FROM commercial_partner
                    WHERE supplier = 1
                """)

                return cursor.fetchall()

        finally:

            conn.close()
    def find_supplier_by_id(self, supplier_id):

        conn = get_connection()

        try:

            with conn.cursor() as cursor:

                sql = """
                SELECT *
                FROM commercial_partner
                WHERE Id=%s
                """

                cursor.execute(sql, (supplier_id,))

                return cursor.fetchone()

        finally:

            conn.close()
    def get_all_products(self):

        conn = get_connection()

        try:

            with conn.cursor() as cursor:

                cursor.execute("""
                    SELECT *
                    FROM commercial_product
                """)

                return cursor.fetchall()

        finally:

            conn.close()
    def find_product_by_id(self, product_id):

        conn = get_connection()

        try:

            with conn.cursor() as cursor:

                cursor.execute("""
                    SELECT *
                    FROM commercial_product
                    WHERE Id=%s
                """, (product_id,))

                return cursor.fetchone()

        finally:

            conn.close()
    def find_product_by_id(self, product_id):

        conn = get_connection()

        try:

            with conn.cursor() as cursor:

                cursor.execute("""
                    SELECT *
                    FROM commercial_product
                    WHERE Id=%s
                """, (product_id,))

                return cursor.fetchone()

        finally:

            conn.close()
    def create_product(self, name, price):

        conn = get_connection()

        try:

            with conn.cursor() as cursor:

                cursor.execute("""
                    INSERT INTO commercial_product
                    (name, price_purchase)
                    VALUES (%s,%s)
                """, (name, price))

                conn.commit()

                return cursor.lastrowid

        finally:

            conn.close()