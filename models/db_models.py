from sqlalchemy import Column, Integer, String, Float, Text, DateTime, ForeignKey
from datetime import datetime, timezone
from sqlalchemy.orm import relationship
from config.database import Base


class Item(Base):
    __tablename__ = "items"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String, index=True)
    description = Column(String, nullable=True)
    price = Column(Float)

# --- Social Media Post Table အသစ် ---
class Post(Base):
    __tablename__ = "posts"

    id = Column(Integer, primary_key=True, index=True)
    author = Column(String, index=True)          # Post တင်သူနာမည်
    content = Column(Text)                       # Post စာသားအရှည်
    likes = Column(Integer, default=0)           # Like အရေအတွက် (အစမှာ 0)
    created_at = Column(DateTime, default=lambda: datetime.now(timezone.utc))

    # --- Post class ထဲမှာ ဒီတစ်ကြောင်း ထပ်ဖြည့်ပါ ---
    comments = relationship("Comment", back_populates="post", cascade="all, delete-orphan")

# --- ဖိုင်အောက်ဆုံးမှာ ဒီ Comment Table အသစ် ထည့်ပါ ---
class Comment(Base):
    __tablename__ = "comments"

    id = Column(Integer, primary_key=True, index=True)
    author = Column(String, index=True)
    text = Column(Text)
    created_at = Column(DateTime, default=lambda: datetime.now(timezone.utc))
    post_id = Column(Integer, ForeignKey("posts.id"))

    post = relationship("Post", back_populates="comments")