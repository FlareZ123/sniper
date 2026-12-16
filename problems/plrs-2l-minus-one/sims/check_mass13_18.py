#!/usr/bin/env python3
"""Literal PLRS and exact periodic identities, plus optional census ledger check."""
from collections import Counter
from fractions import Fraction
import hashlib
import sys

CASES = [
    (29, 84, [4,5,6,8,9,10,14,18,19,20,22,23,24],
     [4,5,6,11,16,17,18,23,29,30,32,39,41,42,44,51,53,54,60,65,66,67,72,77,78,79]),
    (169, 168, list(range(12,157,12)), list(range(12,156,13))),
]
for L,p,v,w in CASES:
    V=Counter(v); P=Counter(w); assert len(v)==13
    assert max(v)<L and max(w)<p and min(v)>=2
    r=[1+V[i] for i in range(L)]
    c=[2*r[i-1]-r[i] for i in range(1,L)]+[2*r[-1]]
    assert c[0]>0 and c[-1]>0 and min(c)>=0
    assert sum(Fraction(ci,2**i) for i,ci in enumerate(c,1))==1
    # The positive root 2 is unique because C(x) is strictly increasing for x>0.
    vw=[i+j for i in v for j in w]
    assert Counter(w+vw+[p+i for i in v])==Counter([L+j for j in w]+[1+a for a in vw]+v)
    H=[]; B=[]; total=0
    for n in range(2*p+2*L):
        h=int(n<L)+sum(c[i-1]*H[n-i] for i in range(1,min(n,L)+1))
        b=1+total-h
        H.append(h); B.append(b); total+=h
        assert b==P[n%p] and b>=0
    print(f'PASS L={L} period={p} literal gaps={len(B)} identity terms={len(w)+len(vw)+len(v)}')

if len(sys.argv)>1:
    rows={}; passes=[]
    for path in sys.argv[1:]:
        for line in open(path):
            if line.startswith('K '):
                k=int(line.split()[1]); assert k not in rows; rows[k]=line
            elif line.startswith('PASS '): passes.append(line.strip())
    assert set(rows)==set(range(2,156))
    stats={k:dict(zip(line.split()[2::2],map(int,line.split()[3::2]))) for k,line in rows.items()}
    assert [sum(v[key] for v in stats.values()) for key in ('nodes','profiles','lengths','passes')]==[109768417,93,256,2]
    assert max(k for k,v in stats.items() if v['profiles'])==12
    assert max(v['maxL'] for v in stats.values())==169
    assert sorted(passes)==sorted(f'PASS E=13 L={L} V='+''.join(f'{a},' for a in v) for L,_,v,_ in CASES)
    sha=hashlib.sha256(''.join(rows[k] for k in sorted(rows)).encode()).hexdigest()
    assert sha=='f78b425d121c5257581ab7e35448971fe931b5e1e902ca3cfa319d3ef332ad68'
    print('PASS exact 154-k coverage and ledger SHA256',sha)
