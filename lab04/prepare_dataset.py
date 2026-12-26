import pandas as pd

df = pd.read_csv("data/images/metadata/images.csv.gz")
df = df[(df["width"] >= 1000) & (df["height"] >= 1000)]
image_paths = ("data/images/small/" + df["path"]).tolist()
