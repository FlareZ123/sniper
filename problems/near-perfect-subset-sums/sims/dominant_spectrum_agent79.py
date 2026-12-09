#!/usr/bin/env python3
"""Diagnostics for prime-power spectral filters; standard library only.
Uses min_switch_agent79.py from the same directory for projective coordinates.
Finite checks are not used in the unbounded proof.
"""
from math import gcd, comb
from itertools import combinations
from functools import lru_cache
import argparse
try:
    from min_switch_agent79 import primes, primitive_root, cyclic_shortest
except ImportError:
    from min_switch import primes, primitive_root, cyclic_shortest

def prime_powers(n):
    out=[]
    q=2
    while q*q<=n:
        if n%q==0:
            D=1
            while n%q==0:n//=q;D*=q
            out.append((q,D))
        q+=1
    if n>1:out.append((n,n))
    return out

def divisors(n):
    return [i for i in range(1,n+1) if n%i==0]

def trim(a):
    while a and not a[-1]:a.pop()
    return a

def prem(a,b,q):
    a=trim([x%q for x in a]);b=trim([x%q for x in b])
    inv=pow(b[-1],-1,q)
    while len(a)>=len(b):
        k=len(a)-len(b);v=a[-1]*inv%q
        for i,x in enumerate(b):a[i+k]=(a[i+k]-v*x)%q
        trim(a)
    return a

def common(a,b,q):
    a=trim([x%q for x in a]);b=trim([x%q for x in b])
    while b:a,b=b,prem(a,b,q)
    return len(a)>1

def exact_div(a,b):
    a=a[:];v=[0]*(len(a)-len(b)+1)
    assert b[-1]==1
    while len(a)>=len(b):
        k=len(a)-len(b);v[k]=a[-1]
        for i,x in enumerate(b):a[i+k]-=v[k]*x
        trim(a)
    assert not a
    return v

@lru_cache(None)
def cyclo(n):
    a=[-1]+[0]*(n-1)+[1]
    for e in divisors(n)[:-1]:a=exact_div(a,list(cyclo(e)))
    return tuple(a)

