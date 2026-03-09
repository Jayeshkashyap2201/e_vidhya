from fastapi import FastAPI
from pydantic import BaseModel
import uvicorn

app = FastAPI()

class Student(BaseModel):
    name: str
    class_name: str
    attendence: int
students= []
@app.post("/students")
def AddStudebts(student : Student):
    students.append(students);
    return {"message" : students}