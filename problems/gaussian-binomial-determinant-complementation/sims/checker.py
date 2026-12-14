#!/usr/bin/env python3
"""Finite exact audit of the explicit weighted LGV/array correspondence."""
from itertools import product, permutations, combinations_with_replacement
from functools import lru_cache
from collections import Counter
import json
from pathlib import Path
import hashlib

if not __debug__:
    raise RuntimeError("Run without -O: verification uses assertions.")

def add(p,q):
    r=Counter(p)
    for e,v in q.items(): r[e]+=v
    return {e:v for e,v in r.items() if v}
def scale(p,s,sign=1):return {e+s:sign*v for e,v in p.items()}
def mul(p,q):
    r=Counter()
    for e,u in p.items():
        for f,v in q.items():r[e+f]+=u*v
    return {e:v for e,v in r.items() if v}
@lru_cache(None)
def gaussian(n,k):
    if k<0 or k>n:return {}
    if k==0 or k==n:return {0:1}
    return add(gaussian(n-1,k),scale(gaussian(n-1,k-1),n-k))
def det(M):
    n=len(M);r={}
    for p in permutations(range(n)):
        sign=(-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))
        t={0:sign}
        for i,j in enumerate(p):t=mul(t,M[i][j])
        r=add(r,t)
    return r
def arrays(a,b,c):
    for vals in product(range(b+1),repeat=a*c):
        if all(vals[i*a+k]<=vals[i*a+k+1] for i in range(c) for k in range(a-1)) and all(vals[i*a+k]<=vals[(i+1)*a+k] for i in range(c-1) for k in range(a)):
            yield tuple(tuple(vals[i*a+k] for k in range(a)) for i in range(c))
def heights(g,a,b,c):
    return tuple(tuple(g[i][k]+i for k in range(a))+(b+i,)*i for i in range(c))
def vertices(h,a,b,i):
    x=-a-i;y=0;v={(x,y)}
    for t in h:
        while y<t:y+=1;v.add((x,y))
        x+=1;v.add((x,y))
    while y<b+i:y+=1;v.add((x,y))
    assert(x,y)==(0,b+i)
    return v
def disjoint(H,a,b,c):
    vs=[vertices(H[i],a,b,i) for i in range(c)]
    return all(not vs[i].intersection(vs[j]) for i in range(c) for j in range(i+1,c))
def main():
    report={"status":"PASS","scope":"Finite exact audit, not a proof of all parameter values","parameter_triples":0,"arrays":0,"families_exhaustively_checked":0,"vertex_disjoint_families":0}
    triples=list(product(range(4),repeat=3))+[(2,2,4)]
    for a,b,c in triples:
        P=Counter();seen=set()
        for g in arrays(a,b,c):
            report["arrays"]+=1
            V=sum(map(sum,g));P[V]+=1
            star=tuple(tuple(b-g[c-1-i][a-1-k] for k in range(a)) for i in range(c))
            assert sum(map(sum,star))==a*b*c-V
            H=heights(g,a,b,c)
            assert disjoint(H,a,b,c)
            B=(a+b)*sum(range(c))+sum(i*i for i in range(c))
            assert sum(map(sum,H))==B+V
            seen.add(H)
        D=det([[gaussian(a+b+i+j,a+i) for j in range(c)] for i in range(c)])
        L=det([[scale(gaussian(a+b+i+j,a+i),-a*i-b*j) for j in range(c)] for i in range(c)])
        R=det([[scale(gaussian(a+b+i+j,a+i),i*i+j*j-i*j) for j in range(c)] for i in range(c)])
        B=(a+b)*sum(range(c))+sum(i*i for i in range(c))
        assert D==scale(P,B)
        assert L==R==scale(P,sum(i*i for i in range(c)))
        if a<=2 and b<=2 and c<=3:
            sets=[list(combinations_with_replacement(range(b+i+1),a+i)) for i in range(c)]
            found=set()
            for H in product(*sets):
                report["families_exhaustively_checked"]+=1
                if disjoint(H,a,b,c):
                    report["vertex_disjoint_families"]+=1;found.add(H)
            assert seen==found
        report["parameter_triples"]+=1
    report["source_sha256"]=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    Path(__file__).with_name("checker-report.json").write_text(json.dumps(report,indent=2)+"\n")
    print(json.dumps(report,indent=2))
if __name__=="__main__":main()