@lru_cache(None)
def filter_poly(d,ell):
    a=[0]*(d-d//ell+1)
    for i in range(ell):a[i*(d//ell)]=1
    return tuple(a)

def Q(k):return [2]+[1]*(k-1)

def order(q,e):
    v=q%e;f=1
    while v!=1:
        v=v*q%e;f+=1
        assert f<=e
    return f

def detmod(a,q):
    a=[list(row) for row in a];n=len(a);det=1
    for i in range(n):
        pivot=next((j for j in range(i,n) if a[j][i]%q),None)
        if pivot is None:return 0
        if pivot!=i:a[i],a[pivot]=a[pivot],a[i];det=-det
        x=a[i][i]%q;det=det*x%q;inv=pow(x,-1,q)
        for j in range(i+1,n):
            v=a[j][i]*inv%q
            if v:
                for k in range(i+1,n):a[j][k]=(a[j][k]-v*a[i][k])%q
    return det%q

def matmul(a,b,q):
    n=len(a);c=[[0]*n for _ in range(n)]
    for i in range(n):
        for j,x in enumerate(a[i]):
            if x:
                for k,y in enumerate(b[j]):c[i][k]=(c[i][k]+x*y)%q
    return c

def matpow(a,n,q):
    z=[[int(i==j) for j in range(len(a))] for i in range(len(a))]
    while n:
        if n&1:z=matmul(z,a,q)
        n//=2
        if n:a=matmul(a,a,q)
    return z

@lru_cache(None)
def norm_zero(k,f,d0,q):
    # Compound matrix: eigenvalues are products of f roots of Q_k.
    n=k-1;c=[[0]*n for _ in range(n)]
    for i in range(n-1):c[i+1][i]=1
    for i,x in enumerate(Q(k)[:-1]):c[i][-1]=-x%q
    ids=list(combinations(range(n),f))
    a=[[detmod([[c[i][j] for j in J] for i in I],q) for J in ids] for I in ids]
    z=matpow(a,d0,q)
    for i in range(len(z)):z[i][i]=(z[i][i]-1)%q
    return detmod(z,q)==0

def full_spectral(d,ell,k,q):
    assert d%q!=0
    return common(Q(k),filter_poly(d,ell),q)

def classes(dmax,kmax):
    count=bad=norm=res=0
    qs=primes(2*dmax+3)
    for d in range(3,dmax+1):
        for ell,D in prime_powers(d):
            d0=d//D
            for k in range(2,min(kmax,d-1)+1):
                C=1
                while C*ell<=k-1 and C*ell<=D:C*=ell
                step=D//C
                for q in qs:
                    if q>2*d+3:break
                    if d%q==0:continue
                    count+=1
                    if not full_spectral(d,ell,k,q):continue
                    bad+=1
                    if ell==2 or q%ell==1:
                        assert q%step in ({1%step,(-1)%step} if ell==2 else {1%step})
                        res+=1
                    else:
                        found=False
                        for e in divisors(d):
                            if e%D or not common(Q(k),cyclo(e),q):continue
                            f=order(q,e)
                            assert f<=k-1 and q**f>D
                            assert norm_zero(k,f,d0,q),(d,ell,k,q,e,f)
                            found=True
                        assert found
                        norm+=1
    print('dominant spectral gcd tests',count,'bad',bad,'residue',res,'norm',norm,flush=True)

def two_power_classes(dmax):
    count=bad=0;d=8
    while d<=dmax:
        for k in range(2,d):
            for q in primes(2*d+3):
                if q==2:continue
                count+=1
                if full_spectral(d,2,k,q):
                    bad+=1;assert q%d in (1,d//2-1),(d,k,q)
        d*=2
    print('power-two arbitrary-step gcd tests',count,'full bad',bad,flush=True)

def vbin(m,r,q):
    ans=0;n=m-r
    while m:
        m//=q;r//=q;n//=q;ans+=m-r-n
    return ans

def small_fermat():
    p=17;d=8;m=19;root=primitive_root(p)
    log={pow(root,i,p):i%d for i in range(p-1)}
    rows=[]
    for s in range(3,(p+2)//2+1):
        u=s*pow(s-1,-1,p)%p;v=(s-2)*pow(s-1,-1,p)%p
        a,b=log[u],log[v]
        if gcd(d,gcd(a,b))!=1:continue
        g=cyclic_shortest(d,a,b)
        if gcd(a,d)!=1:a,b=b,a
        k=b*pow(a,-1,d)%d
        N=comb(m,s)//p
        if 2*g<=s:kind='direct'
        elif s==3:
            assert k==6 and N==3*19
            assert not common(Q(k),[-1]+[0]*(d-1)+[1],19)
            assert d>3;kind='all pair differences in K[3]'
        elif s==5:
            assert k==5
            cap=1
            for q,D in prime_powers(N):
                if q==2 or full_spectral(d,2,k,q):cap*=D
            assert cap==4 and 1+d//2>cap;kind='signed single-mask bound'
        else:raise AssertionError((s,k,g))
        rows.append((s,k,g,N,kind))
    print('p=17 full-component cases',rows,flush=True)

def fermat_arithmetic():
    count=0
    for d in [128,32768,2**31,2**63]:
        h=d.bit_length()-1;m=2*d+3;L=d//2
        assert h%2==1 and h>=7
        assert (d//2-1)==(2**((h-1)//2)-1)*(2**((h-1)//2)+1)
        assert (d+1)%3==0
        for R in range(3,8):
            cap=2**vbin(m,R,2)
            assert (R==3 and cap==1) or (R>=4 and cap==L)
            assert (2 if R==3 else L+1)>cap
        assert comb(L,2)>m and comb(L,4)>m*m
        count+=1
    print('symbolic-bound samples (not primality assertions)',count,flush=True)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--dmax',type=int,default=80);ap.add_argument('--kmax',type=int,default=8);ap.add_argument('--two-power-max',type=int,default=128);a=ap.parse_args()
    classes(a.dmax,a.kmax);two_power_classes(a.two_power_max);small_fermat();fermat_arithmetic()

if __name__=='__main__':main()
