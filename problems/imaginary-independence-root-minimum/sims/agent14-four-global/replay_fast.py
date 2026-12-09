#!/usr/bin/env python3
# Replay the exact local index interval from the small-hull stage.
import four_fast as F
import multiprocessing as mp
import json,sys
todo=[i for i in F.todo if i<14047]
assert len(todo)==148
with mp.get_context('fork').Pool(int(sys.argv[4])) as pool:
 for row in pool.imap_unordered(F.run,todo,chunksize=1):
  assert row['status']==0,row
  print(json.dumps(row,separators=(',',':')),flush=True)
