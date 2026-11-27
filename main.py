from fastapi import FastAPI
from config.database import engine, Base
from config.settings import settings
from routes import item_routes
from routes import item_routes, post_routes

# Database Table များ မရှိသေးပါက အလိုအလျောက် ဖန်တီးပေးရန်
Base.metadata.create_all(bind=engine)

app = FastAPI(title=settings.app_name)

# Route များကို App ထဲသို့ ချိတ်ဆက်ခြင်း
app.include_router(item_routes.router)
app.include_router(post_routes.router)

@app.get("/")
def root():
    return {"message": f"Welcome to {settings.app_name}"}