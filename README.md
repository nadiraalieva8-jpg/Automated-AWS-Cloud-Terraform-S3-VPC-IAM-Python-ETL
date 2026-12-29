# Automated AWS Cloud Infrastructure & CBU Exchange Rate ETL Pipeline

An end-to-end Cloud & Data Engineering project that provisions AWS infrastructure using **Terraform (Infrastructure as Code)**, extracts daily currency exchange rates from the **Central Bank of Uzbekistan (CBU) REST API** via **Python**, and automates code validation through **GitHub Actions (CI/CD)**.

## Architecture & Tech Stack
* **Cloud Infrastructure (AWS):** Amazon S3 (Data Lake), VPC (Isolated Networking), IAM (Least-Privilege Access Roles)
* **Infrastructure as Code (IaC):** Terraform (`terraform/main.tf`)
* **CI/CD Automation:** GitHub Actions (`.github/workflows/ci-cd.yml`)
* **Data Extraction & Processing:** Python 3.11 (`scripts/cbu_etl.py`), REST APIs, JSON

## Project Structure
* `terraform/main.tf` — Provisions the private S3 bucket (with public access blocked), custom VPC, and IAM execution role.
* `scripts/cbu_etl.py` — Fetches, cleans, and structures exchange rates (USD, EUR, RUB, GBP) from the official CBU API.
* `.github/workflows/ci-cd.yml` — Automated pipeline that runs `terraform validate` and Python syntax checks on every push.
