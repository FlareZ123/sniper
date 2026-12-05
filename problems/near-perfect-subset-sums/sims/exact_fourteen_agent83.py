#!/usr/bin/env python3
"""Exact r=14 certificate. Run with C++17 compiler g++ available."""
from math import comb, isqrt
from fractions import Fraction
from itertools import product
from pathlib import Path
import subprocess, tempfile
r=14
C=lambda n,k:comb(n,k) if 0<=k<=n else 0

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def smooth(n):
    for p in (2,3,5,7,11,13):
        while n%p==0:n//=p
    return n==1

def large_prime_filter(m):
    h=m
    for p in (2,3,5,7,11,13):
        while h%p==0:h//=p
    return h==1 or (m//h>7 and all(smooth(m-i) for i in range(1,r)))

def kroots(m):
    out=[]
    for b in range(m//2+1):
        x=m-2*b;a,c=1,x
        for k in range(1,r):a,c=c,x*c-k*(m-k+1)*a
        if c==0:out.append(b)
    return out

def beta(m,k):
    return Fraction(4*k,m)+sum(Fraction(4**d*C(m,2*d-r)*C(m-2*d,k-d),C(2*d,2*d-r)*C(m,k)) for d in range(8,k+1))

def coefficient(n,w,p):
    ps=[sum(a*pow(w,j*i,p) for i,a in enumerate(n))%p for j in range(1,r+1)]
    e=[1]
    for k in range(1,r+1):e.append(sum((-1)**(j-1)*ps[j-1]*e[k-j] for j in range(1,k+1))*pow(k,-1,p)%p)
    return e[r]

def dp(n,mod=None):
    q=len(n);D=[[0]*q for _ in range(r+1)];D[0][0]=1
    for i,a in enumerate(n):
        E=[[0]*q for _ in range(r+1)]
        for k in range(r+1):
            for j in range(min(a,r-k)+1):
                b=C(a,j)
                for x in range(q):E[k+j][(x+i*j)%q]+=D[k][x]*b
        D=[[a%mod for a in row] for row in E] if mod else E
    return D

def lambda_zero(j,p):
    return [k for k in range(1,p) if sum((-1)**(a-1)*C(j,r-a)*pow(a,k-1,p) for a in range(1,r+1))%p==0]

def mixed_sparse(m,p,q):
    assert prime(p) and prime(q) and p>r and q!=p and r%q and m%q==0
    assert C(m,r)%p==C(m,r)%q==0 and C(m,r)%p**2!=0
    c,j=divmod(m,p);K=m//q+j-1
    assert 0<j<r and K<p-1
    assert all(sum((-1)**(a-1)*C(m//q,(r-a)//q)*pow(a,k-1,p) for a in range(1,r+1) if a%q==r%q)%p for k in range(1,p))
    assert not any(j<k<=K for k in lambda_zero(j,p))
    print('mixed sparse',m,p,q,K)

def main():
    U=52;a=[1,U]
    for n in range(1,r):a.append((U+n)*a[-1]-2*U*n*a[-2])
    assert min(a)>0
    ms=[m for m in range(28,U*U+3) if all((1-beta(m,k))*C(m,k)<=C(U+k-1,k)**2 for k in range(1,r) if m>=4*k)]
    assert (len(ms),max(ms))==(585,612)
    ms=[m for m in ms if large_prime_filter(m)];assert len(ms)==161
    ms=[m for m in ms if C(m,r)%2 or kroots(m)]
    assert ms==[28,30,36,63,78,98,110,126,143,175,270,286,350,351,462,495]
    print('16 arithmetic survivors',ms)
    assert prime(101) and 10**2%101==100
    for m in (28,36,98):
        assert C(m,r)%4==0 and kroots(m) and all(b%2 for b in kroots(m))
        tested=0
        for b in kroots(m):
            for a in range(m-b+1):
                for c in range(b+1):
                    ns=(a,c,m-b-a,b-c);tested+=1
                    if coefficient(ns,10,101) or coefficient(ns,91,101):continue
                    assert len(set(dp(ns)[r]))>1
        print('C4 exclusion',m,tested)
    for m,p,L,d in ((30,29,28,1),(63,31,30,1),(175,29,28,1),(270,269,134,2),(462,461,92,5)):
        c,j=divmod(m,p);assert prime(p) and p>r and j==1 and 1<=c<=p-2 and 2*c<=r
        x=r*pow(r-1,-1,p)%p
        assert L==next(k for k in range(1,p) if pow(x,k,p)==1) and L*d==p-1 and L>=3
        assert d==1 or L>=d>=2 and 2*(d-1)*m<d*L*(L-d+1)
        print('resonance exclusion',m,p)
    assert prime(31) and pow(5,3,31)==1
    for m in (78,110,126,143):
        assert C(m,r)%3==0
        hits=[]
        for a in range(m//3+1):
            for b in range(a,(m-a)//2+1):
                ns=(a,b,m-a-b)
                if coefficient(ns,5,31) or coefficient(ns,25,31):continue
                if len(set(dp(ns)[r]))==1:hits.append(ns)
        assert hits==([(m//3,)*3] if m in (78,126) else [])
        print('C3',m,hits)
    mixed_sparse(78,67,3);mixed_sparse(126,59,3)
    for m,expected in ((350,(0,)*5),(495,(4,)*5)):
        assert C(m,r)%5==0
        hits=[]
        for ns in product(range(5),repeat=5):
            if (m-sum(ns))%5:continue
            B=(m-sum(ns))//5;D=dp(ns,5)
            if all(sum(C(B,j)*D[r-5*j][x] for j in range(r//5+1))%5==C(m,r)//5%5 for x in range(5)):hits.append(ns)
        assert hits==[expected]
        print('C5 remainder sieve',m,hits)
    mixed_sparse(350,347,5);mixed_sparse(495,163,5)
    for m,p in ((286,283),(351,349)):
        j=m-p;q=5
        assert prime(p) and prime(q) and p>r and 0<j<r and 1+j<p
        assert C(m,r)%p==C(m,r)%q==0 and C(m,r)%p**2!=0
        assert lambda_zero(j,p)==list(range(1,j+1)) and 2*j*m<p*(p-j)
        assert q*C(p-j,r)>C(m,r)
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/'r14')
        subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('exact_fourteen_agent83.cpp')),'-o',exe],check=True)
        subprocess.run([exe],check=True)
    print('PASS: all 16 survivors excluded')

if __name__=='__main__':main()
