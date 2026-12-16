#!/usr/bin/env python3
"""Exact Ferrers-boundary and eight-cross-pair certificate. Requires SymPy."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial
from pathlib import Path
import runpy
import sympy as sp

old = runpy.run_path(str(Path(__file__).with_name("width2-sparsity-agent16.py")))
m,n,x,y = (old[k] for k in ("m","n","x","y"))
parts, falling, bc, large_poly, rook, ideal_c1 = (old[k] for k in
    ("parts","falling","bc","large_poly","rook","ideal_c1"))
assert bc(x,0) == sp.Integer(1) and not bc(x,0).has(sp.Float)
p=sp.symbols("p")
bad={(6,1,1),(5,1,1,1),(4,1,1,1,1),(3,1,1,1,1,1)}

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def corners(h):
    return [(i+1,h[i]) for i in range(len(h))
            if i+1==len(h) or h[i+1]<h[i]]

def R(a,b,z):
    return (a+b-1)*comb(a+b-2,a-1)*z**(a-1)*(1-z)**(b-1)

def boundary(h,z,T=1):
    a=corners(h)
    return sum(R(T*i,T*j,z) for i,j in a)-sum(
        R(T*a[i][0],T*a[i+1][1],z) for i in range(len(a)-1))

def table(h):
    A,B=len(h),h[0];cnt=Counter()
    for r in range(1,A+1):
        for I in combinations(range(A),r):
            for c in range(1,B+1):
                for J in combinations(range(1,B+1),c):
                    M=max(k+sum(j<=h[i] for j in J) for k,i in enumerate(I,1))
                    for s in range(max(r,c),M):
                        cnt[s,r,c]+=1
    return cnt

def phi(h,m,n,cnt):
    A,B=len(h),h[0];D=Counter()
    for (s,r,c),v in cnt.items():
        D[s]+=v*C(m-A,s-r)*C(n-B,s-c)
    return sum((F((-1)**(s+1)*v,C(m+n-1,s)) for s,v in D.items() if v),F(0))

def profiles(k):
    q=[(0,)*k]
    for e in range(1,9):
        q += [h+(0,)*(k-len(h)) for h in parts(e,e) if len(h)<=k]
    return [(tuple(reversed(l)),r) for l in q for r in q if sum(l)+sum(r)==8]

def small_poly(k,L,R):
    W=[rook(k,8+t,L,R) for t in range(k+1)];v=0
    for s in range(k+1):
        vals=[w[s] for w in W];term=0
        for i in range(s+1):
            term+=vals[0]*bc(x,i)
            vals=[b-a for a,b in zip(vals,vals[1:])]
        v+=(-1)**s*term*factorial(s)*falling(k+7+x-s,k-s)
    assert not v.has(sp.Float)
    return sp.Poly(v,x,domain=sp.QQ)

def main():
    ct=lt=0
    for e in range(1,9):
        for h in parts(e,e):
            P=large_poly(h);assert not P.has(sp.Float)
            poly=sp.Poly(P,m,n,domain=sp.QQ)
            K=len(h)+h[0]-1
            assert poly.total_degree()<=K-1
            top=sum(v*p**i*(1-p)**j for (i,j),v in poly.terms() if i+j==K-1)
            assert sp.expand(top-boundary(h,p))==0,h
            ct+=1
            if e==8 and h not in bad:
                for a,b in [(8+x+y,8+y),(8+y,8+x+y)]:
                    Q=sp.Poly(P.subs({m:a,n:b},simultaneous=True),x,y,domain=sp.QQ)
                    assert min(Q.coeffs())>=0,(h,Q)
                    lt+=1
            if e==8 and h in bad:
                assert boundary(h,F(1,2))<0
    assert (ct,lt)==(66,36)
    print("66 exact boundary identities; 36 exact large-chain polynomials: PASS")
    for h,T in [((2,1),5),((3,2,1),7),((4,3,2,1),8)]:
        a=corners(h)
        assert all(boundary(h,F(i,i+j),T)>0 for i,j in a)
        assert all(boundary(h,F(a[i][0],a[i][0]+a[i+1][1]),T)<0 for i in range(len(a)-1))
    print("three exact dilation sign certificates: PASS")
    ct=ft=0
    for k in range(1,8):
        for L,R in profiles(k):
            P=small_poly(k,L,R);ct+=1
            assert min(P.coeffs())>=0,(k,L,R,P)
            for j in range(k,8):
                if max(a+b for a,b in zip(L,R))>j:continue
                w=rook(k,j,L,R)
                assert sum(F((-1)**s*w[s],comb(k+j-1,s)) for s in range(k+1))>=0
                ft+=1
    assert (ct,ft)==(854,2104)
    print("854 exact small-chain polynomials, 2104 finite patterns: PASS")
    hs=list(parts(8,8));T={h:table(h) for h in hs};found=[];count=0
    for d in range(16,105):
        for a in range(8,d-7):
            b=d-a
            for h in hs:
                z=phi(h,a,b,T[h]);count+=1
                if z<0:
                    assert d==104
                    found.append((a,b,h,z/d))
    expected=[(49,55,(5,1,1,1),F(-3,505793860)),
              (50,54,(5,1,1,1),F(-716,5690180925)),
              (54,50,(4,1,1,1,1),F(-716,5690180925)),
              (55,49,(4,1,1,1,1),F(-3,505793860))]
    assert count==88110 and found==expected,(count,found)
    for a,b,h,answer in found:
        L=(0,)*(a-len(h))+tuple(reversed(h));RR=(0,)*a
        W=rook(a,b,L,RR)
        assert sum(F((-1)**s*W[s],comb(a+b-1,s)) for s in range(min(a,b)+1))/(a+b)==answer
        assert ideal_c1(a,b,L,RR)==answer
    print("88110 exact Hall evaluations; all four minimum witnesses independently replayed: PASS")

if __name__=="__main__":
    main()
