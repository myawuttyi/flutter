from sqlalchemy.orm import Session
from models.db_models import Item
from models.schemas import ItemCreate, ItemUpdate

# 1. Item အသစ်ဖန်တီးခြင်း (Create)
def create_item(db: Session, item: ItemCreate):
    db_item = Item(**item.model_dump())
    db.add(db_item)
    db.commit()
    db.refresh(db_item)
    return db_item

# 2. Item အားလုံးကို ပြန်ဆွဲထုတ်ခြင်း (Read All)
def get_all_items(db: Session):
    return db.query(Item).all()

# 3. ID ဖြင့် Item တစ်ခုတည်းကို ရှာဖွေခြင်း (Read One)
def get_item_by_id(db: Session, item_id: int):
    return db.query(Item).filter(Item.id == item_id).first()

# 4. ID ဖြင့် Item ကို ပြင်ဆင်ခြင်း (Update)
def update_item(db: Session, item_id: int, item_data: ItemUpdate):
    db_item = db.query(Item).filter(Item.id == item_id).first()
    if not db_item:
        return None
    
    # User ပို့လိုက်သည့် field များကိုသာ ယူပြီး ပြင်ဆင်ခြင်း (exclude_unset=True)
    update_dict = item_data.model_dump(exclude_unset=True)
    for key, value in update_dict.items():
        setattr(db_item, key, value)
        
    db.commit()
    db.refresh(db_item)
    return db_item

# 5. ID ဖြင့် Item ကို ဖျက်ခြင်း (Delete)
def delete_item(db: Session, item_id: int):
    db_item = db.query(Item).filter(Item.id == item_id).first()
    if not db_item:
        return False
        
    db.delete(db_item)
    db.commit()
    return True