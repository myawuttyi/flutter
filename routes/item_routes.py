from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from typing import List

from config.database import get_db
from models.schemas import ItemCreate, ItemUpdate, ItemResponse
from controllers import item_controller

router = APIRouter(prefix="/items", tags=["Items"])

# POST /items/ - Item အသစ်ထည့်ရန်
@router.post("/", response_model=ItemResponse, status_code=status.HTTP_201_CREATED)
def add_item(item: ItemCreate, db: Session = Depends(get_db)):
    return item_controller.create_item(db=db, item=item)

# GET /items/ - Item အားလုံးကြည့်ရန်
@router.get("/", response_model=List[ItemResponse])
def read_items(db: Session = Depends(get_db)):
    return item_controller.get_all_items(db=db)

# GET /items/{item_id} - ID ဖြင့် Item တစ်ခုချင်းကြည့်ရန်
@router.get("/{item_id}", response_model=ItemResponse)
def read_single_item(item_id: int, db: Session = Depends(get_db)):
    db_item = item_controller.get_item_by_id(db=db, item_id=item_id)
    if db_item is None:
        raise HTTPException(status_code=404, detail="Item ရှာမတွေ့ပါ")
    return db_item

# PUT /items/{item_id} - ID ဖြင့် Item ကို ပြင်ဆင်ရန်
@router.put("/{item_id}", response_model=ItemResponse)
def edit_item(item_id: int, item: ItemUpdate, db: Session = Depends(get_db)):
    updated_item = item_controller.update_item(db=db, item_id=item_id, item_data=item)
    if updated_item is None:
        raise HTTPException(status_code=404, detail="ပြင်ဆင်မည့် Item ရှာမတွေ့ပါ")
    return updated_item

# DELETE /items/{item_id} - ID ဖြင့် Item ကို ဖျက်ရန်
@router.delete("/{item_id}", status_code=status.HTTP_200_OK)
def remove_item(item_id: int, db: Session = Depends(get_db)):
    is_deleted = item_controller.delete_item(db=db, item_id=item_id)
    if not is_deleted:
        raise HTTPException(status_code=404, detail="ဖျက်မည့် Item ရှာမတွေ့ပါ")
    return {"message": f"Item ID {item_id} ကို အောင်မြင်စွာ ဖျက်ပြီးပါပြီ"}