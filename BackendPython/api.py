from fastapi import FastAPI, UploadFile, File
from import_service import ImportService
import shutil
import os
import time

app = FastAPI()

service = ImportService()


@app.post("/import")
async def import_invoice(file: UploadFile = File(...)):

    start = time.time()

    print("📄 Réception de la facture...")

    temp_path = file.filename

    with open(temp_path, "wb") as buffer:
        shutil.copyfileobj(file.file, buffer)

    print("🤖 Analyse par l'IA...")

    result = service.import_invoice(temp_path)

    duration = round(time.time() - start, 2)

    print("💾 Nettoyage...")

    os.remove(temp_path)

    print("✅ Import terminé")

    result["duration"] = duration

    return result