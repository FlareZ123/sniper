#!/usr/bin/env python3
"""Exact effective-radius-20 certificate. Python 3 and C++17."""
from math import comb,isqrt
from fractions import Fraction
from itertools import product
from pathlib import Path
import subprocess,tempfile
r,U=20,82
C=lambda n,k:comb(n,k) if 0<=k<=n else 0
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
ps=[p for p in range(2,r+1) if prime(p)]
def rough(m):
    for p in ps:
        while m%p==0:m//=p
    return m
def vp(n,p):
    k=0
    while n%p==0:n//=p;k+=1
    return k
def roots(m):
    for b in range(m//2+1):
        x=m-2*b;a,c=1,x
        for k in range(1,r):a,c=c,x*c-k*(m-k+1)*a
        if c==0:yield b
def beta(m,k):
    return Fraction(4*k,m)+sum(Fraction(4**d*C(m,2*d-r)*C(m-2*d,k-d),C(2*d,2*d-r)*C(m,k)) for d in range(r//2+1,k+1))
def passes(m,k):
    return m<4*k or (1-beta(m,k))*C(m,k)<=C(U+k-1,k)**2
def resonance(m):
    for p in range(r+1,m):
        if not prime(p):continue
        c,j=divmod(m,p)
        if j!=1 or not 1<=c<=p-2 or 2*c>r:continue
        x=r*pow(r-1,-1,p)%p
        L=next(k for k in range(1,p) if pow(x,k,p)==1)
        d=(p-1)//L
        if L>=3 and (d==1 or (L>=d>=2 and 2*(d-1)*m<d*L*(L-d+1))):
            return (m,p,c,L,d)
def lambdas(j,p):
    return [sum((-1)**(a-1)*C(j,r-a)*pow(a,k-1,p) for a in range(1,r+1))%p for k in range(1,p)]
def sparse(m,p,q,extra=0):
    c,j=divmod(m,p);K=m//q+j-1+extra
    assert prime(p) and prime(q) and p>r and q!=p and r%q and m%q==extra
    assert C(m,r)%q==0 and vp(C(m,r),p)==1 and 0<j<r and K<p-1
    L=lambdas(j,p)
    assert all(L[k-1] for k in range(j+1,K+1))
    b=m//q
    if not extra:
        for k in range(1,p):
            assert sum((-1)**(a-1)*C(b,(r-a)//q)*pow(a,k-1,p) for a in range(1,r+1) if a%q==r%q)%p
    else:
        assert q==3 and extra==1 and r%3==2
        for k in range(1,p):
            A=sum((-1)**(a-1)*C(b,(r-a)//3)*pow(a,k-1,p) for a in range(1,r+1) if a%3==2)%p
            B=sum((-1)**(a-1)*C(b,(r-a-1)//3)*pow(a,k-1,p) for a in range(1,r+1) if a%3==1)%p
            assert (A-B)%p and ((A+B)%p!=0)==(k>1)
    return K
def polys(n):
    q=len(n);D=[[0]*q for _ in range(r+1)];D[0][0]=1
    for i,a in enumerate(n):
        for k in range(r,0,-1):
            for j in range(1,min(a,k)+1):
                b=C(a,j)
                for x in range(q):D[k][(x+i*j)%q]+=D[k-j][x]*b
            D[k]=[v%q for v in D[k]]
    return D
def q4_zero(ns,w):
    p=101
    powers=[sum(n*pow(w,j*i,p) for i,n in enumerate(ns))%p for j in range(1,r+1)]
    e=[1]
    for k in range(1,r+1):
        e.append(sum((-1)**(j-1)*powers[j-1]*e[k-j] for j in range(1,k+1))*pow(k,-1,p)%p)
    return e[r]==0
def q4_40():
    m=40;assert prime(101) and 10*10%101==100
    bs=list(roots(m));assert bs==list(range(1,20,2)) and vp(C(m,r),2)==2
    total=hits=0
    for b in bs:
        for a in range(m-b+1):
            for c in range(b+1):
                ns=(a,c,m-b-a,b-c);total+=1
                if q4_zero(ns,10) and q4_zero(ns,91):
                    hits+=1
                    # Nonuniform modulo 4 implies nonuniform over the integers.
                    assert len(set(polys(ns)[r]))>1
    assert (total,hits)==(3080,24)
def q5_sieve(ms):
    ans={m:0 for m in ms}
    for v in product(range(5),repeat=5):
        relevant=[m for m in ms if (m-sum(v))%5==0]
        if not relevant:continue
        D=polys(v)
        for m in relevant:
            B=(m-sum(v))//5
            if all(sum(C(B,j)*D[r-5*j][x] for j in range(r//5+1))%5==C(m,r)//5%5 for x in range(5)):
                ans[m]+=1
    return ans
def main():
    a=[1,U]
    for n in range(1,r):a.append((U+n)*a[-1]-2*U*n*a[-2])
    assert min(a)>0
    ms=[m for m in range(2*r,U*U+3) if passes(m,r-1)]
    assert (len(ms),max(ms))==(1028,1067)
    ms=[m for m in ms if rough(m)==1 or (m//rough(m)>r//2 and all(rough(m-i)==1 for i in range(1,r)))]
    assert len(ms)==309
    ms=[m for m in ms if C(m,r)%2 or list(roots(m))]
    assert len(ms)==71
    res=[resonance(m) for m in ms];res=[x for x in res if x]
    assert len(res)==36
    ms=[m for m in ms if m not in {x[0] for x in res}]
    assert len(ms)==35
    print("cutoff/rough/parity/resonance PASS: 1028 -> 309 -> 71 -> 35")
    q3=[m for m in ms if C(m,r)%3==0]
    assert prime(1009) and prime(1021)
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/"q3")
        subprocess.run(["g++","-O3","-std=c++17",str(Path(__file__).with_name("exact_twenty_agent84.cpp")),"-o",exe],check=True)
        s=subprocess.run([exe],input=" ".join(map(str,q3)),capture_output=True,text=True,check=True)
    hits=[tuple(map(int,l.split())) for l in s.stdout.splitlines()]
    assert len(hits)==29
    assert all(a==b and c-a in (0,1) and a+b+c==m for m,a,b,c in hits)
    assert len({m for m,a,b,c in hits})==29
    ms=[m for m in ms if m not in q3 or m in {x[0] for x in hits}]
    assert ms==[40,52,55,81,85,126,190,220,247,255,286,340,342,343,351,374,375,405,540,630,637,702,726,756,855,918,924,988,990,1045]
    q4_40();ms.remove(40)
    bal=[(81,37),(126,61),(351,337),(375,181),(405,197),(630,619),(726,719),(855,839),(924,919),(990,983)]
    one=[(247,233),(340,163)]
    for m,p in bal+one:
        extra=int((m,p) in one)
        assert (m,m//3,m//3,m//3+extra) in hits
        sparse(m,p,3,extra);ms.remove(m)
    print("C3/half-size/sparse PASS: 17 survivors")
    assert len(ms)==17
    ans=q5_sieve([m for m in ms if C(m,r)%5==0])
    assert ans=={52:25,55:0,85:0,190:0,255:625,286:0,342:0,343:0,540:0,637:625,702:25,756:625,918:0,988:0}
    ms=[m for m in ms if m not in ans or ans[m]]
    assert ms==[52,220,255,374,637,702,756,1045]
    print("C5 mod-five PASS: eight survivors",ms)
    rows=[(52,13,41),(220,11,101),(255,17,239),(374,17,181),(637,7,619),(702,13,683),(756,7,743),(1045,11,1039)]
    assert [m for m,q,p in rows]==ms
    for m,q,p in rows:
        assert m%q==0 and q>2 and r%q and C(m//q-1,r//q)%q
        K=sparse(m,p,q)
        print("balanced lifting/sparse",m,q,p,K)
    print("PASS: effective radius 20 excluded for every m>=40")
if __name__=="__main__":main()
