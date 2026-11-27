from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker, declarative_base
from config.settings import settings

# SQLite အတွက် check_same_thread=False ထည့်ပေးရပါမယ်
engine = create_engine(
    settings.database_url, connect_args={"check_same_thread": False}
)

SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base = declarative_base()

# API တစ်ခုခေါ်တိုင်း Database Session ဖွင့်ပေးပြီး ပြီးရင် ပြန်ပိတ်ပေးမယ့် function
def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()