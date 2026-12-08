#!/usr/bin/env python3
from math import gcd, comb
from itertools import product

def prime(p):
    return p>=2 and all(p%d for d in range(2,int(p**0.5)+1))
def primitive_root(p):
    for g in range(2,p):
        x=1; xs=[]
        for i in range(p-1):
            xs.append(x);x=x*g%p
        if len(set(xs))==p-1:return g
    raise AssertionError(p)
def lap(w,a,b):
    d=len(w)
    return [2*w[i]-w[(i+a)%d]-w[(i+b)%d] for i in range(d)]
def construct(d,a,b):
    assert 0<=a<d and 0<=b<d and a!=b and gcd(gcd(a,b),d)==1
    for u,v in [(a,b),(b,a)]:
        h=gcd(u,d)
        if h>1:
            w=[int(i%h==0) for i in range(d)]
            return w, d//h
    k=b*pow(a,-1,d)%d
    if k==2 or 2*k%d==1:
        assert d%2==1
        return None
    t,r=divmod(d,k)
    assert k>=3 and t>=1 and r<=t*(k-2)
    z=[1]*t
    for i in range(t):
        add=min(r,k-2); z[i]+=add;r-=add
    assert r==0
    W=[]
    for l in z: W += [1]*(k-1)+[0]*l
    w=[W[i*pow(a,-1,d)%d] for i in range(d)]
    return w,sum(z)

def check(d,a,b):
    out=construct(d,a,b)
    if out is None:return False
    w,weight=out;v=lap(w,a,b)
    assert set(v)<=set((-1,0,1)) and sum(v)==0 and any(v)
    assert v.count(1)==v.count(-1)==weight
    assert weight<=d//2
    return True

def check_graphs():
    normal=exception=0
    for d in range(2,81):
        for a in range(d):
            for b in range(a+1,d):
                if gcd(gcd(a,b),d)>1:continue
                if check(d,a,b):normal+=1
                else:exception+=1
    small=0
    for d in (3,5,7,9):
        for u in product((-1,0,1), repeat=d):
            v=[2*u[i]+u[(i+1)%d] for i in range(d)]
            if max(map(abs,v))<=1:assert not any(u)
            small+=1
    return normal,exception,small

def check_primes():
    generic=exception=0; excluded=0; full=[]
    for p in range(11,1000):
        if not prime(p):continue
        n=(p-1)//2;g=primitive_root(p)
        log={pow(g,i,p):i%n for i in range(p-1)}
        for s in range(3,p):
            u=s*pow(s-1,-1,p)%p;v=(s-2)*pow(s-1,-1,p)%p
            a,b=log[u],log[v]
            t=gcd(gcd(a,b),n);d=n//t;a//=t;b//=t
            assert a!=b
            out=construct(d,a,b)
            if out is not None:
                assert check(d,a,b);generic+=1
                w,_=out
                W={x:(w[log[x]//t] if x and log[x]%t==0 else 0) for x in range(p)}
                V=[2*W[(s-1)*x%p]-W[s*x%p]-W[(s-2)*x%p] for x in range(p)]
                assert V[0]==0 and max(map(abs,V))<=1 and any(V)
                assert sum(V)==0 and sum(x*V[x] for x in range(p))%p==0
                assert V.count(1)==2*out[1]
                if min(s,p+2-s)>=V.count(1):excluded+=1
            else:
                exception+=1
                assert d%2 and d>=5
                tau=(2**d+1)//3
                N=comb(p+2,s)//p
                assert comb(p+2,s)%p==0 and N%p!=0
                assert N%(tau**t)!=0
                if min(s,p+2-s)>=t*(d-1):excluded+=1
                if t==1:full.append((p,s,d))
    return generic,exception,excluded,len(full)

if __name__=='__main__':
    print('graph census',check_graphs())
    print('literal p,s census',check_primes())
