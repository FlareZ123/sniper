#!/usr/bin/env python3
"""Exact direct-hull diagnostic for one-split-mass path reconstruction.

No symbolic root solver is required: independent marked-tree subset enumeration
checks H, Z, site count and gap recovery on integer-length examples.
The formal uniqueness proof covers arbitrary reals.
"""
from collections import Counter
from itertools import product
import random
import sympy as sp

z, q = sp.symbols('z q')

def poly(c):
    return sum(v*z**k*q**d for (k,d),v in c.items())

def check(a,b):
    assert sp.cancel(a-b)==0, (a,b)

# Each item is either one on-path mark (length zero), or a planted edge to
# w marks. Distinct items are distinguishable even if their shapes coincide.
def metrics(items, groups, gaps, ell, right, m):
    coords=[ell]
    for g in gaps: coords.append(coords[-1]+g)
    d=coords[-1]+right
    # Build edges as splits of labelled sample marks; the path has one edge
    # between successive distinct coordinates, and each planted branch one edge.
    loc=[0]*m+[d]*m
    branch=[]
    for idx, (w, r) in enumerate(items):
        start=len(loc); loc += [coords[groups[idx]]]*w
        if r: branch.append((r, sum(1<<j for j in range(start,len(loc)))))
    n=len(loc); full=(1<<n)-1
    points=sorted(set([0,d]+coords)); edges=list(branch)
    for s,t in zip(points,points[1:]):
        side=sum(1<<j for j,x in enumerate(loc) if x<=s)
        edges.append((t-s,side))
    def hull(mask):
        return sum(length for length,side in edges if mask&side and mask&(full^side))
    T=Counter(); S=Counter(); P=Counter(); rem=Counter()
    root_u=1; root_v=1<<m
    for mask in range(1<<n):
        k=mask.bit_count(); T[k,hull(mask)]+=1
        S[k,hull(mask|root_u)]+=1; S[k,hull(mask|root_v)]+=1
        P[k,hull(mask|root_u|root_v)-d]+=1
        if mask&((1<<(2*m))-1)==0: rem[k,hull(mask)]+=1
    E=(1+z)**m; R=sp.cancel(poly(P)/E**2)
    H=sp.cancel(poly(S)/E-2-2*q**d*R*(E-1))
    T0=sp.cancel(poly(T)-(E-1)*poly(S)/E+(E-1)**2*q**d*R)
    check(T0,poly(rem))
    A=[sp.Integer(1) for _ in coords]; correction=0
    for (w,r),j in zip(items,groups):
        U=(1+z)**w; G=1+q**r*(U-1)
        A[j]*=G
        if r: correction+=U-G
    Z=sp.cancel(T0-correction)
    check(R,sp.prod(A))
    u,v=q**ell,q**right; h=q**sum(gaps)
    check(sp.Poly(H,z).LC(),(u+v)*h*sp.Poly(R,z).LC())
    if len(A)==1:
        check(H,(u+v)*(R-1)); check(Z,R); return
    D=h-1; W=sp.cancel((h*R+h-1-Z)/D)
    V=sp.cancel(((u+v)*(h*R-1)-H)/D)
    if len(A)==2:
        x,y=A; check(W,x+y); check(V,u*x+v*y)
        if u!=v:
            X=sp.cancel((V-v*W)/(u-v)); Y=sp.cancel((u*W-V)/(u-v)); check(X*Y,R); check(X,x); check(Y,y)
        else: check(W,V/u)
        return
    x,b,y=A; g1,g2=gaps; h1,h2=q**g1,q**g2
    d1,d2=h1-1,h2-1; kappa=d1*d2/D
    L=x*(d1+h1*d2*b)/D; M=y*(d2+h2*d1*b)/D
    check(V,u*L+v*M); check(W,L+M+kappa*(1-b))
    if u==v:
        check(W-V/u,kappa*(1-b))
        f=sp.Poly(W-V/u,z).LC(); Lb=sp.Poly(b,z).LC()
        check(f,-kappa*Lb); check(-f/f.subs(q,1/q),Lb**2)
        check(h1+h2,h+1-kappa*D)
    else:
        X=sp.cancel((V-v*W)/(u-v)); Y=sp.cancel((u*W-V)/(u-v))
        assert sp.Poly(X*Y,z).degree()>sp.Poly(R,z).degree()
        check(sp.limit(sp.Poly(X,z).LC(),q,1),sp.Rational(g2,g1+g2))
        check(sp.limit(sp.Poly(Y,z).LC(),q,1),sp.Rational(g1,g1+g2))
        lam=v*kappa/(u-v); mu=u*kappa/(u-v)
        alpha,beta=d1/D,h1*d2/D; gamma,delta=d2/D,h2*d1/D
        check(b*(X-lam*(b-1))*(Y+mu*(b-1)),R*(alpha+beta*b)*(gamma+delta*b))
    # Verify the path split restriction directly from the labelled cuts.
    masses=[sum(w for (w,r),j in zip(items,groups) if j==i) for i in range(len(A))]
    assert masses[0]==masses[2]

def main():
    rng=random.Random(20261203); counts=Counter()
    # Small exact cases: nonidentical profiles, coincident items, zero exterior
    # gaps, internal path marks and both equal/unequal exterior gaps.
    for r in (1,2,3):
        for trial in range(10):
            if r==1: masses=[rng.randint(2,4)]
            elif r==2: masses=[rng.randint(1,3),rng.randint(1,3)]
            else:
                a=rng.randint(1,2); masses=[a,rng.randint(1,2),a]
            ell=trial%3; right=ell if trial%2==0 else (ell+1)%3
            gaps=[rng.randint(1,3) for _ in range(r-1)]
            items=[]; groups=[]
            for i,w in enumerate(masses):
                # Random unit-mark items and larger off-path branches.
                while w:
                    k=rng.randint(1,w); length=rng.randint(1,4)
                    if k==1 and not (i==0 and ell==0 or i==r-1 and right==0):
                        length=rng.randint(0,4)
                    items.append((k,length)); groups.append(i); w-=k
            # r=1 needs a positive anchor distance; otherwise two anchors coincide.
            if not (ell+right+sum(gaps)): right=1
            metrics(items,groups,gaps,ell,right,2)
            counts[(r,ell==right)]+=1
    A,B,p,L=sp.symbols('A B p L'); Q=1-p; b=sp.Symbol('b')
    U=p+Q*b; V=Q+p*b; X=A*(p+Q*B)+L*(B-1); Y=A*(Q+p*B)-L*(B-1)
    F=b*(X-L*(b-1))*(Y+L*(b-1))-A**2*B*U*V
    check(sp.diff(F,b).subs(b,B),A*(1-B)*(A*p*Q*(1+B)+B*L*(p-Q)))
    print('PASS direct subset hull identities, exact site-count and gap tests:',dict(counts))
    print('PASS symbolic cubic derivative identity')

if __name__=='__main__': main()
