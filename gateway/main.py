from fastapi import FastAPI

app = FastAPI(title="iii Assignment API")

@app.get("/")
def root():
    return {"message": "API Gateway Running"}

@app.get("/health")
def health():
    return {"status": "ok"}