#!/usr/bin/env python3
"""Exact intermediate-field character table, following Agent62's verified 15-character method.
Output three CRT moduli, coordinates of -1, then coordinates of R(xi^t), t=0..2419.
Singular rows have marker -1. No probabilistic discrete logarithms are used.
"""
from math import isqrt,prod
import sys
P,N,B=41,110,20
MASK=(1<<B)-1;G=P**N-1
MODS=(38570071,4111,121,61,16,5914591,18701,2311,25,7,579281,132947,3631,23,3)
GROUPS=(MODS[:5],MODS[5:10],MODS[10:])
CM=tuple(prod(g) for g in GROUPS)
assert 110*40**2<1<<B and all(m<1<<63 for m in CM)
def pack(a):return sum(x<<(B*i) for i,x in enumerate(a))
def mul(x,y):
    z=x*y;a=[0]*121
    for i in range(219):a[i%121]+=(z&MASK);z>>=B
    assert z==0
    for j in range(11):
        t=a[110+j]
        for k in range(j,110,11):a[k]=(a[k]-t)%41
    return pack(a[:110])
def power(x,n):
    r=1
    while n:
        if n&1:r=mul(r,x)
        n>>=1
        if n:x=mul(x,x)
    return r
def rat(b,r):
    if r==0:
        if b in (1,40):return None
        return (1+b)*pow(1-b,-1,41)%41
    aa=[0]*121;aa[r]=b;aa[0]=1
    for j in range(11):
        t=aa[110+j]
        for k in range(j,110,11):aa[k]=(aa[k]-t)%41
    plus=pack(aa[:110]);aa=[0]*121;aa[r]=41-b;aa[0]=1
    for j in range(11):
        t=aa[110+j]
        for k in range(j,110,11):aa[k]=(aa[k]-t)%41
    minus=pack(aa[:110]);res=mul(plus,power(minus,G-1))
    assert mul(res,minus)==plus
    return res
def prime(p):return p>1 and all(p%d for d in range(2,isqrt(p)+1))
def primebase(m):
    p=next((x for x in range(2,isqrt(m)+1) if m%x==0),m);assert prime(p)
    x=m
    while x%p==0:x//=p
    assert x==1
    return p
def crt(rs,ms):
    c=prod(ms);return sum(r*(c//m)*pow(c//m,-1,m) for r,m in zip(rs,ms))%c
def main():
    assert pow(41,110,121)==1 and all(pow(41,n,121)!=1 for n in (55,22,10))
    assert pow(20,20,41)==1 and all(pow(20,n,41)!=1 for n in (10,4)) and pow(20,9,41)==2
    assert all(G%m==0 for m in MODS)
    rats={(a,r):rat(pow(20,a,41),r) for a in range(20) for r in (0,1,11)}
    rats={k:v for k,v in rats.items() if v is not None};rats['minus']=40
    all_logs={k:[] for k in rats}
    for m in MODS:
        p=primebase(m);e=G//m;gamma=None
        for a in range(41):
            v=power((1<<B)+a,e)
            if power(v,m//p)!=1:gamma=v;break
        assert gamma is not None and power(gamma,m)==1 and power(gamma,m//p)!=1
        step=isqrt(m)+1;tab={};v=1
        for j in range(step):tab[v]=j;v=mul(v,gamma)
        assert len(tab)==step
        back=power(gamma,(m-step%m)%m)
        for k in all_logs:
            h=power(rats[k],e);v=h
            for i in range(step+1):
                if v in tab:
                    j=(i*step+tab[v])%m
                    assert power(gamma,j)==h
                    all_logs[k].append(j);break
                v=mul(v,back)
            else:raise AssertionError((m,k))
        print('character',m,'completed',file=sys.stderr,flush=True)
    def combine(a):
        out=[];i=0
        for g in GROUPS:out.append(crt(a[i:i+len(g)],g));i+=len(g)
        return tuple(out)
    logs={}
    for r0 in (0,1,11):
        r=r0;length=1 if r0==0 else (110 if r0==1 else 10)
        for j in range(length):
            for a in range(20):
                if (a,r0) in all_logs:logs[a,r]=combine([v*pow(41,j,m)%m for v,m in zip(all_logs[a,r0],MODS)])
            r=r*41%121
        assert r==r0
    assert len(logs)==2418
    neg=combine(all_logs['minus']);assert all((2*x)%m==0 for x,m in zip(neg,CM)) and any(neg)
    for t in range(2420):
        if t in (0,1210):continue
        a=logs[t%20,t%121];b=logs[(t+1210)%20,(t+1210)%121]
        assert all((x+y)%m==0 for x,y,m in zip(a,b,CM))
        b=logs[-t%20,-t%121]
        assert all((x-y-z)%m==0 for x,y,z,m in zip(a,b,neg,CM))
    print(*CM);print(*neg)
    for t in range(2420): print(*(logs.get((t%20,t%121),(-1,-1,-1))))
if __name__=='__main__':main()
