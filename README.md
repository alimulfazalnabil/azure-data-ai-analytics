# # Enterprise Business Data & AI Analytics Platform on Azure

A production-grade cloud analytics and machine learning platform engineered to consolidate siloed operational data into real-time business intelligence and predictive AI insights.

## 📐 Architecture Topology

```
[Operational Sources] ➔ [Azure Data Factory] ➔ [Azure Data Lake Gen2 (Bronze/Silver/Gold)] ➔ [Synapse Analytics Spark Pools] ➔ [Azure ML / OpenAI Models] ➔ [Power BI Dashboards]
```

## 🚀 Key Features

- **Medallion Architecture:** Multi-tier storage zones (Bronze raw data, Silver cleansed data, Gold aggregated analytics).
- **Automated Ingestion:** Scalable data pipelines orchestrated via Azure Data Factory with managed virtual networks.
- **Predictive Machine Learning:** Integrated Python-based machine learning pipelines for automated retail demand forecasting and inventory optimization.
- **Declarative Infrastructure:** Fully automated Terraform provisioning with secure, OIDC-based CI/CD deployment via GitHub Actions.
- **Governed Security:** System-assigned managed identities with least-privilege RBAC role assignments between Data Factory, Synapse, and the Data Lake.
- **Executive Reporting:** Gold-zone curated datasets designed for direct consumption by Power BI dashboards.

## 📂 Repository Structure

```
azure-data-ai-analytics/
├── .github/
│   └── workflows/
│       └── data-platform-deploy.yml   # CI/CD for infrastructure and pipelines
├── terraform/
│   ├── modules/
│   │   ├── datalake/                  # Storage Account with Hierarchical Namespace (Gen2)
│   │   ├── data_factory/              # ADF instance with managed identity
│   │   └── synapse/                   # Synapse Workspace & Spark pools
│   └── environments/
│       └── prod/
│           ├── backend.tf
│           ├── main.tf
│           ├── variables.tf
│           └── terraform.tfvars
├── ml/
│   ├── demand_forecasting.py          # Python script for ML forecasting model
│   └── requirements.txt
└── README.md
```

## 🧱 Infrastructure (Terraform)

| Module | Purpose |
| --- | --- |
| `terraform/modules/datalake` | Provisions an ADLS Gen2 storage account with hierarchical namespace and Bronze/Silver/Gold filesystems. |
| `terraform/modules/data_factory` | Provisions Azure Data Factory with a managed virtual network and system-assigned identity. |
| `terraform/modules/synapse` | Provisions a Synapse Analytics workspace backed by the Gold zone, plus an autoscaling Spark pool. |

The `terraform/environments/prod` root module wires these together, granting Data Factory and Synapse **Storage Blob Data Contributor** access to the data lake via RBAC.

### Deploying

```bash
cd terraform/environments/prod
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

> The `sql_administrator_login_password` variable is intentionally excluded from `terraform.tfvars`. Supply it via `TF_VAR_sql_administrator_login_password` or a CI/CD secret.

## 🤖 Machine Learning — Demand Forecasting

[`ml/demand_forecasting.py`](ml/demand_forecasting.py) trains a `RandomForestRegressor` on simulated historical sales and inventory data (representative of a Gold-zone dataset) to predict next-period product demand and generate restocking recommendations.

```bash
cd ml
pip install -r requirements.txt
python demand_forecasting.py
```

## 🔄 CI/CD Pipeline

[`.github/workflows/data-platform-deploy.yml`](.github/workflows/data-platform-deploy.yml) automatically formats, validates, plans, and applies the Terraform configuration on every push to `main` that touches the `terraform/` directory, authenticating to Azure via OIDC (no long-lived secrets).

## 🛠️ Tech Stack

- **Infrastructure as Code:** Terraform, GitHub Actions (OIDC)
- **Data Platform:** Azure Data Lake Storage Gen2, Azure Data Factory, Azure Synapse Analytics (Spark Pools)
- **AI/ML:** Python, scikit-learn, Azure ML / Azure OpenAI
- **Business Intelligence:** Power BI