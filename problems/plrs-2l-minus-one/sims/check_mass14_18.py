#!/usr/bin/env python3
"""Literal PLRS and exact periodic identities, plus optional census ledger check."""
from collections import Counter
from fractions import Fraction
import hashlib
import sys

CASES = [
    (31, 90, [3, 4, 6, 7, 10, 13, 14, 16, 17, 20, 23, 24, 26, 27], [3, 4, 8, 12, 13, 17, 21, 22, 26, 31, 33, 38, 40, 42, 47, 49, 51, 56, 58, 63, 67, 68, 72, 76, 77, 81, 85, 86]),
    (42, 40, [3, 6, 9, 12, 15, 18, 20, 21, 23, 26, 29, 32, 35, 38], [3, 7, 11, 15, 19, 20, 24, 28, 32, 36]),
    (42, 40, [5, 6, 10, 11, 15, 16, 20, 21, 25, 26, 30, 31, 35, 36], [5, 6, 12, 13, 19, 20, 26, 27, 33, 34]),
    (91, 90, [6, 12, 18, 24, 30, 36, 42, 48, 54, 60, 66, 72, 78, 84], [6, 13, 20, 27, 34, 41, 48, 55, 62, 69, 76, 83]),
    (98, 48, [6, 12, 18, 24, 30, 36, 42, 55, 61, 67, 73, 79, 85, 91], [6, 13, 20, 27, 34, 41]),
    (28, 21, [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], [7, 8, 9, 10, 11, 12, 13]),
    (98, 96, [7, 14, 21, 28, 35, 42, 48, 49, 55, 62, 69, 76, 83, 90], [7, 15, 23, 31, 39, 47, 48, 56, 64, 72, 80, 88]),
    (98, 96, [12, 13, 24, 25, 36, 37, 48, 49, 60, 61, 72, 73, 84, 85], [12, 13, 26, 27, 40, 41, 54, 55, 68, 69, 82, 83]),
    (196, 195, [13, 26, 39, 52, 65, 78, 91, 104, 117, 130, 143, 156, 169, 182], [13, 27, 41, 55, 69, 83, 97, 111, 125, 139, 153, 167, 181]),
]
for L,p,v,w in CASES:
    V=Counter(v); P=Counter(w); assert len(v)==14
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
    assert set(rows)==set(range(2,182))
    stats={k:dict(zip(line.split()[2::2],map(int,line.split()[3::2]))) for k,line in rows.items()}
    assert [sum(v[key] for v in stats.values()) for key in ('nodes','profiles','lengths','passes')]==[447928565,158,467,9]
    assert max(k for k,v in stats.items() if v['profiles'])==13
    assert max(v['maxL'] for v in stats.values())==196
    assert sorted(passes)==sorted(f'PASS E=14 L={L} V='+''.join(f'{a},' for a in v) for L,_,v,_ in CASES)
    sha=hashlib.sha256(''.join(rows[k] for k in sorted(rows)).encode()).hexdigest()
    assert sha=='559ca0e51caa41ee41ea9b65b537aa7eb3edc25b0460bcd71fb720c663cef501'
    print('PASS exact 180-k coverage and ledger SHA256',sha)
