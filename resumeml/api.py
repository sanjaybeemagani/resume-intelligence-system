from flask import Flask, request, jsonify
from flask_cors import CORS
import random
from PyPDF2 import PdfReader
import io

app = Flask(__name__)
CORS(app)

# Home route
@app.route("/")
def home():
    return "Resume Intelligence API Running"


# Resume Analysis
@app.route("/analyze", methods=["POST"])
def analyze_resume():

    print("Request received")

    if "resume" not in request.files:
        return jsonify({"error": "No file uploaded"}), 400

    file = request.files["resume"]

    if file.filename == "":
        return jsonify({"error": "Empty file"}), 400

    # Extract text from PDF
    pdf_reader = PdfReader(io.BytesIO(file.read()))

    resume_text = ""

    for page in pdf_reader.pages:
        text = page.extract_text()
        if text:
            resume_text += text

    resume_text = resume_text.lower()

    print("Extracted Resume Text:")
    print(resume_text[:500])  # print first 500 characters

    # Skill keywords
    skills = [
        "python",
        "java",
        "sql",
        "machine learning",
        "data analysis",
        "flutter",
        "deep learning",
        "pandas",
        "numpy",
        "tensorflow"
    ]

    score = 0

    for skill in skills:
        if skill in resume_text:
            score += 10

    ats_score = min(score, 100)

    # Predict Role
    roles = [
        "Data Scientist",
        "Machine Learning Engineer",
        "Software Developer",
        "Data Analyst",
        "AI Engineer"
    ]

    predicted_role = random.choice(roles)

    # Company Recommendation
    companies = [
        "TCS",
        "Infosys",
        "Accenture",
        "IBM",
        "Wipro",
        "Capgemini"
    ]

    recommended = random.sample(companies, 3)

    result = {
        "ats_score": ats_score,
        "predicted_role": predicted_role,
        "recommended_companies": recommended
    }

    print("Result:", result)

    return jsonify(result)


if __name__ == "__main__":
    app.run(debug=True)