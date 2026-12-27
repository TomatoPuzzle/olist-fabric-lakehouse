# Fabric notebook nb_ingest_olist (default lakehouse: lh_bronze)
import os
import requests

# Cell 1: download the raw files
base = "https://raw.githubusercontent.com/TomatoPuzzle/olist-fabric-lakehouse/main/data/"
folder = "/lakehouse/default/Files/raw/"
os.makedirs(folder, exist_ok=True)

names = ["customers", "order_items", "order_payments",
         "order_reviews", "orders", "products", "sellers"]
files = [f"olist_{n}_dataset.csv" for n in names]
files.append("product_category_name_translation.csv")

for file in files:
    response = requests.get(base + file, timeout=120)
    response.raise_for_status()
    with open(folder + file, "wb") as f:
        f.write(response.content)
    print("Saved:", file)

# Cell 2: build the Bronze tables
for file in files:
    name = file.replace("olist_", "").replace("_dataset", "").replace(".csv", "")
    df = (spark.read
          .option("header", True)
          .option("multiLine", True)
          .option("escape", '"')
          .csv("Files/raw/" + file))
    df = df.toDF(*[c.lstrip("\ufeff") for c in df.columns])
    table = "dbo.bronze_" + name
    df.write.mode("overwrite").saveAsTable(table)
    print(table, spark.table(table).count())
