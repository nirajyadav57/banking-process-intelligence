import sqlite3
from pathlib import Path
db = Path(__file__).parent / "data" / "banking_operations.db"
with sqlite3.connect(db) as con:
    counts = con.execute("SELECT COUNT(*), SUM(delayed), SUM(repeat_review) FROM requests").fetchone()
    assert counts == (1200, 358, 299)
    print("Requests, delayed, repeat reviews", counts)
