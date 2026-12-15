"""Exact affine-pattern generator for the four-exception classification."""
import itertools as I
from fractions import Fraction as F
from math import lcm
from collections import Counter
from functools import lru_cache
from mass_p1_three_exceptions_agent44 import primes
V={u:tuple((u>>i)&1 for i in range(3)) for u in range(1,8)}
def coords(basis,u):
    n=len(basis)
    mat=[[F(V[b][i]) for b in basis]+[F(V[u][i])] for i in range(3)]
    row=0;ps=[]
    for c in range(n):
        pivot=next((k for k in range(row,3) if mat[k][c]),None)
        if pivot is None:return False
        mat[row],mat[pivot]=mat[pivot],mat[row]
        a=mat[row][c];mat[row]=[x/a for x in mat[row]]
        for k in range(3):
            if k!=row:
                a=mat[k][c];mat[k]=[x-a*y for x,y in zip(mat[k],mat[row])]
        ps.append(row);row+=1
    if any(mat[k][-1] for k in range(row,3)):return None
    a=[mat[k][-1] for k in ps];d=lcm(*(x.denominator for x in a)) if a else 1
    return tuple(int(x*d) for x in a),d
def pkey(pat):return tuple(-100 if v is None else v for v in pat)
@lru_cache(None)
def all_patterns(lo=-4,hi=2,pmin=11):
    values=tuple(range(lo,hi+1));assert len(values)<=pmin
    pats=set();special=Counter();ranks=Counter();bases=Counter()
    for rank in range(4):
        for B in I.combinations(range(1,8),rank):
            cs=[coords(B,u) for u in range(1,8)]
            if any(c is False for c in cs):continue
            assert all(c is None or c[1] in (1,2) for c in cs)
            bases[rank]+=1
            for vals in I.product(values,repeat=rank):
                f=[(sum(a*v for a,v in zip(c[0],vals)),c[1]) if c else None for c in cs]
                exceptional=set()
                for pair in f:
                    if pair is None:continue
                    num,den=pair
                    for v in values:
                        if num!=den*v:exceptional.update(p for p in primes(abs(num-den*v)) if p>=pmin)
                for p in (None,*sorted(exceptional)):
                    pat=tuple(next((v for v in values if (pair[0]-pair[1]*v==0 if p is None else (pair[0]-pair[1]*v)%p==0)),None) if pair else None for pair in f)
                    if any(pat[i-1]==1 for i in (1,2,4)) or pat[6]==-3:continue
                    pats.add(pat)
                    if p:special[p]+=1
                    ranks[rank]+=1
    assert dict(bases)=={0:1,1:7,2:21,3:29}
    print('bases',bases,'generations',ranks,'exceptional',special,'distinct',len(pats),flush=True)
    return tuple(sorted(pats,key=lambda x:(-sum(v is not None for v in x),pkey(x))))
