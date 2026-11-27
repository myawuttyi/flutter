from pydantic import BaseModel, ConfigDict
from typing import Optional
from datetime import datetime
from typing import Optional, List # List ဖြည့်ပါ

# Data အသစ်ထည့်ရန် (Create)
class ItemCreate(BaseModel):
    name: str
    description: Optional[str] = None
    price: float

# Data ပြင်ဆင်ရန် (Update - ပြင်ချင်သည့် field ကိုသာ ရွေးပို့နိုင်ရန် Optional ထားသည်)
class ItemUpdate(BaseModel):
    name: Optional[str] = None
    description: Optional[str] = None
    price: Optional[float] = None

# Data ပြန်ထုတ်ပေးရန် (Response)
class ItemResponse(ItemCreate):
    id: int

    model_config = ConfigDict(from_attributes=True)

# --- PostResponse အပေါ်မှာ ဒီ Comment Schemas (၂) ခု အသစ်ထည့်ပါ ---
class CommentCreate(BaseModel):
    author: str
    text: str

class CommentResponse(BaseModel):
    id: int
    author: str
    text: str
    post_id: int
    created_at: datetime

    model_config = ConfigDict(from_attributes=True)

    # --- Social Media Post Schemas အသစ် ---
class PostCreate(BaseModel):
    author: str
    content: str

class PostUpdate(BaseModel):
    content: Optional[str] = None

class PostResponse(BaseModel):
    id: int
    author: str
    content: str
    likes: int
    created_at: datetime
    comments: List[CommentResponse] = [] # ဒီတစ်ကြောင်း ဖြည့်ပါ

    model_config = ConfigDict(from_attributes=True)