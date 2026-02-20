import json
import os

def read_file(path):
    try:
        with open(path, 'r') as f:
            return f.read()
    except FileNotFoundError:
        return f"File not found: {path}"

data = {
    "PartA": {
        "title": "Part A: ER Model",
        "type": "markdown",
        "content": read_file("PartA/er_model.md")
    },
    "PartB_Schema": {
        "title": "Part B: SQL Schema",
        "type": "sql",
        "content": read_file("PartB/schema.sql")
    },
    "PartB_Queries": {
        "title": "Part B: SQL Queries",
        "type": "sql",
        "content": read_file("PartB/queries.sql")
    },
    "PartC": {
        "title": "Part C: Processing",
        "type": "markdown",
        "content": read_file("PartC/processing.md")
    },
    "PartD_Report": {
        "title": "Part D: Research Report",
        "type": "markdown",
        "content": read_file("PartD/report.md")
    },
    "PartD_Queries": {
        "title": "Part D: MongoDB Queries",
        "type": "javascript",
        "content": read_file("PartD/mongo_queries.js")
    }
}

js_content = f"const PROJECT_DATA = {json.dumps(data, indent=2)};"

with open("Frontend/data.js", "w") as f:
    f.write(js_content)

print("Frontend/data.js generated successfully.")
