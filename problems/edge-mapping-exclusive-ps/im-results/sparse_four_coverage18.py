#!/usr/bin/env python3
"""Exact coverage index, not independent review of cited graph arguments."""
from itertools import permutations
from pathlib import Path
import json
HERE=Path(__file__).resolve().parent
ARCS=[(i,j) for i in range(4) for j in range(4) if i!=j]
def relabel(m,p):
 return sum(1<<ARCS.index((p[i],p[j])) for k,(i,j) in enumerate(ARCS) if m>>k&1)
def B(m):
 return sum((m>>k&1) and (m>>ARCS.index((j,i))&1) for k,(i,j) in enumerate(ARCS) if i<j)
canon={min(relabel(m,p) for p in permutations(range(4))) for m in range(4096)}
dense={m for m in canon if m.bit_count()>=6}
sparse=canon-dense
assert (len(canon),len(dense),len(sparse))==(218,133,85)
def recorded(fn):
 return {r['mask'] for r in map(json.loads,(HERE/fn).read_text().splitlines()) if r['sites']==4 and r.get('verified') is True}
rows=json.loads((HERE/'sparse18-manifest.json').read_text())
new={r['mask'] for r in rows}
assert len(rows)==58 and all(r['status']=='LEAN_UNSAT' and r['check'].startswith('PASS Lean Std.LRAT') for r in rows)
assert len({(r['mask'],r['n']) for r in rows})==58
assert {(r['mask'],r['n']) for r in rows}=={(m,n) for m in new for n in range(4,7-2*B(m))}
groups={
 'A58 dense theorem':dense-{63},
 'A135 B>=2 sparse theorem':{m for m in sparse if B(m)>=2},
 'A58 clean theorem':{0},
 'A21 analytic sparse':{1,3,7,9,11,73,90,98,102,106,585},
 'A33':{594,596},
 'A33+A74':{10,18,20},
 'A127':recorded('Frontier127-v1-manifest.jsonl'),
 'A128':recorded('Frontier128-manifest.jsonl'),
 'A36':recorded('Frontier36-manifest.jsonl'),
 'A18 new':new,
}
old=set().union(*(s for k,s in groups.items() if k!='A18 new'))
assert new==canon-old and len(new)==22
assert set().union(*groups.values())==canon
print(json.dumps({'canonical':len(canon),'dense':len(dense),'sparse':len(sparse),'group_counts':{k:len(v) for k,v in groups.items()},'new_cases':len(rows),'uncovered':[]},indent=2))
