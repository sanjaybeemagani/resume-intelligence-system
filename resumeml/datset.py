import pandas as pd
from pathlib import Path

# Load dataset
data = pd.read_csv(Path(__file__).with_name("Resume.csv"))

# Keep required columns
data = data[["Resume_str", "Category"]]

# Rename columns
data.columns = ["text", "role"]

# Clean role column
data["role"] = data["role"].str.strip().str.lower()

# Technical categories present in your dataset
tech_roles = [
    "information-technology",
    "engineering",
    "digital-media",
    "designer"
]

# Filter only tech resumes
data = data[data["role"].isin(tech_roles)]

# Clean text
data["text"] = data["text"].str.lower()

# Remove duplicates
data = data.drop_duplicates()

# Reset index
data = data.reset_index(drop=True)

# Save dataset
data.to_csv("training_dataset.csv", index=False)

print("Dataset prepared successfully")
print("Total rows:", len(data))
print("\nRole distribution:\n")
print(data["role"].value_counts())