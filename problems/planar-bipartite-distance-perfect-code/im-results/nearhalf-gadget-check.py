"""Exact cube signatures and restricted four-rail ED cycle search.
Run: python nearhalf-gadget-check.py ./nearhalf-cube-closure
C++ executable emits the exhaustive one-step cube support library.
Requires numpy. Expanded library is support-only, not multiplicity-sensitive.
"""
from itertools import permutations, product
from collections import Counter, defaultdict
import re, subprocess, sys
import numpy as np

Q=[(0,0,0)]+sorted({p for r in (1,2) for p in permutations((r,-r,-r))})
S=[(-1,-1,0),(2,2,2)]
T=[(-2,-2,1),(-1,0,-1)]
R=[(-2,-2,1),(-2,1,-2)]
C=[(1,1,1)]
base=[Q,S,T,R,C]
def mate(x):return (4-x)%5-2
def variants(base):
    out={}
    for rows in base:
        for d in sorted({tuple(sorted(tuple(x[i] for i in p) for x in rows)) for p in permutations(range(3))}):
            out.setdefault(d,None)
    return list(out)
D=variants(base)
assert len(D)==14

def exact_cube(witness):
    rel=[D[i] for i in witness]
    out=Counter()
    for c in rel[0]:
        for u in product(*[tuple(x for x in rel[1+i] if x[0]==mate(c[i])) for i in range(3)]):
            ports=[tuple(x for x in rel[4+i] if x[:2]==(mate(u[i][1]),mate(u[(i+1)%3][2]))) for i in range(3)]
            for p in product(*ports):out[tuple(x[2] for x in p)]+=1
    return out

cases=[
 ((0,8,10,10,0,0,0),set(permutations((1,-1,-1)))),
 ((0,0,0,0,1,1,1),{(0,0,0)}),
 ((0,0,1,2,1,0,1),{(2,2,2)}),
 ((0,0,0,0,0,0,1),{(1,1,0)}),
 ((0,0,0,0,0,1,1),{(1,0,0)}),
 ((0,0,0,3,13,0,0),{(1,2,2)}),
 ((0,0,0,3,13,0,4),{(1,2,1)}),
 ((0,0,0,1,0,2,7),{(-2,2,-2),(1,-1,-1)})]
for w,want in cases:
    assert exact_cube(w)==Counter({x:1 for x in want}),(w,exact_cube(w),want)
print('8 exact unit-multiplicity cube witnesses passed',flush=True)

def four_rail(D):
    M=[]
    for t in D:
        md={}
        for l,r,x in t:
            if x not in md:md[x]=np.zeros((5,5),dtype=np.int64)
            md[x][mate(l)+2,r+2]+=1
        M.append(md)
    rev=lambda p:tuple(mate(x) for x in p[::-1])
    P=list(product(range(-2,3),repeat=4))
    As={p for p in P if rev(p)==p}
    wA={-2:1,-1:4,0:0,1:6,2:12};wB={x:-wA[mate(x)]%14 for x in wA}
    def w(p):return sum((wA if i%2==0 else wB)[x] for i,x in enumerate(p))%14
    Bs={p for p in P if rev(p)!=p and w(p) in (0,7)}
    assert len(As)==25 and len(Bs)==68
    def combine(A,B):
        out={}
        for a,X in A.items():
            for b,Y in B.items():
                Z=X@Y
                if Z.any():out[a+b]=Z
        return out
    MD=[{(x,):Y for x,Y in md.items()} for md in M]
    def key(R):return tuple((a,tuple(X.flat)) for a,X in sorted(R.items()))
    two={}
    for i,j in product(range(len(D)),repeat=2):
        R=combine(MD[i],MD[j])
        if R:two.setdefault(key(R),R)
    assert len(two)=={14:66,62:346}[len(D)]
    encs=defaultdict(set)
    for A,B in product(two.values(),repeat=2):
        R=combine(A,B)
        if len(R)<3:continue
        aa=As.intersection(R)
        if not aa:continue
        bb=[p for p in Bs.intersection(R) if rev(p) in R]
        for a,b in product(aa,bb):
            c=rev(b)
            encs[a,b,c].add(tuple(tuple(R[p].flat) for p in (a,b,c)))
    assert len(encs)==8 and all(len(g)==1 for g in encs.values())
    target={(2,2,2),(1,0,0),(0,1,0),(0,0,1)}
    for enc,groups in encs.items():
        mats=[np.array(key).reshape(3,5,5) for key in groups]
        for X,Y,Z in product(mats,repeat=3):
            rel={(s,t,u) for s,t,u in product(range(3),repeat=3) if np.trace(X[s]@Y[t]@Z[u])}
            assert rel!=target,(enc,rel)
    print('library',len(D),'two-node groups',len(two),'encodings',len(encs),'no ED cycle',flush=True)

four_rail(D)
out=subprocess.check_output([sys.argv[1]],text=True)
assert 'positive 45281 distinct 60' in out
new=[]
for line in out.splitlines():
    if not line.startswith('new '):continue
    s,w=line[4:].split(' via ')
    rows=tuple(tuple(map(int,x)) for x in re.findall(r'\((-?\d+),(-?\d+),(-?\d+)\)',s))
    witness=tuple(map(int,w.rstrip(',').split(',')))
    assert set(exact_cube(witness))==set(rows)
    new.append(rows)
assert len(new)==47
expanded=variants(base+new)
assert len(expanded)==62
four_rail(expanded)
