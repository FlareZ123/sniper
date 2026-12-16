#!/usr/bin/env python3
"""Exact scalar counts and small direct census for central-stabilizer law.
All Gaussian counts computed by integer product/division; no floats in checks.
"""
from functools import lru_cache
from fractions import Fraction as F
from itertools import combinations

@lru_cache(None)
def G(n,k,q):
    if n<0 or k<0 or k>n: return 0
    k=min(k,n-k)
    num=den=1
    for i in range(1,k+1):
        num *= q**(n-k+i)-1
        den *= q**i-1
    z,r=divmod(num,den); assert r==0
    return z

def ft(n,d,q):
    N=n*(n-1)//2; r=n-2; k=N-r
    return sum(G(r,j,q)*G(k-j,d-2*j,q)*q**(j*(k-d+j))
               for j in range(r+1) if d>=2*j and d-j<=k)

def fev(n,d,q,p,skip=False):
    """Fixed S for rank-one directions in a p-space of u-perpendicular covectors.
    skip excludes precisely the regular 2-plane event when p=2.
    """
    N=n*(n-1)//2; b=n-1; a=N-b; z=0
    for j in range(b+1):
        for i in range(min(p,j)+1):
            c=p*j-i*(i+1)//2
            if j-i>b-p or d-j<c or d-j>a: continue
            if skip and p==2 and j==i==2: continue
            z+=G(p,i,q)*G(b-p,j-i,q)*q**((p-i)*(j-i))*G(a-c,d-j-c,q)*q**(j*(a-d+j))
    return z

def plane_per_root(n,d,q):
    N=n*(n-1)//2; a=N-(n-1); b=n-1
    if not 3<=d<=a+2:return 0
    return G(b-1,1,q)*G(a-1,d-3,q)*q**(2*(a-d+2))

# Enumerate each F_2 subspace of dimension d in F_2^N by its unique RREF basis.
def subspaces(N,d):
    for piv in combinations(range(N),d):
        pivset=set(piv)
        free=[(i,j) for i in range(d) for j in range(piv[i]+1,N) if j not in pivset]
        for m in range(1<<len(free)):
            rows=[1<<j for j in piv]
            for k,(i,j) in enumerate(free):
                if (m>>k)&1: rows[i]|=1<<j
            yield rows

def span(rows):
    S={0}
    for x in rows: S |= {y^x for y in S}
    return S

def action(n,row,phi):
    """L_phi on alternating forms for u=e0; phi supported on e1,...,e(n-1)."""
    edges=list(combinations(range(n),2)); y=0
    ev=sum(((row>>edges.index((0,j)))&1)<<j for j in range(1,n))
    for i,j in edges:
        x=(((phi>>i)&1)*((ev>>j)&1))^(((phi>>j)&1)*((ev>>i)&1))
        y|=x<<edges.index((i,j))
    return y,ev

def direct_census():
    # n=4, all dimensions; phi=e1, psi=e2. n=5,d=1,2 as a second check.
    for n,ds in [(4,range(1,7)),(5,[1,2])]:
        N=n*(n-1)//2
        for d in ds:
            count=single=pair=plane=0
            for rows in subspaces(N,d):
                S=span(rows);count+=1
                first=[action(n,x,2) for x in rows]
                if not all(y in S for y,_ in first): continue
                single+=1
                if not all(action(n,x,4)[0] in S for x in rows):continue
                pair+=1
                ev=span([v for _,v in first])
                if ev=={0,2,4,6}:plane+=1
            assert count==G(N,d,2)
            assert single==ft(n,d,2)==fev(n,d,2,1)
            assert pair==fev(n,d,2,2)
            assert pair-plane==fev(n,d,2,2,True)
            a=N-(n-1)
            expect=G(a-1,d-3,2)*2**(2*(a-d+2)) if 3<=d<=a+2 else 0
            assert plane==expect
            print('census',n,d,count,single,pair,plane)

def rational_theta(c,q,H=30):
    P=F(1); theta=F(1); w1=None
    for h in range(1,H+1):
        P*=1-F(1,q**h); term=F(q)**(h*c-2*h*h)/P
        theta+=term
        if h==1:w1=term
    # Tail <=4 times a geometric bound, because P_h>=1/4.
    first=H+1; step=2*(2*first+1)-c
    assert step>0
    tail=4*F(q)**(first*c-2*first*first)/(1-F(q)**(-step))
    wlo=w1/(theta+tail);whi=w1/theta
    prob=lambda w:w/(q+1-q*w)
    lo,hi=prob(wlo),prob(whi)
    assert hi-lo<F(1,10**20)
    return lo,hi

if __name__=='__main__':
    direct_census()
    count=0
    for n in range(4,17):
        N=n*(n-1)//2
        for q in (2,3,5):
            for d in range(N+1):
                assert ft(n,d,q)==fev(n,d,q,1)==ft(n,N-d,q)
                count+=1
    print('exact single-root formula identities',count)
    for q in (2,3,5,17,257):
        for c in (0,1,2,3,4,5,6,7,8):
            lo,hi=rational_theta(c,q)
            print('theta',q,c,f'{float(lo):.12f}')
