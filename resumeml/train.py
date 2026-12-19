import pandas as pd
import pickle
from pathlib import Path

from sklearn.model_selection import train_test_split
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.preprocessing import LabelEncoder
from sklearn.metrics import accuracy_score

from xgboost import XGBClassifier


# -------------------------
# Load Dataset
# -------------------------

data = pd.read_csv(Path(__file__).with_name("AI_Resume_Screening.csv"))

print("Dataset Loaded")
print("Total rows:", len(data))


# -------------------------
# Input and Output
# -------------------------

X = data["Skills"]
y = data["Job Role"]


# -------------------------
# Encode Job Roles
# -------------------------

encoder = LabelEncoder()
y_encoded = encoder.fit_transform(y)


# -------------------------
# TF-IDF Vectorization
# -------------------------

vectorizer = TfidfVectorizer()

X_vector = vectorizer.fit_transform(X)


# -------------------------
# Train Test Split
# -------------------------

X_train, X_test, y_train, y_test = train_test_split(
    X_vector,
    y_encoded,
    test_size=0.2,
    random_state=42
)


# -------------------------
# Train Model
# -------------------------

model = XGBClassifier()

model.fit(X_train, y_train)


# -------------------------
# Accuracy
# -------------------------

y_pred = model.predict(X_test)

accuracy = accuracy_score(y_test, y_pred)

print("Model Accuracy:", accuracy)


# -------------------------
# Save Model Files
# -------------------------

pickle.dump(model, open("model.pkl", "wb"))
pickle.dump(vectorizer, open("tfidf.pkl", "wb"))
pickle.dump(encoder, open("label_encoder.pkl", "wb"))

print("Model saved successfully")