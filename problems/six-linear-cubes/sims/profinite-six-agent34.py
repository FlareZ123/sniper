#!/usr/bin/env python3
"""Exact construction of a six-cube represented integer in any residue class.
No external libraries. Run directly for deterministic tests.
"""
from fractions import Fraction as F
from math import gcd, lcm
from itertools import product

# Each row: target, positive slope magnitudes A, pair sums C, pair differences B.
SEEDS = {
    1: ((3,4,5),(1,1,-1),(1,3,3)),
    2: ((1,2,3),(1,2,-1),(1,2,3)),
    3: ((1,2,1),(1,1,-5),(-5,5,1)),
    4: ((21,28,27),(17,36,-49),(3,58,45)),
    6: ((2,2,1),(-1,-1,8),(-9,9,0)),
    9: ((1,1,2),(1,3,-1),(-1,1,1)),
    12: ((1,1,1),(1,1,-2),(-3,3,0)),
    18: ((1,11,3),(-1,-2,27),(-79,22,5)),
    36: ((1,1,1),(1,1,-2),(-5,5,0)),
}

def coeffs(A,C,B):
    """All four coefficients of the six cubes, in increasing x order."""
    coeff = [F(0)]*4
    for a,c,b in zip(A,C,B):
        for s,t in ((a,F(c+b,2)),(-a,F(c-b,2))):
            coeff[0] += t**3
            coeff[1] += 3*s*t*t
            coeff[2] += 3*s*s*t
            coeff[3] += s**3
    return tuple(coeff)

def check(A,C,B):
    assert all(A) and all(C)
    assert all((c-b)%2==0 for c,b in zip(C,B))
    assert all(isinstance(z,int) for seq in (A,C,B) for z in seq)
    v = coeffs(A,C,B)
    assert v[1:] == (0,0,0) and v[0].denominator == 1
    return int(v[0])

def scale(row,t):
    A,C,B=row
    return A,tuple(t*c for c in C),tuple(t*b for b in B)

def equal_slopes(q,y,sign=1):
    return ((1,1,1),tuple(sign*c for c in (-1,-q,q+1)),
            tuple(sign*b for b in (-2*q*(y+1)-1,2*y-q,-q-1)))

def vp(n,p):
    assert n != 0
    v=0
    while n%p==0: n//=p; v+=1
    return v

def lift(f,p,k,z):
    """Lift a simple root from mod p to mod p^k by exact digit search."""
    assert k>=1 and f(z)%p==0
    m=p
    for _ in range(1,k):
        roots=[z+j*m for j in range(p) if f(z+j*m)%(m*p)==0]
        assert len(roots)==1
        z=roots[0];m*=p
    return z

def local(N,p,k):
    """Actual integral exact identity, with target congruent to N mod p^k."""
    m=p**k
    if N%m==0:
        row=equal_slopes(1,0) # exact zero, all C nonzero
    elif p in (2,3):
        v=vp(N,p);r=v%3;e=v//3;u=N//p**v
        L=k-v
        if p==2:
            seed=2**r
            t=lift(lambda z:z**3-u,2,L,1)
        else:
            s=next(s for s in (1,2,4) if (u*pow(s,-1,9))%9 in (1,8))
            seed=3**r*s
            mod=3**max(2,L)
            ratio=u*pow(s,-1,mod)%mod
            sign=1 if ratio%9==1 else -1
            R=(sign*ratio%mod-1)//9
            z=0 if L<=2 else lift(lambda z:z+3*z*z+3*z**3-R,3,L-2,R%3)
            t=sign*(1+3*z)
        row=scale(SEEDS[seed],p**e*t)
    else:
        # q(q+1) values with a noncritical representative preferred.
        S={}
        for q in range(p):
            v=q*(q+1)%p
            if v not in S or (2*q+1)%p: S[v]=q
        n=-N*pow(3,-1,p)%p
        if n==0:
            sign,q,y=1,1,0
        else:
            found=None
            for sign in (1,-1):
                for s,q in S.items():
                    if not s: continue
                    t=sign*n*pow(s,-1,p)%p
                    if t not in S: continue
                    y=S[t]
                    if (2*q+1)%p or (2*y+1)%p:
                        found=(sign,q,y);break
                if found:break
            assert found is not None
            sign,q,y=found
        f=lambda q,y:-3*sign*q*(q+1)*y*(y+1)-N
        if (2*y+1)*q*(q+1)%p:
            y=lift(lambda z:f(q,z),p,k,y)
        else:
            q=lift(lambda z:f(z,y),p,k,q)
        row=equal_slopes(q,y,sign)
    assert check(*row)%m==N%m
    return row

def factors(m):
    p=2
    while p*p<=m:
        if m%p==0:
            k=0
            while m%p==0:m//=p;k+=1
            yield p,k
        p+=1 if p==2 else 2
    if m>1:yield m,1

def crt(res):
    x,m=0,1
    for y,n in res:
        x+=m*((y-x)*pow(m,-1,n)%n);m*=n
    return x or m # positive representatives (slopes nonzero)

def construct(N,M):
    assert M>=1
    if M==1:return SEEDS[1]
    data=[]
    for p,k in factors(M):
        A,C,B=local(N,p,k)
        a,c=vp(A[2],p),vp(C[2],p)
        K=k+3*a+c+(p==2)
        data.append((A+C[:2]+B[:2],p**K))
    a1,a2,a3,c1,c2,b1,b2=(crt([(row[j],m) for row,m in data]) for j in range(7))
    c3=-F(c1*a1*a1+c2*a2*a2,a3*a3)
    b3=-F(a1*c1*b1+a2*c2*b2,a3*c3)
    A=(a1,a2,a3);C=(F(c1),F(c2),c3);B=(F(b1),F(b2),b3)
    d=lcm(*(z.denominator for c,b in zip(C,B) for z in ((c+b)/2,(c-b)/2)))
    assert gcd(d,M)==1
    t=d*pow(d,-1,M)
    assert t%M==1
    A=tuple(t*a for a in A);C=tuple(int(t*c) for c in C);B=tuple(int(t*b) for b in B)
    assert check(A,C,B)%M==N%M
    return A,C,B

if __name__=='__main__':
    for n,row in SEEDS.items(): assert check(*row)==n
    for q,y in product(range(-8,9),repeat=2):
        if q not in (0,-1): assert check(*equal_slopes(q,y))==-3*q*(q+1)*y*(y+1)
    count=0;maxbits=0
    for M in range(1,81):
        for N in range(M):
            row=construct(N,M);v=check(*row)
            assert v%M==N;count+=1
            maxbits=max(maxbits,max(abs(z).bit_length() for seq in row for z in seq))
    for M in (2**8,3**6,5**3,7**3,11**3,2**8*3**6*5**3*7**2,101*103*107):
        for N in (-1001,-18,-9,-5,-4,-1,0,1,2,3,4,5,6,9,18,36,1234567):
            row=construct(N,M);assert check(*row)%M==N%M;count+=1
            maxbits=max(maxbits,max(abs(z).bit_length() for seq in row for z in seq))
    print('PASS: 9 seeds; exact CRT identities:',count,'; max coefficient bits:',maxbits)
