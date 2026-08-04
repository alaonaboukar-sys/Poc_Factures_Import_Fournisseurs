import requests
import json
from prompt import PROMPT
import time

class InvoiceExtractor:
    
    def __init__(self, model="mistral"):
        self.model = model
        self.url = "http://localhost:11434/api/generate"

    def extract(self, text: str):
        prompt = PROMPT.replace("{text}", text)
        start = time.time()
        response = requests.post(
            self.url,
            json={
                "model": self.model,
                "prompt": prompt,
                "stream": False
            }
        )
        end = time.time()
        
        print(f"Temps Ollama : {end - start:.2f} secondes")


        raw = response.json()["response"]

        return self._parse_json(raw)

    def _parse_json(self, text):
        try:
            start = text.find("{")
            end = text.rfind("}") + 1

            json_str = text[start:end]
            data = json.loads(json_str)

            return self._validate(data)

        except:
            return {
                "error": "invalid_json",
                "raw": text
            }

    def _validate(self, data):
     return {
    "numero": data.get("numero"),
    "date": data.get("date"),
    "fournisseur": data.get("fournisseur"),
    "client":data.get("client"),
    "devise": data.get("devise"),
    "total_ht": data.get("total_ht"),
    "total_tva": data.get("total_tva"),
    "total_ttc": data.get("total_ttc"),
    "lignes": data.get("lignes", [])
}