# Retail Analytics on Microsoft Fabric

An end-to-end project: raw e-commerce files to a secured Power BI semantic model.

## Architecture

```mermaid
flowchart LR
    A[CSV files on GitHub] --> B[Python notebook<br/>run by a pipeline]
    B --> C[Lakehouse<br/>Bronze]
    C --> D[dbt on Warehouse<br/>Silver]
    D --> E[dbt on Warehouse<br/>Gold]
    E --> F[Power BI semantic model<br/>Direct Lake]
```

## What is inside

| Folder or file | Content |
|---|---|
| `data/` | Source CSV files |
| `notebooks/` | Ingestion and Bronze table code |
| `dbt/` | Models, tests, macro |
| `powerbi/` | DAX measures and security rule |
| `data_dictionary.md` | Semantic model tables, columns, measures and relationships |

## Highlights

- **Medallion layers:** Bronze (raw), Silver (typed and cleaned), Gold (business ready)
- **Data quality:** dbt tests on staging and Gold, plus a custom row count test
- **Reconciliation:** paid value compared with ordered value for every order
- **Lineage:** dbt sources and refs
- **Security:** row-level security by customer state, tested with a fixed identity connection

## Finding: do payments match orders?

Ordered value is item price plus freight. A match means a gap of at most R$0.01.

| Status | Orders | Share |
|---|---|---|
| Matched | 98,362 | 98.9% |
| No items | 775 | 0.8% |
| Mismatch | 303 | 0.3% |
| No payment | 1 | under 0.01% |

- 767 of the 775 orders without items are unavailable or canceled.
- 264 mismatches paid more than the order value and 39 paid less.
- 94.3% of the "paid more" orders used instalments, compared with 51.4% of matched orders.

This is consistent with instalment interest explaining most overpayments. It is an association, not proof, because the data has no interest field.

## Screenshots

### dbt lineage
![dbt lineage](screenshots/lineage.png)

### Star schema
![Star schema](screenshots/star_schema.png)

### Row-level security: all states
![All states](screenshots/rls_all.png)

### Row-level security: Sales_SP role
![SP only](screenshots/rls_sp.png)

## Problems I solved

| Problem | Solution |
|---|---|
| The pipeline copy activity was refused access to the source URL | Moved the download into a Python notebook that the pipeline runs |
| "Test as role" does not work with single sign-on | Switched the model to a fixed identity connection |
| Git integration was disabled by the organisation | Versioned the code in GitHub manually |

## Limitations and next steps

- No automated CI/CD
- The pipeline runs ingestion only; dbt is run from the dbt job
- Reviews and sellers are loaded to Bronze but not yet modelled
- The cause of the 39 underpayments is unknown

## Data credit

Brazilian E-Commerce Public Dataset by Olist
Source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
The files in `data/` are unmodified, except that the geolocation file is left out.
