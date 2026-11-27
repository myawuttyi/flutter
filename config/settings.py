from pydantic_settings import BaseSettings, SettingsConfigDict

class Settings(BaseSettings):
    app_name: str = "FastAPI App"
    database_url: str

    # .env ဖိုင်ကို ဖတ်ရန်နှင့် အပိုပါလာသော variable များကို လျစ်လျူရှုရန်
    model_config = SettingsConfigDict(env_file=".env", extra="ignore")

settings = Settings()