#!/usr/bin/env python3
"""Exact scalar regressions for component-injection and minimum-rank bounds.
Input the collision ledger as for chord_descent55.py. Tests rational point
addition, lift coordinates, full exponent valuations, orientation shifts,
unsigned component index inputs and the finite descent-rank consequences.
The local group and rank theorems themselves remain mathematical proofs.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb,isqrt,prod
import re,sys
from sympy import factorint
from chord_descent55 import leg,allocation,same_squareclass


def val(a,p):
    a=F(a)
    if not a:return 10**9
    n,d=abs(a.numerator),a.denominator
    s=0
    while n%p==0:n//=p;s+=1
    while d%p==0:d//=p;s-=1
    return s


def add(P,Q,A,B):
    if P is None:return Q
    if Q is None:return P
    x,y=P;z,w=Q
    if x==z and y==-w:return None
    if x==z:m=F(3*x*x+2*A*x+B,2*y)
    else:m=F(w-y,z-x)
    X=m*m-A-x-z;Y=m*(x-X)-y
    assert Y*Y==X*(X*X+A*X+B)
    return X,Y


def neg(P):return P[0],-P[1]

def phi(P,A,B):
    if P is None or P[0]==0:return None
    x,y=P;return x+A+F(B,x),y*(1-F(B,x*x))


def psi(P,M):
    q=phi(P,-20,128*M)
    return None if q is None else (F(q[0],4),F(q[1],8))


def rank2(rows):
    basis={}
    for r in rows:
        while r:
            j=r.bit_length()-1
            if j in basis:r^=basis[j]
            else:basis[j]=r;break
    return len(basis)


def support(M,L):
    fm={int(p):int(e) for p,e in factorint(M).items()};fl={int(p):int(e) for p,e in factorint(L).items()}
    assert prod(p**e for p,e in fm.items())==M and prod(q**e for q,e in fl.items())==L
    P=[p for p in fm if p!=5 and p%4==1];Q=[q for q in fl if q!=5 and q%8 in (1,7)]
    I=[p for p in P if fm[p]%2 or not leg(5,p)];J=[q for q in Q if fl[q]%2 or not leg(5,q)]
    K=[sum(leg(q,p)<<j for j,q in enumerate(J)) for p in I]
    Kt=[sum(leg(p,q)<<i for i,p in enumerate(I)) + ((leg(5,q)<<len(I)) if 5 in fm else 0) for q in J]
    U=len(I)+len(J)+int(5 in fm)-rank2(K)-rank2(Kt)
    lowG=all(fm[p]<=2 or leg(5,p) for p in P);lowH=all(fl[q]<=2 or leg(5,q) for q in Q)
    return fm,fl,P,Q,U,lowG,lowH


def data(a,b,M,L,P,Q,fm,fl):
    x,y=sorted((2*a+5,2*b+5),reverse=True)
    A=x*x+y*y-5;P0=x*y
    PX=(-x*x,x*(y*y-5));PY=(-y*y,y*(x*x-5))
    S=(2*(x+y)**2,4*(x+y)*(A+P0));T=(2*(x-y)**2,4*(x-y)*(A-P0))
    for X,Y in [PX,PY]:assert Y*Y==X*(X*X+10*X-L)
    for X,Y in [S,T]:assert Y*Y==X*(X*X-20*X+128*M)
    g={p:allocation(x*x-5,y*y-5,p,fm[p],-1) for p in P}
    h={q:allocation(A,P0,q,fl[q],2) for q in Q}
    for p,k in g.items():
        e=fm[p]
        if 0<k<e:
            assert min(val(PX[1],p),F(e,2))==min(k,e-k)
            assert min(val(PY[1],p),F(e,2))==min(k,e-k)
        else:assert PX[0]%p!=(-5)%p and PY[0]%p!=(-5)%p
    for q,k in h.items():
        e=fl[q]
        if 0<k<e:
            assert min(val(S[1],q),F(e,2))==min(k,e-k)
            assert min(val(T[1],q),F(e,2))==min(k,e-k)
        else:assert S[0]%q!=10%q and T[0]%q!=10%q
    if x!=y:
        d=x*x-y*y;U=y*y-5;V=x*x-5;r=F(y*U+x*V,d)
        X=F(d*d+(U+V)**2,(x-y)**2);XT=F(128*M,X)
        assert XT==2*(x-y)**2
        assert psi((X,2*r*X),M)[0]==add(PX,neg(PY),10,-L)[0]
    a,b=x+y,x-y;u,v=2*(A+P0),2*(A-P0);r=F(-a*v-b*u,b*b-a*a)
    X=F((u+v)**2-2*(a*a-b*b)**2,4*(a-b)**2)
    assert X==F(L,y*y) and F(-L,X)==-y*y
    assert phi((X,r*X),10,-L)[0]==add(S,neg(T),-20,128*M)[0]
    return x,y,A,P0,PX,PY,S,T,g,h


def check(D,pairs):
    M=12*D+1;L=32*M-25
    fm,fl,P,Q,U,lowG,lowH=support(M,L)
    square=isqrt(M)**2==M;b=1+int(not square)
    assert U>=b
    if U==b and (lowG or lowH):assert len(pairs)==1
    data0=[data(a,b0,M,L,P,Q,fm,fl) for a,b0 in pairs]
    counts=[0]*7
    for i,j in combinations(data0,2):
        x,y,A,P0,PX,PY,S,T,g,h=i;z,w,C,Q0,QX,QY,SS,TT,G,H=j
        U0,V=y*y-5,w*w-5;d=x*x-z*z;r=F(z*U0+x*V,d)
        X=F(d*d+(U0+V)**2,(x-z)**2);XT=F(128*M,X)
        qp=(X,2*r*X);assert qp[1]**2==X*(X*X-20*X+128*M)
        assert psi(qp,M)[0]==add(PX,neg(QX),10,-L)[0]
        a,b0=x+y,z+w;u,v=2*(A+P0),2*(C+Q0);r1=F(-a*v-b0*u,b0*b0-a*a)
        Y=F((u+v)**2-2*(a*a-b0*b0)**2,4*(a-b0)**2);YT=F(-L,Y)
        qh=(Y,r1*Y);assert qh[1]**2==Y*(Y*Y+10*Y-L)
        assert phi(qh,10,-L)[0]==add(S,neg(SS),-20,128*M)[0]
        counts[0]+=1
        for p in P:
            e=fm[p];k,k0=g[p],G[p]
            assert val(X,p)%2==(k-k0)%2
            if k!=k0:
                assert val(X,p)==abs(k-k0)+2*val(x+z,p);counts[1]+=1
            if k+k0!=e:
                assert val(XT,p)==abs(k+k0-e)+2*val(x-z,p);counts[2]+=1
            if e>1:counts[3]+=1
        for q in Q:
            e=fl[q];k,k0=h[q],H[q]
            assert val(Y,q)%2==(k-k0)%2
            if k!=k0:
                assert val(Y,q)==abs(k-k0)+2*val(a+b0,q);counts[4]+=1
            if k+k0!=e:
                assert val(YT,q)==abs(k+k0-e)+2*val(a-b0,q);counts[5]+=1
            if e>1:counts[6]+=1
    return counts


def main():
    total=[0]*7;n=0
    for line in sys.stdin:
        m=re.match(r'(?:REPEAT|TRIPLE) (\d+) multiplicity (\d+) pairs(.*)',line)
        if m is None:continue
        D,k=map(int,m.group(1,2));pairs=[tuple(map(int,p)) for p in re.findall(r'\((\d+),(\d+)\)',m.group(3))]
        assert len(pairs)==k
        c=check(D,pairs);total=[a+b for a,b in zip(total,c)];n+=1
    assert n>0
    print('PASS levels:',n,'chords / G unequal / G noncomplement / G repeated prime / H unequal / H noncomplement / H repeated prime:',total)

if __name__=='__main__':main()
