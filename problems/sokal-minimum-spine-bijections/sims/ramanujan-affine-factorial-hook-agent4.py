#!/usr/bin/env python3
"""Exact diagnostics of the factorial-Schur smoothed tail expansion.
No finite tests are premises of the asymptotic proof. Python standard library.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import comb, prod
import random

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def fall(n,k):return prod(n-u for u in range(k))
def rise(n,k):return prod(n+u for u in range(k))
def det(a):
    a=[row[:] for row in a]; n=len(a); prev,sign=1,1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for j in range(k+1,n):
            for l in range(k+1,n):
                v,rem=divmod(a[j][l]*p-a[j][k]*a[k][l],prev)
                assert rem==0;a[j][l]=v
            a[j][k]=0
        prev=p
    return sign*a[-1][-1]

def tails(r,i,A):
    w=len(A); V=[[C(r,a-d) for a in A] for d in range(w)]; D=det(V); assert D>0
    T=[]
    for d in range(w):
        X=V[:];X[d]=[C(i,a-d) for a in A];T.append(F(D-det(X),D))
    return T

def smooth(r,B,H,j,T):return sum(F(C(H-d,j)*rise(B,d),rise(r,d))*T[d] for d in range(H-j+1))
def hook_det(A,h,q):
    w=len(A);l=w-h; rows=[k for k in range(w) if k!=l]+[w+q]
    return F(det([[fall(a,k) for a in A] for k in rows]),prod(A[j]-A[i] for j in range(w) for i in range(j)))
def hook_tab(A,h,q):
    w=len(A);b=[a-i for i,a in enumerate(A)]
    return sum(prod(b[c]+u for u,c in enumerate(I))*prod(b[e]-v for v,e in enumerate(J,1)) for I in combinations(range(w),h) for J in combinations_with_replacement(range(I[0],w),q))

def hook_expansion(r,B,t,j,A,hooks):
    w=len(A);R=r+w-1; z=F(0)
    for l in range(w-j):
        h=w-l
        for q in range(t):
            coefficient=sum((-1)**e*C(w-1-l-e,j)*C(w-1-l,e)*C(w+t-1-l-e,t-1-q)*F(rise(B,l+e),rise(r,l+e)) for e in range(w-1-l-j+1))
            z+=(-1)**q*coefficient*hooks[h,q]/fall(R-l,h+q)
    return z

def relative_approx(r,t,j,A):
    w=len(A);b=[a-i for i,a in enumerate(A)];p=[F(x,r) for x in b];L=j+1; W=F(0);Z=F(0)
    for I in combinations(range(w),L):
        omega=prod(F(b[c]+u,r) for u,c in enumerate(I));W+=omega
        phi=sum(prod((1-p[k]) for k in J) for n in range(t) for J in combinations_with_replacement(I,n))
        assert phi>=1
        Z+=omega*phi
    return Z,W

def run():
    rng=random.Random(7411229702); ident=tableau=partial=full=0;worst=F(0)
    for w in range(2,8):
        for r in (30,100):
            if r<=w:continue
            shapes=[tuple(range(1,w+1)),tuple(range(2,w+2)),tuple(range(r-1,r+w-1)),tuple(sorted(rng.sample(range(1,r+w-1),w)))]
            for m in range(1,w):
                shapes.append(tuple(range(1,m+1))+tuple(range(r-1,r+w-m-1)))
            for A in shapes:
                for t in range(1,min(5,w)+1):
                    T=tails(r,r-t,A)
                    hooks={(h,q):hook_det(A,h,q) for h in range(1,w+1) for q in range(t)}
                    if w<=6 and r==30:
                        for (h,q),v in hooks.items():
                            assert hook_tab(A,h,q)==v;tableau+=1
                    for B in {r-t,r-min(w-1,t+1)}:
                        for j in range(w):
                            z=smooth(r,B,w-1,j,T)
                            assert z==hook_expansion(r,B,t,j,A,hooks),(w,r,t,A,j)
                            ident+=1
                            approx,W=relative_approx(r,t,j,A)
                            worst=max(worst,abs(z-approx)*r/W)
                            if B==r-t:
                                assert z>=0;full+=1
                        for H in range(t,w-1):
                            for j in range(max(0,t-3),H+1):
                                BB=r-H;z=smooth(r,BB,H,j,T);c=w-1-H
                                f=lambda m:C(m-c,j)
                                gamma=[sum((-1)**(l-m)*C(l,m)*f(m) for m in range(l+1)) for l in range(w)]
                                assert gamma[c+j]==1 and not any(gamma[:c+j]);assert z==sum(gamma[l]*smooth(r,BB,w-1,l,T) for l in range(w))
                                assert z>=0,(w,r,t,A,H,j,z);partial+=1
    print('PASS',ident,'exact hook-expansion identities;',tableau,'factorial tableau identities;',full,'full smoothed signs;',partial,'high partial signs; max normalized relative-error diagnostic',float(worst))

def resolvent_smoothed(A,z):
    w=len(A); V=[[fall(a,d) for a in A] for d in range(w)]; D=det(V); common=prod(z+a for a in A)
    t=[]
    for d in range(w):
        W=V[:];W[d]=[V[d][m]*(common//(z+a)) for m,a in enumerate(A)]
        t.append(F(1,z+d)-F(det(W),D*common))
    return [sum(C(w-1-d,j)*t[d] for d in range(w-j)) for j in range(w)]

def resolvent_recur(A,z):
    p=[]
    for k,a in enumerate(A,1):
        p2=[(p[0] if p else 0)+F(1,z+k-1)-F(1,z+a)]
        for j in range(1,k):
            prev=p[j] if j<len(p) else F(0)
            p2.append(prev+((a-k+j+1)*p[j-1]+j*prev)/(z+a))
        p=p2
    return p

def test_resolvent_and_mixed():
    rng=random.Random(7411229702); rr=full=0
    for w in range(1,11):
        for _ in range(30):
            A=tuple(sorted(rng.sample(range(1,5*w+8),w)))
            for z in (1,3,11):
                assert resolvent_smoothed(A,z)==resolvent_recur(A,z),(w,A,z)
                rr+=w
    for w in range(2,8):
        for r,t in ((1000,30),(2500,50),(6400,80),(10000,100),(2500,1500)):
            for k in range(w+1):
                A=tuple(range(1,k+1))+tuple(range(r//2,r//2+w-k))
                T=tails(r,r-t,A)
                for j in range(w):
                    assert smooth(r,r-t,w-1,j,T)>0,(w,r,t,A,j)
                    full+=1
    print('PASS',rr,'exact rational resolvent recurrence identities;',full,'mixed-scale full smoothed signs')

if __name__=='__main__':
    run();test_resolvent_and_mixed()
