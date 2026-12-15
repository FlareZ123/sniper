#!/usr/bin/env python3
from itertools import combinations, product, permutations

def edges(U): return list(combinations(U,2))
def center(w,U,v):
    a=[w[e] for e in edges(U) if v in e]
    b=[w[e] for e in edges(U) if v not in e]
    return not b or max(a)<=min(b)
def weak(w,U):
    if len(U)<=2: return True
    return any(center(w,U,v) and weak(w,tuple(x for x in U if x!=v)) for v in U)
def local(w,U):
    return all(any(center(w,S,v) for v in S) for S in combinations(U,4))
def robust(w,U):
    n=len(U)
    if n<=3: return True
    es=edges(U); cut=sorted(w[e] for e in es)[n-2]
    less=[e for e in es if w[e]<cut]; equal=[e for e in es if w[e]==cut]
    for ch in combinations(equal,n-1-len(less)):
        star=less+list(ch)
        c=[v for v in U if all(v in e for e in star)]
        if len(c)!=1 or not robust(w,tuple(x for x in U if x!=c[0])): return False
    return True
def check():
    total=0
    for n,k in [(4,3),(5,3),(6,2)]:
        U=tuple(range(n)); E=edges(U)
        for vals in product(range(k),repeat=len(E)):
            w=dict(zip(E,vals))
            assert weak(w,U)==local(w,U),(n,vals)
            if n==4:
                vals2=sorted(vals)
                assert robust(w,U)==(vals2[2]<vals2[3] and local(w,U))
            if n==5:
                assert robust(w,U)==all(robust(w,S) for S in combinations(U,4))
            total+=1
    U=tuple(range(4)); E=edges(U)
    count=sum(weak(dict(zip(E,p)),U) for p in permutations(range(6)))
    assert count==144
    print(f"PASS: {total} bounded weighted complete graphs; fixed order K4 count {count}/720.")
if __name__=="__main__": check()
