#!/usr/bin/env python3
"""Exact sparse width-two positivity certificate; requires SymPy.
All polynomial arithmetic is exact over Q. No floating point."""
from math import comb, factorial
from itertools import combinations
from collections import Counter
from fractions import Fraction as F
import sympy as sp

m,n,x,y=sp.symbols('m n x y')
def parts(e,cap):
    if not e:
        yield ();return
    for a in range(min(e,cap),0,-1):
        for h in parts(e-a,a):
            yield (a,)+h

def falling(z,k):
    return sp.prod((z-j for j in range(k)), start=sp.Integer(1))
def bc(z,k):
    return falling(z,k)/factorial(k)

def large_poly(h):
    A=len(h);B=h[0];K=A+B-1;cnt=Counter()
    for r in range(1,A+1):
        for I in combinations(range(A),r):
            for c in range(1,B+1):
                for J in combinations(range(1,B+1),c):
                    M=max(k+sum(j<=h[i] for j in J) for k,i in enumerate(I,1))
                    for s in range(max(r,c),M):
                        cnt[s,r,c]+=1
    return sp.expand(sum((-1)**(s+1)*v*bc(m-A,s-r)*bc(n-B,s-c)*
        factorial(s)*falling(m+n-1-s,K-s) for (s,r,c),v in cnt.items()))

def profiles(k):
    p=[(0,)*k]
    for e in range(1,8):
        p += [h+(0,)*(k-len(h)) for h in parts(e,e) if len(h)<=k]
    return [(tuple(reversed(l)),r) for l in p for r in p if sum(l)+sum(r)<=7]

def rook(m,n,L,R):
    P=[[1]+[0]*m for j in range(n+1)]
    for i in range(1,m+1):
        Q=[[1]+[0]*m for j in range(n+1)]
        for j in range(1,n+1):
            for s in range(1,min(i,j)+1):
                Q[j][s]=P[j][s]+Q[j-1][s]-P[j-1][s]+(P[j-1][s-1] if L[i-1]<j<=n-R[i-1] else 0)
        P=Q
    return P[n]

def small_poly(m,L,R):
    W=[rook(m,7+t,L,R) for t in range(m+1)]
    v=0
    for s in range(m+1):
        vals=[w[s] for w in W];term=0
        for k in range(s+1):
            term+=vals[0]*bc(x,k)
            vals=[b-a for a,b in zip(vals,vals[1:])]
        v+=(-1)**s*term*factorial(s)*falling(m+6+x-s,m-s)
    assert not v.has(sp.Float)
    return sp.Poly(sp.expand(v),x,domain=sp.QQ)

def ideal_c1(m,n,L,R):
    cur=[[0]*(n+1) for _ in range(m+1)];cur[0][0]=1;vals=[0]
    for t in range(m+n):
        p=[[0]*(n+2) for _ in range(m+2)]
        nxt=[[0]*(n+1) for _ in range(m+1)]
        for i in range(m+1):
            for j in range(n+1):
                p[i+1][j+1]=cur[i][j]+p[i][j+1]+p[i+1][j]-p[i][j]
                if (i==0 or j>=L[i-1]) and (i==m or j<=n-R[i]):
                    nxt[i][j]=p[i+1][j+1]
        cur=nxt;vals.append(cur[m][n])
    z=F(0)
    for k in range(1,m+n+1):
        vals=[b-a for a,b in zip(vals,vals[1:])]
        z+=F((-1)**(k-1)*vals[0],k)
    return z

def main():
    ct=0
    for e in range(1,8):
        for h in parts(e,e):
            P=large_poly(h)
            assert not P.has(sp.Float)
            for a,b in [(7+x+y,7+y),(7+y,7+x+y)]:
                q=sp.Poly(P.subs({m:a,n:b},simultaneous=True),x,y,domain=sp.QQ)
                assert min(q.coeffs())>=0,(h,q)
            ct+=1
    assert ct==44
    print('44 Ferrers patterns, 88 exact bivariate polynomials: PASS')
    ct=ft=0
    for k in range(1,7):
        for L,R in profiles(k):
            if sum(L)+sum(R)==0:continue
            P=small_poly(k,L,R);ct+=1
            assert min(P.coeffs())>=0,(k,L,R,P)
            for j in range(k,7):
                if max(a+b for a,b in zip(L,R))>j:continue
                w=rook(k,j,L,R)
                z=sum(F((-1)**s*w[s],comb(k+j-1,s)) for s in range(k+1))
                assert z>=0
                ft+=1
    assert (ct,ft)==(1052,2464)
    print('1052 exact univariate polynomials and 2464 finite patterns: PASS')
    for m0,n0,L,ans in [
        (22,21,(0,)*9+(4,)*12+(5,),F(-2098,3179576907)),
        (50,54,(0,)*46+(1,)*3+(5,),F(-716,5690180925))]:
        R=(0,)*m0
        W=rook(m0,n0,L,R)
        z=sum(F((-1)**s*W[s],comb(m0+n0-1,s)) for s in range(min(m0,n0)+1))/(m0+n0)
        assert z==ideal_c1(m0,n0,L,R)==ans
        print(m0,n0,'rook and Newton:',ans)
    m0,n0,a,b=22,21,13,4
    rect=F(comb(m0-1,a-1)*comb(n0-1,b-1),comb(m0+n0-1,a+b-1))
    extra=F(comb(n0+a-2,b)-(m0-a)*comb(n0+a-2,b-1),(m0+n0-1)*comb(m0+n0-2,b))
    assert (rect+extra)/(m0+n0)==F(-2098,3179576907)

if __name__=='__main__':main()
