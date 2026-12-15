#!/usr/bin/env python3
import sys, math
from functools import lru_cache
from collections import Counter

def prime_sieve(n):
    isprime=bytearray(b'\x01')*(n+1)
    isprime[:2]=b'\x00\x00'
    for i in range(2,math.isqrt(n)+1):
        if isprime[i]: isprime[i*i:n+1:i]=b'\x00'*((n-i*i)//i+1)
    return [i for i in range(2,n+1) if isprime[i]]

def check(rows):
    factors=[]
    for Q,K,eta,D,c,t,H,S in rows:
        assert S==D*Q+eta and H==D*D*t-c
        assert t*S*S-c*K*K==H*Q*Q
        assert math.gcd(c,t)==math.gcd(Q,K)==math.gcd(Q,eta)==1
        assert (D-1)*(D-2)%c==0 and H%Q==0
        A=abs(S+D*K);B=abs(S-D*K);C=S+Q*(2*D-1)
        assert A and B and C>0 and A*B%H==0
        factors.append((A,B,C,A*B//H))
    maxfactor=max((max(f) for f in factors),default=1)
    primes=prime_sieve(max(2,math.isqrt(maxfactor)))
    @lru_cache(maxsize=200000)
    def fact(n):
        assert n>0
        z=[]
        for p in primes:
            if p*p>n:break
            if n%p==0:
                h=0
                while n%p==0:n//=p;h+=1
                z.append((p,h))
        if n>1:z.append((n,1))
        return tuple(z)
    total=large=integer=norm=profile=roots=0
    for row,fs in zip(rows,factors):
        Q,K,eta,D,c,t,H,S=row
        exps=Counter()
        for f in fs[:3]:
            for p,e in fact(f):exps[p]+=e
        for p,e in fact(fs[3]):exps[p]-=e
        assert all(e>=0 for e in exps.values())
        ds=[1]
        for p,e in exps.items():
            if p==2:continue
            ds=[d*p**j for j in range(e+1) for d in ds]
        N=H*fs[2]
        # Every odd divisor of N (p-2 must be odd). Include all without primality assumptions.
        for u in ds:
            assert N%u==0
            total+=1
            p=u+2
            if p<=10**7 or p<D*D+200001:continue
            large+=1
            V=4-D*p*(p+2)
            den=2*c*D*K*u
            num=Q*H*V+S*((H+2*c)*u*u-4*H*(u+1))
            if num%den:continue
            z=num//den
            integer+=1
            if c*z*z!=c*u*u-4*H*(u+1):continue
            norm+=1
            if (p+z)%2:continue
            v=(p+z)//2
            if not (v>=D*D and v%D**2==0 and p-v>200000 and math.gcd(D,p)==1):continue
            profile+=1
            # Reconstruct U exactly from inverse constant coefficient.
            num_u=2*D*D*t*u*(2*v-p)*S-D*K*((H+2*c)*u*u-4*H*(u+1))
            den_u=Q*H
            if num_u%den_u:continue
            U=num_u//den_u
            m=D*p
            num_l=U+m*(p+2*v)-4*v
            if num_l%(4*p):continue
            l=num_l//(4*p)
            if not (1<=l<m-1 and l%D==0):continue
            if v*(v-1)*(m-1)*(m-2)!=(p-1)*l*((p+2*v)*m-4*v-2*p*l):continue
            roots+=1
            print('SCALAR ROOT (primality not assumed)',row,p,v,l,flush=True)
    print('FINAL terminal',len(rows),'divisors',total,'size gate',large,'integer z',integer,'digit norm',norm,'digit profile',profile,'scalar roots',roots,'maxfactor',maxfactor,flush=True)
    return roots

if __name__=='__main__':
    rows=[tuple(map(int,l.split())) for l in sys.stdin if l.strip()]
    sys.exit(1 if check(rows) else 0)
