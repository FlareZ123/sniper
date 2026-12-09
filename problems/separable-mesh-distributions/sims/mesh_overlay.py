#!/usr/bin/env python3
"""Finite overlay/skeleton formula for arbitrary mesh-pattern distributions.
No size-indexed target-distribution DP is used in coefficient extraction;
marked union patterns may themselves reach target size. Dependencies: SymPy; mesh_profile.py.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations,product
from math import comb
import argparse
from sympy.polys.fields import field
from sympy.polys.domains import QQ
from mesh_profile import profile,standardize,histogram
from mesh_dp import permutations as separables
from mesh_moments import lagrange

K,s=field('s',QQ)
X=s*(1-s)/(1+s);L=s/(1+s)

@lru_cache(None)
def response(flags):
    l0,r0,l1,r1=flags
    a,b,c,d=1-r0*L,-l0*s-r0*L,-l1*s-r1*L,1-r1*L
    det=a*d-b*c
    inv=((d/det,-b/det),(-c/det,a/det))
    # (whole, left child of direct, left child of skew)
    vectors=tuple((inv[0][e]+inv[1][e],inv[1][e],inv[0][e]) for e in (0,1))
    h=(X*(l0*s+r0*L),X*(l1*s+r1*L))
    v=tuple(X+sum(vectors[e][j]*h[e] for e in (0,1)) for j in range(3))
    return v,vectors

@lru_cache(None)
def first_moment(tau,mask):
    P=profile(tau,mask)
    V={}
    for i in sorted(range(len(P.intervals)),key=lambda i:P.lengths[i]):
        flags=tuple(f for e in (0,1) for f in P.operations[e][i][:2])
        leaf,vec=response(flags)
        if P.lengths[i]==1:V[i]=leaf;continue
        out=[K.zero]*3
        for e in (0,1):
            for j,h in P.operations[e][i][2]:
                w=V[j][1+e]*V[h][0]
                for a in range(3):out[a]+=vec[e][a]*w
        V[i]=tuple(out)
    return V[P.root][0]


def overlays(tau,mask,r,max_union=None):
    """Returns a multiplicity table of union mesh patterns for unordered r-tuples."""
    k=len(tau);M=k*r if max_union is None else min(k*r,max_union)
    P=separables(M);out=Counter()
    for m in range(k,M+1):
        for p in P[m]:
            J=[]
            for I in combinations(range(m),k):
                values=tuple(p[i] for i in I)
                if standardize(values)!=tau:continue
                if any(mask>>((k+1)*sum(a<i for a in I)+sum(v<p[i] for v in values))&1 for i in range(m) if i not in I):continue
                refined=sum(1<<((m+1)*a+b) for a,b in product(range(m+1),repeat=2)
                            if mask>>((k+1)*sum(i<a for i in I)+sum(v<b for v in values))&1)
                J.append((sum(1<<i for i in I),refined))
            if len(J)<r:continue
            full=(1<<m)-1
            for F in combinations(J,r):
                cover=shade=0
                for I,R in F:cover|=I;shade|=R
                if cover==full:out[p,shade]+=1
    return out


def binomial_moment(tau,mask,r,max_union=None):
    if r==0:return s
    return sum((c*first_moment(p,R) for (p,R),c in overlays(tau,mask,r,max_union).items()),K.zero)


def coefficient(tau,mask,n,j):
    """Exact number with j occurrences by finite binomial inversion."""
    if n<1:return 0
    top=comb(n,len(tau)) if n>=len(tau) else 0
    if not 0<=j<=top:return 0
    H=sum(((-1)**(r-j)*comb(r,j)*binomial_moment(tau,mask,r,n) for r in range(j,top+1)),K.zero)
    return lagrange(H.as_expr(),n)[n]


def check():
    checks=0
    for tau,masks in [((0,1),[0,2,5,16,21,40,42,97,170,325,341,511]),((1,0),[0,7,81,255]),((0,1,2),[0,1,0x8421]),((1,0,2),[0,1234])]:
        for mask in masks:
            h=histogram(profile(tau,mask),5)
            for r in range(1,3):
                a=lagrange(binomial_moment(tau,mask,r,5).as_expr(),5)
                b=[sum(c*comb(j,r) for j,c in d.items() if j>=r) for d in h]
                assert a==b,(tau,mask,r,a,b)
                checks+=5
    # Full coefficient inversion (all j) through n=4 for diverse masks.
    for mask in [0,16,21,42,247,511]:
        h=histogram(profile((0,1),mask),4)
        for n in range(1,5):
            top=comb(n,2)
            H=[binomial_moment((0,1),mask,r,n) for r in range(top+1)]
            for j in range(top+1):
                a=sum((-1)**(r-j)*comb(r,j)*H[r] for r in range(j,top+1))
                assert lagrange(a.as_expr(),n)[n]==h[n][j],(mask,n,j)
                checks+=1
    print(checks,'exact overlay moment and full-distribution coefficient checks')

if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--check',action='store_true');p.add_argument('--pattern',default='12');p.add_argument('--mask',type=int,default=0);p.add_argument('--order',type=int,default=2);p.add_argument('-n',type=int);p.add_argument('-j',type=int,default=0);a=p.parse_args()
 if a.check:check()
 else:
    tau=tuple(int(x)-1 for x in a.pattern)
    if a.n is not None:print(coefficient(tau,a.mask,a.n,a.j))
    else:print(binomial_moment(tau,a.mask,a.order).as_expr())
