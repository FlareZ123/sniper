#!/usr/bin/env python3
"""Exact replay of scalar carry formula and the two-extra switch bounds."""
from itertools import combinations
from math import factorial, isqrt, prod
from random import Random

def primes(N):
    return [p for p in range(2,N+1)
            if all(p%d for d in range(2,isqrt(p)+1))]

def H(x,p):
    return (x+p//2)%p-p//2

def vector(p,s,E,a,z):
    terms=[(s-k,sum(T),(-1)**k)
           for k in range(len(E)+1) for T in combinations(E,k)]
    raw=[sum(sign*H(a*(q*x+t)+z,p) for q,t,sign in terms) for x in range(p)]
    assert all(v%p==0 for v in raw)
    return [v//p for v in raw]

def moment_formula(p,s,E,a,z):
    j=len(E); t=sum(E); D=j*sum(e*e for e in E)-t*t
    A=(-1)**j*factorial(j)*pow(prod(s-k for k in range(j+1))%p,-1,p)
    Q=s*(j-s)*D*pow(j*j*(j-1),-1,p)
    return A*pow(2*a,-1,p)*((z+a*s*t*pow(j,-1,p))**2+a*a*Q-pow(12,-1,p))%p

def check(p,s,E,a,z):
    v=vector(p,s,E,a,z)
    assert sum(v)==0 and all(v[e%p]==0 for e in E)
    assert max(map(abs,v))<=2**(len(E)-2)
    assert sum(x*t for x,t in enumerate(v))%p==moment_formula(p,s,E,a,z)
    return v

def main():
    rng=Random(3535)
    gen=0
    for p in primes(103):
        if p<5: continue
        for _ in range(120):
            j=rng.randint(2,min(7,p-2)); s=rng.randrange(j+1,p)
            E=[rng.randrange(p) for _ in range(j)]
            a=rng.randrange(1,p); z=rng.randrange(p)
            check(p,s,E,a,z); gen+=1
    profiles=pairs=zeros=nonempty=0
    for p in primes(103):
        if p<11: continue
        sq={}
        for z in range(p): sq.setdefault(z*z%p,[]).append(z)
        inv2=pow(2,-1,p); inv4=pow(4,-1,p); inv12=pow(12,-1,p)
        for s in range(3,p):
            T=s-1
            for coincident in (False,True):
                profiles+=1
                E=[0,0] if coincident else [-inv2%p,inv2]
                Q=0 if coincident else s*(2-s)*inv4%p
                zcount=ncount=0
                for a in range(1,p):
                    for z in sq.get((inv12-Q*a*a)%p,[]):
                        pairs+=1
                        v=check(p,s,E,a,z)
                        assert sum(x*w for x,w in enumerate(v))%p==0
                        if not any(v):
                            zeros+=1; zcount+=1
                            assert not coincident
                            assert z==0 or (
                                (4*z*z-T*T)%p==0 and
                                (3*(T*T-1)*a*a-(3*T*T-1))%p==0)
                        else:
                            ncount+=1
                            w=v.count(1)
                            assert w==v.count(-1)
                            assert w<=((p+3)//3 if coincident else (p-2)//2)
                if coincident:
                    assert zcount==0
                    assert ncount==2*(p-1) if inv12 in sq else ncount==0
                else:
                    assert zcount<=6 and ncount>=p-9
                nonempty+=ncount>0
    p=47;s=22
    v=check(p,s,[0,0],1,2)
    P=[8,10,15,17,19,22,24,26,28,33,35,37]
    N=[1,12,14,16,21,23,25,27,30,32,34,39]
    assert [x for x,w in enumerate(v) if w==1]==P
    assert [x for x,w in enumerate(v) if w==-1]==N
    assert sum(P)%p==sum(N)%p and len(P)==len(N)<=min(s,p+2-s)
    for k in (s,s-2):
        a=(s-1)*pow(k,-1,p)%p
        assert pow(a,46,p)==1 and pow(a,23,p)!=1 and pow(a,2,p)!=1
    assert (gen,profiles,pairs,zeros,nonempty)==(3000,2356,153716,464,1720)
    print("PASS",gen,"general profiles,",profiles,"two-extra profiles,",pairs,
          "conic pairs,",zeros,"zero vectors,",nonempty,"nonempty profiles; C47 witness")
if __name__=="__main__":
    main()
