"""Finite diagnostics for the improved count-space bounds.
Tests exact lattice state counts, residual splitting, and mixed local slopes.
The general theorem is analytic, not inferred from these tests.
"""
from itertools import product
from math import comb
from random import Random

def states(m,R):
    return sum(comb(m,p)*comb(m-p,q)*comb(R,p)*comb(R,q)
               for p in range(m+1) for q in range(m-p+1))

def check_states():
    cases=0
    for m in range(1,5):
        for R in range(1,6):
            direct=sum(sum(max(x,0) for x in v)<=R and sum(max(-x,0) for x in v)<=R
                       for v in product(range(-R,R+1),repeat=m))
            assert direct==states(m,R)
            cases+=1
    print('signed-norm lattice counts:',cases,'PASS')

def split(r,h,Delta,D):
    rows=[[x//h for x in r] for _ in range(h)]
    cursor=0
    for j,x in enumerate(r):
        for _ in range(x%h):
            rows[cursor][j]+=1;cursor=(cursor+1)%h
    assert [sum(row[j] for row in rows) for j in range(len(r))]==r
    assert all(0<=x<=Delta for row in rows for x in row)
    totals=[sum(row) for row in rows]
    assert max(totals)-min(totals)<=1 and max(totals)<=D
    return rows

def check_residual():
    rng=Random(104);cases=0
    for _ in range(20000):
        n=rng.randrange(1,15);h=rng.randrange(1,n+1);Delta=rng.randrange(1,20);D=rng.randrange(1,n*Delta+1)
        r=[0]*n
        for _ in range(rng.randrange(h*D+1)):
            j=rng.randrange(n)
            if r[j]<h*Delta:r[j]+=1
        split(r,h,Delta,D);cases+=1
    print('balanced residual rows:',cases,'PASS')

def minimal(vectors):
    vs=sorted(set(vectors),key=lambda x:(sum(x),x))
    keep=[]
    for x in vs:
        if not any(all(a<=b for a,b in zip(y,x)) for y in keep):keep.append(x)
    return keep

def local_profile(G,K):
    n=len(G[0]);power=[(0,)*n];out=[]
    for k in range(1,K+1):
        power=minimal(tuple(x+y for x,y in zip(a,b)) for a in power for b in G)
        def divides(a,b,P):return all(a[i]<=b[i] for i in P)
        full=range(n);values={}
        # Every minimal prime-colon witness is coordinatewise bounded by the
        # maximal coordinate of a minimal generator of the power. Indeed
        # reducing a larger coordinate leaves all divisibility tests unchanged.
        for u in product(*(range(1+max(a[i] for a in power)) for i in full)):
            if any(divides(a,u,full) for a in power):continue
            P=tuple(i for i in full if any(all(a[j]<=u[j]+(i==j) for j in full) for a in power))
            if not P or any(divides(a,u,P) for a in power):continue
            values[P]=min(values.get(P,sum(u)),sum(u))
        out.append(values)
    return out

def check_local_slopes():
    # For I=(x^2, xy^2), the minimal prime (x) has slope 3 although
    # the global slope is 2. Compare to exact finite membership tests.
    a=local_profile([(2,0),(1,2)],12)
    assert all(v[(0,)]==3*k-1 and v[(0,1)]==2*k for k,v in enumerate(a,1))
    print('mixed-degree local example: v_(x)=3k-1, v_(x,y)=2k, powers 1..12 PASS')

if __name__=='__main__':
    check_states();check_residual();check_local_slopes()
