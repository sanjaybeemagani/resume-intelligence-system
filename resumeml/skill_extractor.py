skills_db = [
    "python","java","c++","sql","machine learning","deep learning",
    "tensorflow","pytorch","pandas","numpy","power bi","tableau",
    "excel","react","angular","html","css","javascript","flutter",
    "dart","aws","docker","kubernetes","nlp","data analysis"
]

def extract_skills(text):

    text = text.lower()
    found_skills = []

    for skill in skills_db:
        if skill in text:
            found_skills.append(skill)

    return " ".join(found_skills)