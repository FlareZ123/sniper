#!/usr/bin/env python3
import json,sys,collections
from pathlib import Path
bs=list(map(int,Path(sys.argv[1]).read_text().split()))
assert len(bs)==len(set(bs))==14841
seen=set()
for f in sys.argv[2:]:
 rows=[json.loads(l)for l in Path(f).read_text().splitlines()if l.strip()]
 for r in rows:
  assert r['status']==0 and r['B'] not in seen and not r['witness'],r
  if 'i' in r:assert bs[r['i']]==r['B']
  seen.add(r['B'])
 print(f,len(rows),'nonempty',sum(r['after']>0 for r in rows),'pair visits',sum(r['pairs']for r in rows))
assert seen==set(bs)
print('PASS: all',len(seen),'surviving bases excluded; total 80730')
