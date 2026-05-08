import kagglehub
import shutil
import os
from datetime import datetime

print(f"[{datetime.now()}] Downloading...")
path = kagglehub.dataset_download("fronkongames/steam-games-dataset")

dest = r"E:\Data anyslt projects\Steam gaame anylsis\data"
os.makedirs(dest, exist_ok=True)
shutil.copy(f"{path}/games.csv", dest)
shutil.copy(f"{path}/games.json", dest)
print(f"Done! Saved to {dest}")