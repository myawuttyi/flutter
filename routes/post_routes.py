from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from typing import List

from config.database import get_db
from models.schemas import PostCreate, PostResponse, CommentCreate, CommentResponse # ဖြည့်ပါ
from controllers import post_controller

router = APIRouter(prefix="/posts", tags=["Social Media Posts"])

# POST /posts/ - Post အသစ်တင်ရန်
@router.post("/", response_model=PostResponse, status_code=status.HTTP_201_CREATED)
def create_new_post(post: PostCreate, db: Session = Depends(get_db)):
    return post_controller.create_post(db=db, post=post)

# GET /posts/ - News Feed (Post အားလုံးကြည့်ရန်)
@router.get("/", response_model=List[PostResponse])
def read_news_feed(db: Session = Depends(get_db)):
    return post_controller.get_all_posts(db=db)

# POST /posts/{post_id}/like - Post ကို Like နှိပ်ရန်
@router.post("/{post_id}/like", response_model=PostResponse)
def add_like_to_post(post_id: int, db: Session = Depends(get_db)):
    liked_post = post_controller.like_post(db=db, post_id=post_id)
    if liked_post is None:
        raise HTTPException(status_code=404, detail="Post ရှာမတွေ့ပါ")
    return liked_post

# DELETE /posts/{post_id} - Post ဖျက်ရန်
@router.delete("/{post_id}", status_code=status.HTTP_200_OK)
def remove_post(post_id: int, db: Session = Depends(get_db)):
    is_deleted = post_controller.delete_post(db=db, post_id=post_id)
    if not is_deleted:
        raise HTTPException(status_code=404, detail="ဖျက်မည့် Post ရှာမတွေ့ပါ")
    return {"message": "Post ကို ဖျက်ပြီးပါပြီ"}

@router.post("/{post_id}/comments", response_model=CommentResponse, status_code=status.HTTP_201_CREATED)
def create_comment_for_post(post_id: int, comment: CommentCreate, db: Session = Depends(get_db)):
    new_comment = post_controller.add_comment(db=db, post_id=post_id, comment=comment)
    if new_comment is None:
        raise HTTPException(status_code=404, detail="Comment ရေးမည့် Post ရှာမတွေ့ပါ")
    return new_comment

@router.delete("/comments/{comment_id}", status_code=status.HTTP_200_OK)
def remove_comment(comment_id: int, db: Session = Depends(get_db)):
    is_deleted = post_controller.delete_comment(db=db, comment_id=comment_id)
    if not is_deleted:
        raise HTTPException(status_code=404, detail="ဖျက်မည့် Comment ရှာမတွေ့ပါ")
    return {"message": "Comment ကို ဖျက်ပြီးပါပြီ"}