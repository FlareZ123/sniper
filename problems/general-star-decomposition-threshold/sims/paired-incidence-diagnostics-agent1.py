#!/usr/bin/env python3
"""Finite diagnostics only; exact integer validation of every MILP witness."""
import collections
import itertools
import random
import numpy as np
from scipy.optimize import milp, Bounds, LinearConstraint
from scipy.sparse import lil_matrix

def random_reg(n, rng):
    m = 4*n//5
    rows = [sum(1<<j for j in range(5*(i//4), 5*(i//4)+5)) for i in range(m)]
    for _ in range(30*n):
        a,b = rng.sample(range(m),2)
        u,v = rows[a]&~rows[b], rows[b]&~rows[a]
        if not u or not v: continue
        x = rng.choice([1<<j for j in range(n) if u>>j&1])
        y = rng.choice([1<<j for j in range(n) if v>>j&1])
        rows[a] ^= x|y
        rows[b] ^= x|y
    assert all(r.bit_count()==5 for r in rows)
    assert all(sum(r>>i&1 for r in rows)==4 for i in range(n))
    return rows

def paired_milp(rows, pairs, n):
    m = len(rows)
    edges = [(i,j) for j,s in enumerate(rows) for i in range(n) if s>>i&1]
    k = len(edges)
    A = lil_matrix((n+m+len(pairs),k+m), dtype=np.int8)
    lo = np.zeros(n+m+len(pairs))
    hi = np.ones_like(lo)
    for e,(i,j) in enumerate(edges): A[i,e]=1; A[n+j,e]=1
    for j in range(m): A[n+j,k+j]=-2; hi[n+j]=0
    for t,(a,b) in enumerate(pairs):
        A[n+m+t,k+a]=A[n+m+t,k+b]=1
        lo[n+m+t]=1
    A=A.tocsr()
    z=milp(np.zeros(k+m),integrality=np.ones(k+m),bounds=Bounds(0,1),
           constraints=LinearConstraint(A,lo,hi),options={'time_limit':2,'presolve':True})
    if z.status==0:
        x=np.rint(z.x).astype(int)
        assert np.all((0<=x)&(x<=1))
        v=A@x
        assert np.all(v>=lo) and np.all(v<=hi)
    return z.status

def exact_factor(rows,s,t):
    slots=[y for y,c in enumerate(t) for _ in range(c-2)]
    if len(slots)>s.bit_count(): return False
    mate={}
    def aug(i,seen):
        bits=s&rows[slots[i]]
        while bits:
            x=bits&-bits; bits^=x
            if x in seen: continue
            seen.add(x)
            if x not in mate or aug(mate[x],seen):
                mate[x]=i; return True
        return False
    return all(aug(i,set()) for i in range(len(slots)))

def minimum_doubles(rows,n):
    for k in range((2*len(rows)+3)//4,n+1):
        good=bad=0
        for comb in itertools.combinations(range(n),k):
            s=sum(1<<i for i in comb)
            t=[(s&r).bit_count() for r in rows]
            if min(t)<2: continue
            if exact_factor(rows,s,t): good+=1
            else: bad+=1
        if good+bad: return k,good,bad
    raise AssertionError("all lows must be a double transversal")

if __name__=="__main__":
    rng=random.Random(137); counts=collections.Counter()
    for n in (10,15,20,30,50,100):
        for trial in range(100):
            rows=random_reg(n,rng); p=list(range(len(rows))); rng.shuffle(p)
            pairs=list(zip(p[::2],p[1::2]))
            status=paired_milp(rows,pairs,n); counts[n,status]+=1
            if status: print("nonzero status",n,trial,status,rows,pairs)
        print("paired",n,dict(counts),flush=True)
    rng=random.Random(137)
    for n in (10,15):
        hist=collections.Counter()
        for trial in range(1000):
            rows=random_reg(n,rng); k,g,b=minimum_doubles(rows,n)
            hist[k,g>0,b>0]+=1
            if b: print("bad minimum",n,trial,rows,k,g,b,flush=True)
        print("double",n,dict(hist),flush=True)
