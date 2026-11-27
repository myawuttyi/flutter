from sqlalchemy.orm import Session
from models.db_models import Post
from models.schemas import PostCreate, PostUpdate
from models.db_models import Post, Comment # Comment ဖြည့်ပါ
from models.schemas import PostCreate, PostUpdate, CommentCreate # CommentCreate ဖြည့်ပါ

# 1. Post အသစ်တင်ခြင်း
def create_post(db: Session, post: PostCreate):
    db_post = Post(**post.model_dump())
    db.add(db_post)
    db.commit()
    db.refresh(db_post)
    return db_post

# 2. News Feed (နောက်ဆုံးတင်တဲ့ Post ကို အပေါ်ဆုံးမှာ ပြရန်)
def get_all_posts(db: Session):
    return db.query(Post).order_by(Post.created_at.desc()).all()

# 3. Post တစ်ခုချင်း ကြည့်ရန်
def get_post_by_id(db: Session, post_id: int):
    return db.query(Post).filter(Post.id == post_id).first()

# 4. Post ကို Like နှိပ်ခြင်း (+1 တိုးပေးမည်)
def like_post(db: Session, post_id: int):
    db_post = db.query(Post).filter(Post.id == post_id).first()
    if not db_post:
        return None
    db_post.likes += 1
    db.commit()
    db.refresh(db_post)
    return db_post

# 5. Post ဖျက်ခြင်း
def delete_post(db: Session, post_id: int):
    db_post = db.query(Post).filter(Post.id == post_id).first()
    if not db_post:
        return False
    db.delete(db_post)
    db.commit()
    return True

# --- ဖိုင်အောက်ဆုံးမှာ ဒီ (၂) ခု ဆက်ရေးပါ ---
def add_comment(db: Session, post_id: int, comment: CommentCreate):
    db_post = db.query(Post).filter(Post.id == post_id).first()
    if not db_post:
        return None
        
    db_comment = Comment(**comment.model_dump(), post_id=post_id)
    db.add(db_comment)
    db.commit()
    db.refresh(db_comment)
    return db_comment

def delete_comment(db: Session, comment_id: int):
    db_comment = db.query(Comment).filter(Comment.id == comment_id).first()
    if not db_comment:
        return False
    db.delete(db_comment)
    db.commit()
    return True