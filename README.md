# POC – Assistant Intelligent d'Importation Automatique de Factures Fournisseurs

## Présentation

Ce projet est un Proof of Concept (POC) développé dans le cadre d'un stage.

L'objectif est d'automatiser l'importation de factures fournisseurs dans un ERP grâce à l'intelligence artificielle.

L'utilisateur sélectionne une facture (PDF ou image) depuis une application Windows. La facture est ensuite envoyée vers un moteur Python qui extrait automatiquement les informations importantes avant de les intégrer dans la base de données de l'ERP.

---

## Fonctionnalités

* Import de factures PDF
* Support des images de factures
* OCR automatique
* Extraction des données par IA (Ollama + Mistral)
* Validation des données extraites
* Recherche automatique du fournisseur
* Création automatique d'un fournisseur inconnu
* Recherche automatique des produits
* Création automatique des produits inconnus
* Création de la facture dans la base MySQL
* Création des lignes de facture
* Interface utilisateur Windows Forms (.NET 10)
* API REST développée avec FastAPI

---

## Architecture

Windows Forms (.NET)

↓

FastAPI

↓

Traitement Python

↓

Extraction IA (Ollama)

↓

Validation

↓

ERP Mapper

↓

MySQL

---

## Technologies utilisées

### Backend

* Python 3.11
* FastAPI
* PyMySQL
* pdfplumber
* pytesseract
* Ollama
* Mistral

### Frontend

* C#
* Windows Forms
* .NET 10

### Base de données

* MySQL
* phpMyAdmin

---

## Auteur

Projet réalisé par :

ALAONA ALHADJI BOUKAR ABBA

Étudiant en Business Information Systems (BIS)

Faculté des Sciences Économiques et de Gestion de Nabeul (FSEGN)

---

## Encadrement

Proof of Concept réalisé dans le cadre d'un stage de fin d'année.
