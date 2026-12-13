#!/usr/bin/env python3
"""Check exact all-d spectra and order-independent output digest."""
from collections import Counter
from hashlib import sha256
from pathlib import Path
import sys

rows = [line.split() for line in Path(sys.argv[1]).read_text().splitlines() if line.strip()]
expected_counts = dict(zip((1,2,4,8,16,32,64,128),(1,1,2,5,14,51,267,2328)))
assert Counter(int(row[0]) for row in rows) == expected_counts
assert all(len(row) == 8 for row in rows)
assert len({(int(row[0]),int(row[1])) for row in rows}) == len(rows)
polys = {e: set(tuple(map(int,row[e].split(','))) for row in rows) for e in range(2,8)}
def v2(x):
    assert x != 0
    return (abs(x) & -abs(x)).bit_length()-1
for e, ps in polys.items():
    assert all(len(p)==8 for p in ps)
    lead = {(k,v2(p[k])) for p in ps for k in [next(i for i,c in enumerate(p) if c)]}
    target = {(k,0) for k in range(8)} | {(3,1),(3,2),(3,3),(4,1),(4,2),(5,1)}
    if e>=3: target |= {(2,j) for j in range(1,5)}
    assert lead == target,(e,lead)
    for d in (2,3,4):
        x=2**d
        values={v2(sum(c*x**i for i,c in enumerate(p))) for p in ps}
        assert values=={k*d+j for k,j in target},(e,d,values)
    print('e',e,'unique polynomials',len(ps),'all ranks d>=2 PASS')
hist=Counter((int(r[0]), *r[2:]) for r in rows)
canon=''.join(' '.join(map(str,(key[0],hist[key],*key[1:])))+'\n' for key in sorted(hist,key=lambda k:(k[0],*(tuple(map(int,p.split(","))) for p in k[1:]))))
digest=sha256(canon.encode()).hexdigest()
assert digest == '810cf7f4c2d8b90d2ebc17b59623e87d04689a268225c9f37a07f1e2ac775837',digest
print('group counts',expected_counts,'histogram rows',len(hist),'SHA256',digest)
