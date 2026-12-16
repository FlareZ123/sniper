#!/usr/bin/env python3
"""Exact scalar bounds for inactive least-prime zero-residue targets.
See inactive-least-zero-agent83.md for the analytic cutoff arguments.
"""
from math import comb
from collections import Counter

PRIMES = (3,5,7,11,13,17,19,23,29,31,37,41,43,47)

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def H(p,s):
    c=s//p
    return p*p*((s+1)*(s+3)+(s+1)**2*(1+s*s*c))

def cutoff_ratio(p,s,G):
    """True certifies every g>=G by fixed-index monotonicity."""
    c=s//p; t=s//2; u=s-1-t
    if C(G-1,u) <= 4*p*G*s: return False
    if c==0:
        return (C(G,s-1)>8*p*G*G*s*(s+1)*(s+3)
                and C(G-2,t)>4*G*p*(s+1)*(s+3))
    v=min(s-1-c, (p-2)*G//p-2)
    w=min(t-c, (G+1)*(p-2)//(2*p)-3)
    n=G-2-(2*G)//p
    h=H(p,s)
    return (v>=1 and w>=1 and C(G,v)>4*G*s*h
            and (p-2)*C(n,w)>2*p*n*h)

def cutoff_top(p,s,G):
    """True certifies g>=G, via the dominating last numerator term."""
    if G<16*p*p*s: return False
    c=s//p
    if c==0:
        return C(2*G,s)>8*G*p*(s+1)*(s+3)
    return C(G,s-c)>4*H(p,s)

def cutoff(p,s,G):
    return cutoff_ratio(p,s,G) or cutoff_top(p,s,G)

def bounds():
    jobs=[]
    for p in PRIMES:
        for s in range(4,300):
            if s==4 and p>=5: continue
            lo=max(81,p*p,s+1)
            if cutoff(p,s,lo): continue
            hi=lo*2
            while not cutoff(p,s,hi): hi*=2
            L=lo
            while hi-L>1:
                mid=(L+hi)//2
                if cutoff(p,s,mid): hi=mid
                else: L=mid
            jobs.append((p,s,lo,hi))
    return jobs

def values(p,g,s,b):
    a=b*(b+1)//2-(b==p)
    d=(p-b-1)*(p-b-2)//2 if b<=p-2 else 0
    c=p*(p-1)-a-d
    O=(-1)**s*(a*C(2*g-3,s)-c*C(2*g-3,s-1)+d*C(2*g-3,s-2))
    t=s//2; w=(s*p+b)//2-t*p
    A=min(w,p-1)
    E=(-1)**t*(A*C(g-2,t)-(p-1-A)*C(g-2,t-1))
    return O,E

def W(p,k):
    q=k//p
    return k*(k+1)//2-q*(k+1)+p*q*(q+1)//2

def U(p,j): return j-j//p

def factor(n):
    ds=[]; d=2
    while d*d<=n:
        while n%d==0: ds.append(d); n//=d
        d+=1
    if n>1: ds.append(n)
    return ds

def scalar_sieve(jobs):
    maxg=max(x[3] for x in jobs)
    fs={g:factor(g) for g in range(81,maxg,2)}
    tests=0; survivors=[]
    for p,s,L,R in jobs:
        for g in range(L+(L%2==0),R,2):
            F=fs[g]
            if len(F)<2 or F[0]<p or all(q==p for q in F):continue
            for b in range(1+(s%2==0),p+1,2):
                k=s*p+b
                if k>=p*g-1: continue
                tests+=2
                O,E=values(p,g,s,b)
                rbound=2*g*k*(1+(k-1)//(2*p))
                o0=W(p,k);e0=U(p,k//2)
                for e in (-1,1):
                    # exact contrast required after dividing by p
                    A=O+e*E-o0-e*e0
                    # fast aggregate screen
                    c=s//p
                    B=C((2*g)//p,c)
                    if abs(A)>rbound+k*k*s*s*c*B:continue
                    survivors.append((p,g,s,b,e,A))
    print('scalar tested',tests,'aggregate survivors',len(survivors),flush=True)
    print('survivors',survivors[:100],flush=True)
    return survivors

def direct_checks():
    count=0
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47,53):
        for g in (81,83,p*p,max(81,p*p+2)):
            for k in range(4,min(p*g-2,24*p)+1,2):
                s=(k-1)//p; b=k-s*p; t=s//2
                O,E=values(p,g,s,b)
                Oo=sum((-1)**h*C(2*g,h)*W(p,k-p*h) for h in range(s+1))
                Ee=sum((-1)**h*C(g,h)*U(p,k//2-p*h) for h in range(t+1))
                assert (O,E)==(Oo,Ee),(p,g,k,O,E,Oo,Ee)
                if k<p*g-1 and s>=1: assert O or E
                count+=1
    print('direct alternating-sum identities',count,'PASS')

if __name__=='__main__':
    jobs=bounds()
    print('cutoff jobs',len(jobs),'max cutoff',max(x[3] for x in jobs))
    print('by least prime',sorted(Counter(x[0] for x in jobs).items()))
    ss=scalar_sieve(jobs)
    assert not ss
    direct_checks()
