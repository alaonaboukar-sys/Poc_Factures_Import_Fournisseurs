from pathlib import Path

from extractor import InvoiceExtractor
from pdf_reader import extract_text_from_pdf
from ocr import extract_text_from_image
from validator import InvoiceValidator


extractor = InvoiceExtractor(model="mistral")


def process_document(file_path):

    extension = Path(file_path).suffix.lower()

    if extension == ".pdf":

        print("PDF détecté")

        text = extract_text_from_pdf(file_path)

    elif extension in [".jpg", ".jpeg", ".png"]:

        print("Image détectée")

        text = extract_text_from_image(file_path)

    else:

        raise ValueError(
            f"Format non supporté : {extension}"
        )

    result = extractor.extract(text)
    validator = InvoiceValidator()

    result = validator.validate(result)

    return result