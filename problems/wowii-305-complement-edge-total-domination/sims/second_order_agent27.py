#!/usr/bin/env python3
"""Exact diagnostics for the incidence excess lemma and projective sequence."""
from itertools import combinations, product
from math import comb, prod
from fractions import Fraction

def fall(n,r):
    return prod(range(n-r+1,n+1)) if n>=r else 0

def canonical_points(p,d):
    for i in range(d):
        for a in product(range(p),repeat=d-i-1):
            yield (0,)*i+(1,)+a

def dot(x,y,p):return sum(a*b for a,b in zip(x,y))%p

def rank_mod(rows,p):
    a=[list(z) for z in rows];rank=0
    for j in range(len(a[0])):
        i=next((i for i in range(rank,len(a)) if a[i][j]),None)
        if i is None:continue
        a[i],a[rank]=a[rank],a[i]
        v=pow(a[rank][j],-1,p);a[rank]=[(x*v)%p for x in a[rank]]
        for i in range(rank+1,len(a)):
            v=a[i][j]
            if v:a[i]=[(x-v*y)%p for x,y in zip(a[i],a[rank])]
        rank+=1
        if rank==len(a):break
    return rank

def pair_check(v,blocks):
    """All quantities in the finite Frobenius excess inequality are integers."""
    m=len(blocks);b=max(map(len,blocks));rows=[0]*v
    for j,B in enumerate(blocks):
        for i in B:rows[i]|=1<<j
    rep=[x.bit_count() for x in rows];rho=(v-2)//(b-1)+1
    assert min(rep)>=rho
    E=0
    for i,j in combinations(range(v),2):
        c=(rows[i]&rows[j]).bit_count();assert c>=1;E+=2*(c-1)
    assert E==sum(len(B)*(len(B)-1) for B in blocks)-v*(v-1)
    # B = D^(-1/2)(MM^T-J)D^(-1/2), D=diag(rep-1).
    # Its offdiagonal squared entries are at most (c-1)/(rho-1).
    if rho>1:
        sq=Fraction(v)
        for i,j in combinations(range(v),2):
            c=(rows[i]&rows[j]).bit_count()
            sq+=Fraction(2*(c-1)**2,(rep[i]-1)*(rep[j]-1))
        assert (m+1)*sq>=v*v
        assert (m+1)*(v*(rho-1)+E)>=(rho-1)*v*v
    return E

def explicit_projective(p,r):
    """Max-degree nonisotropic root e0; U consists of nonzero affine vectors."""
    U=list(product(range(p),repeat=r+1))[1:]
    Y=list(canonical_points(p,r+1));L=len(U);d=len(Y);b=p**r-1
    blocks=[frozenset(i for i,u in enumerate(U) if dot(u,y,p)==0) for y in Y]
    assert all(len(B)==b for B in blocks)
    if r==2:assert pair_check(L,blocks)==d*fall(b,r)-fall(L,r)
    # Verify exact number of centers and the span formula directly for all r-sets.
    checked=0;E=0
    masks=[sum(1<<j for j,y in enumerate(Y) if dot(u,y,p)==0) for u in U]
    for R in combinations(range(L),r):
        a=(1<<d)-1
        for i in R:a&=masks[i]
        c=a.bit_count();j=rank_mod([U[i] for i in R],p)
        assert c==(p**(r+1-j)-1)//(p-1)>=1
        E+=c-1;checked+=1
    assert E*prod(range(1,r+1))==d*fall(b,r)-fall(L,r)
    # The normalized-rank/Jensen lower bound, valid for arbitrary r-coverings.
    v=L-r+2;rho=Fraction(v-1,b-r+1)
    mean=Fraction(d*fall(b,r-2),fall(L,r-2))
    bound=fall(L,r-2)*(rho-1)*(Fraction(v*v,1+mean)-v)
    assert d*fall(b,r)-fall(L,r)>=bound
    # Explicit graph union size and TDS basis for manageable examples.
    P=list(canonical_points(p,r+2));N=[sum(1<<j for j,y in enumerate(P) if j!=i and dot(x,y,p)==0) for i,x in enumerate(P)]
    q=max((N[i]|N[j]).bit_count() for i in range(len(P)) for j in range(i+1,len(P)) if N[i]>>j&1)
    assert q==2*p**r+sum(p**a for a in range(r))
    S=[(1,)+(0,)*(r+1)]+[(1,)+tuple(int(j==i) for j in range(r+1)) for i in range(r+1)]
    s=[P.index(x) for x in S]
    assert all(any(i!=j and not (N[i]>>j&1) for j in s) for i in range(len(P)))
    return checked

if __name__=='__main__':
    total=0
    for p,r in [(2,2),(3,2),(5,2),(7,2),(2,3),(3,3),(2,4)]:
        c=explicit_projective(p,r);total+=c;print('explicit',p,r,c,'r-subsets PASS',flush=True)
    # Exact rational ratios converge to one: excess / (L^r / p).
    for r in range(2,9):
        vals=[]
        for p in (10,100,1000,10000):
            L=p**(r+1)-1;d=sum(p**a for a in range(r+1));b=p**r-1
            E=d*fall(b,r)-fall(L,r)
            ratio=Fraction(p*E,L**r)
            assert abs(ratio-1)<=Fraction(20*r*r,p)
            vals.append(round(float(ratio),7))
        print('r=',r,'excess normalized:',vals)
    print('total',total,'explicit subset checks; PASS')
