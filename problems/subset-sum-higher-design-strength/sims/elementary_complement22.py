#!/usr/bin/env python3
"""Exact diagnostics for the elementary-complement centered-residue reduction.
The proofs of the vector identities and residue reduction are in the manuscript.
The central discriminant scan is bounded evidence, not an unbounded exclusion.
"""
from fractions import Fraction
from itertools import product
from math import comb,isqrt
from random import Random
from zero_complement22 import C,numerator,lead,prefix_eps

def triangle(d,t,X,y):
    return sum((X-i*y)%d <= t-i for i in range(1,t+1))
def triangle_sub(d,t,X,y,I):
    return sum(i in I and (X-i*y)%d <= t-i for i in range(1,t+1))
def interval_count(d,u,X,y,i):
    h=(X-i*y)%d
    return (u-i-h)//d+1 if h<=u-i else 0
def signed_raw(d,p,N,k,X,y,mixed,multiples=False):
    e=d*p if mixed else d
    M=N//p if mixed else N
    return sum((-1)**q*C(M,q)*sum(interval_count(d,k-e*q,X,y,i)
        for i in range(1,k-e*q+1) if i%d and (not multiples or i%p==0))
        for q in range(k//e+1))
def coeffs(d,p,N,k):
    K,t=divmod(k,d);l,r=divmod(k,p);L=N//p;J,s=divmod(l,d)
    U=(-1)**J*C(L-1,J);B=(-1)**K*C(N-2,K);D=(-1)**K*C(N-2,K-1)
    a=(K+1-Fraction(B,U))/N;b=(-K-Fraction(D,U))/N
    return K,t,l,r,L,J,s,U,B,D,a,b

def identities():
    rng=Random(221226);tests=0;endpoint=0
    for d,p,R in [(3,5,2),(5,7,2),(7,5,2),(11,5,2),(3,7,2),(5,11,2),(7,11,2),(11,7,2),(3,5,3),(7,5,3)]:
        N=p**R;n=d*N
        for k in sorted({p,d,2*d-1,2*d,2*d+1,3*d-1,*[rng.randint(2,min((n-3)//2,220)) for _ in range(15)]}):
            if not 2<=k<=(n-3)//2:continue
            K,t,l,r,L,J,s,U,B,D,a,b=coeffs(d,p,N,k)
            if K>=2:
                assert not 0<=a<=1
                assert 1-a-b
            if K>=3:assert not -1<=b<=0
            T=K-Fraction(p*L*J,L-1)
            I={p*j%d for j in range(1,s+1)}
            Ineg={(-i)%d for i in I}
            for X in range(d):
                vectors=[[],[],[],[],[]]
                for y in range(d):
                    P=triangle(d,t,X,y);Q=triangle(d,d-2-t,d-1-X,y)
                    Wplus=sum((X-p*j*y)%d <= (k-p*j)%d for j in range(1,s+1))
                    V=signed_raw(d,p,N,k,X,y,True)
                    W=signed_raw(d,p,N,k,X,y,True,True)
                    LD=signed_raw(d,p,N,k,X,y,False)
                    Ppart=triangle_sub(d,t,X,y,I);Qpart=triangle_sub(d,d-2-t,d-1-X,y,Ineg)
                    vectors[0].append(V-U*((T+1)*P-T*Q))
                    vectors[1].append(W-U*(Wplus-Fraction(J,L-1)*(P-Q)))
                    vectors[2].append(LD-B*P-D*Q)
                    vectors[3].append(V-LD-N*W-N*U*(a*P+b*Q-Wplus))
                    vectors[4].append(Wplus-Ppart+Qpart)
                assert all(len(set(v))==1 for v in vectors),(d,p,R,k,X,vectors)
                tests+=1
            if t==d-1:
                X=(d-1)//2
                Wplus=[sum((X-p*j*y)%d<=(k-p*j)%d for j in range(1,s+1)) for y in range(d)]
                assert (len(set(Wplus))==1)==(s in (0,d-1))
                endpoint+=1
    return tests,endpoint

def predicted(d,p,N,k,X):
    K,t,l,r,L,J,s,U,B,D,a,b=coeffs(d,p,N,k)
    return K>=2 and t==d-1 and X==(d-1)//2 and s in (0,d-1) and numerator(p,p,d*L,l,r)==0

def literal(d,p,R):
    N=p**R;mod=[d]+[p]*R;pts=list(product(*(range(t) for t in mod)));idx={x:i for i,x in enumerate(pts)};n=len(pts);K=(n-3)//2
    sub=[[idx[tuple((a-b)%m for a,b,m in zip(t,x,mod))] for t in pts] for x in pts]
    deleted={idx[(0,)+(0,)*R],idx[(1,)+(0,)*R]};allowed=[i for i in range(n) if i not in deleted]
    dp=[[0]*n for _ in range(K+1)];dp[0][0]=1
    for num,x in enumerate(allowed):
        for k in range(min(num+1,K),0,-1):
            row=dp[k];prev=dp[k-1]
            for t,tx in enumerate(sub[x]):row[t]+=prev[tx]
    cases=central=0
    for k in range(2,K+1):
        for X in range(d):
            t=idx[(X,)+(0,)*R]
            vals=[]
            for x in range(n):
                tx=t;val=0
                for i in range(1,k+1):
                    tx=sub[x][tx];val+=(-1)**(i-1)*dp[k-i][tx]
                vals.append(val)
            const=len({vals[x] for x in allowed})==1
            assert const==predicted(d,p,N,k,X),(d,p,R,k,X,const)
            cases+=1
            l,r=divmod(k,p)
            if k%d==d-1 and X==(d-1)//2 and l%d in (0,d-1) and l>=1:
                # GL_R(p) makes the pure-p character sum integral. Use the
                # coefficient counts of a fixed nonzero order-p character.
                coeff=[sum(vals[x] for x in range(n) if pts[x][1]==j) for j in range(p)]
                assert len(set(coeff[1:]))==1
                pure=(-1)**(k-1)*(coeff[0]-coeff[1])
                assert pure==lead(p,p,d*(N//p),l,r)
                assert all(len({vals[x] for x in range(n) if pts[x][1:]==w})==1 for w in set(pt[1:] for pt in pts))
                central+=1
    return cases,central

def central_scan(P=10000,H=6):
    sieve=bytearray(b'\1')*(P+1);sieve[:2]=b'\0\0'
    for a in range(2,isqrt(P)+1):
        if sieve[a]:sieve[a*a::a]=b'\0'*((P-a*a)//a+1)
    primes=[i for i in range(3,P+1,2) if sieve[i]]
    checks=0;roots=[]
    # Complement the size if necessary so l=0 mod d. Then d^2 divides u.
    for p in primes:
        if p<5:continue
        for d in primes:
            if d*d>=p-1:break
            for h in range(1,H+1):
                m=d*p**h;prod=(m-1)*(m-2)
                for u in range(d*d,p-1,d*d):
                    if u*(u-1)*prod%(p-1):continue
                    checks+=1;c=u*(u-1)*prod//(p-1);b=(p+2*u)*m-4*u;D=b*b-8*p*c
                    if D<0:continue
                    z=isqrt(D)
                    if z*z!=D:continue
                    for w in {b-z,b+z}:
                        if w%(4*p*d):continue
                        l=w//(4*p);k=p*l+u-1
                        if 2<=k<=d*p**(h+1)-4:
                            assert numerator(p,p,m,l,u-1)==0
                            roots.append((d,p,h+1,l,u-1,k))
    return checks,roots

if __name__=='__main__':
    print('vector identities and centered tests',identities(),flush=True)
    for d,p,R in [(3,5,2),(3,7,2),(7,5,2)]:
        print('literal',d,p,R,literal(d,p,R),flush=True)
    print('bounded central discriminant scan',central_scan(),flush=True)
