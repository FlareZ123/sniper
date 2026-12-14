#!/usr/bin/env python3
"""Exact cover of the a=1,2 exceptional complementary profiles (A19)."""
from math import isqrt, gcd
from decimal import Decimal as D, getcontext
getcontext().prec=42
V=7000000000; VM=400000001; DM=500000; RC=203338
S=10**14; C0=88137358701954; C1=C0+1
# The correctly rounded Decimal operations are padded by adjacent representables.
l=(D(3)+D(8).sqrt().next_minus()).next_minus().ln().next_minus()/2
h=(D(3)+D(8).sqrt().next_plus()).next_plus().ln().next_plus()/2
assert D(C0)/S<l.next_minus() and h.next_plus()<D(C1)/S
assert 16000000**3>=72*V**2 and 16000000>3*isqrt(V)+3
assert 2*RC<21*isqrt(VM-1) # 2R tau < 21
assert DM**2//2>4+2*3**21
NMAX=V//(3*DM+2)
ZMAX=isqrt(1+8*V)
spf=list(range(ZMAX+2))
for j in range(2,isqrt(ZMAX+1)+1):
    if spf[j]!=j:continue
    for k in range(j*j,ZMAX+2,j):
        if spf[k]==k:spf[k]=j

def divisors_w(z):
    # z odd: w=(z-1)(z+1)/8. Factor the two small factors exactly.
    f={2:-3}
    for x in (z-1,z+1):
        while x>1:
            q=spf[x];f[q]=f.get(q,0)+1;x//=q
    assert f[2]>=0
    ds=[1]
    for q,e in f.items():
        old=ds[:];p=1
        for _ in range(e):
            p*=q
            if p>NMAX:break
            ds.extend(d*p for d in old if d*p<=NMAX)
    return ds

def rank_candidates(v):
    s=isqrt(v*S*S)
    lo=C0*s-S*S; hi=C1*(s+1)+S*S
    # strict interval (lo/S^2, hi/S^2), even positive ranks only
    low=lo//(2*S*S)+1; high=(hi-1)//(2*S*S)
    for r in range(max(5000,low),min(RC//2,high)+1):yield 2*r

count=[0]*5
survivors=[]
for z in range(3,ZMAX+1,2):
    w=(z*z-1)//8
    if w+9*NMAX<VM:continue
    for n in divisors_w(z):
        v=w+9*n
        if not VM<=v<=V:continue
        assert w%n==0
        d3=w//n+7
        if d3%3:continue
        d=d3//3
        if d<DM or d%2==0:continue
        t=3*d+2
        assert v==n*t and z*z==1+8*n*(3*d-7)
        count[0]+=1
        f=(d-1)*(d-2)
        if f*t*(v-1)%4:continue
        p=1+f*t*(v-1)//4
        if p%2==0 or gcd(p,d)>1 or p<=v+1:continue
        count[1]+=1
        # a=1 if d=1 mod 4, a=2 if d=3 mod 4.
        a=1 if d%4==1 else 2
        M=a*f*t//4
        if gcd(M,a)>1 or a*(p-1)!=M*(v-1):continue
        count[2]+=1
        for R in rank_candidates(v):
            count[3]+=1
            if (R*(z-3)-1)%t:continue
            count[4]+=1
            survivors.append((n,d,v,p,R,z))
print('counts: profiles, p parity/unit, numerator, rank, T congruence survivors')
print(count)
print('survivors',survivors)
assert not survivors
