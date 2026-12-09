#!/usr/bin/env python3
"""Exact lower-bound certificates for symmetric independent-axis kernels.

No numerical optimizer is used. A certificate is a list of integer profiles;
its positive rational weights are reconstructed by fraction-free elimination.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import comb, lcm
from pathlib import Path
import json, sys

@lru_cache(None)
def partitions(n, top=None):
    if n == 0: return ((),)
    if top is None: top=n
    return tuple((a,)+p for a in range(min(n,top),0,-1)
                 for p in partitions(n-a,a))

@lru_cache(None)
def evaluate(p, v):
    if not p:return 1
    if not v or len(p)>len(v):return 0
    x, rest=v[0],v[1:]
    result=evaluate(p,rest)
    for a in set(p):
        q=list(p);q.remove(a)
        result+=x**a*evaluate(tuple(q),rest)
    return result

def basis(k,m):
    # The dictionary for an input partition p gives its coefficient as a
    # linear function of the free coefficients (partitions with no part 2).
    free=[p for p in partitions(k) if 2 not in p]
    B={p:{p:F(1)} for p in free}
    for q in sorted(partitions(k-2),key=len):
        p=tuple(sorted(q+(2,),reverse=True))
        assert p not in B and m>len(q)
        c=defaultdict(F)
        for j,a in enumerate(q):
            v=list(q);v[j]+=2;v=tuple(sorted(v,reverse=True))
            for f,z in B[v].items(): c[f]-=F(comb(2*(a+2),4),m-len(q))*z
        B[p]={f:z for f,z in c.items() if z}
    assert set(B)==set(partitions(k))
    H={f:{} for f in free}
    for p,d in B.items():
        for f,z in d.items():H[f][p]=z
    # Cross-check all kernel identities, including the two omitted basis rows.
    for q in partitions(k-2):
        accum=defaultdict(F)
        for j,a in enumerate(q):
            v=list(q);v[j]+=2;v=tuple(sorted(v,reverse=True))
            for f,z in B[v].items():accum[f]+=comb(2*(a+2),4)*z
        for f,z in B[tuple(sorted(q+(2,),reverse=True))].items():accum[f]+=(m-len(q))*z
        assert not any(accum.values())
    # Scale each row by a positive integer to make it exactly integral.
    return {f:{p:int(z*lcm(*(v.denominator for v in h.values())))
               for p,z in h.items()} for f,h in H.items()}

def bareiss_solve(matrix,b):
    """Solve a nonsingular integer system, using exact Bareiss elimination."""
    n=len(matrix); assert n and len(b)==n and all(len(r)==n for r in matrix)
    A=[list(r)+[v] for r,v in zip(matrix,b)];prev=1
    for k in range(n-1):
        p=next(i for i in range(k,n) if A[i][k])
        A[k],A[p]=A[p],A[k];pivot=A[k][k]
        for i in range(k+1,n):
            a=A[i][k]
            for j in range(k+1,n+1):
                A[i][j],rem=divmod(pivot*A[i][j]-a*A[k][j],prev)
                assert rem==0
            A[i][k]=0
        prev=pivot
    assert A[-1][-2]
    x=[F(0)]*n
    for i in reversed(range(n)):
        x[i]=(F(A[i][-1])-sum(A[i][j]*x[j] for j in range(i+1,n)))/A[i][i]
    assert all(sum(a*z for a,z in zip(r,x))==v for r,v in zip(matrix,b))
    return x

def check(k,profiles):
    m=k+13; H=basis(k,m); fs=list(H)
    assert all(v and tuple(sorted(v,reverse=True))==v and min(v)>0 and len(v)<=m for v in profiles)
    assert len(set(profiles))==len(profiles)
    V={f:[sum(c*evaluate(p,v) for p,c in H[f].items()) for v in profiles] for f in fs}
    assert fs[0]==(k,)
    omitted={(1,)*k,(3,)+(1,)*(k-3)}
    assert all(not any(V[f]) for f in omitted)
    rows=[f for f in fs if f not in omitted]
    target=[-1]+[0]*(len(rows)-1)
    x=bareiss_solve([V[f] for f in rows],target)
    assert all(w>0 for w in x)
    assert all(sum(w*z for w,z in zip(x,V[f]))==(-1 if f==(k,) else 0) for f in fs)
    print(f'PASS k={k} m={m}: {len(fs)} exact free-coordinate identities, {len(x)} positive weights',flush=True)
    return x

if __name__=='__main__':
    raw=json.loads(Path(__file__).with_name('axis-extension-profiles-agent3.json').read_text())
    for k,profiles in raw.items():
        if len(sys.argv)>1 and k not in sys.argv[1:]: continue
        check(int(k),[tuple(x) for x in profiles])
        evaluate.cache_clear();partitions.cache_clear()
