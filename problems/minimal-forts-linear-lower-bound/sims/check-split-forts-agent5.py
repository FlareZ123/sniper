#!/usr/bin/env python3
"""Exhaustive split graph tests, including nonmaximal clique partitions."""
import random

def neighbors(c,i,mat):
    adj=[((1<<c)-1)^(1<<j) for j in range(c)]+[0]*i
    for a in range(c):
        for b in range(i):
            if mat>>(a*i+b)&1:
                adj[a]|=1<<(c+b); adj[c+b]|=1<<a
    return adj

def minimal_forts(adj):
    n=len(adj); forts=[]
    for mask in sorted(range(1,1<<n),key=int.bit_count):
        if any(f&mask==f for f in forts): continue
        if all(mask>>v&1 or (adj[v]&mask).bit_count()!=1 for v in range(n)):
            forts.append(mask)
    return forts

def forces(adj,mask):
    allbits=(1<<len(adj))-1
    while True:
        extra=0
        for v in range(len(adj)):
            if mask>>v&1:
                w=adj[v]&~mask
                if w and not w&(w-1): extra|=w
        if not extra: return mask==allbits
        mask|=extra

def is_unique_matching(adj,C,pairs):
    idx={v:j for j,v in enumerate(C)}
    table={0:1}
    for u,v in pairs:
        assert (adj[u]&sum(1<<x for x in C))==(adj[v]&sum(1<<x for x in C))
        nt={}
        for mask,count in table.items():
            for x in C:
                bit=1<<idx[x]
                if adj[u]>>x&1 and not mask&bit:
                    nt[mask|bit]=min(2,nt.get(mask|bit,0)+count)
        table=nt
    return table.get((1<<len(C))-1,0)==1

def equality_template(adj,forts):
    n=len(adj); m=len(forts)
    if n!=3*m or any(f.bit_count()!=2 for f in forts): return False
    covered=0; pairs=[]
    for f in forts:
        if covered&f: return False
        covered|=f
        pairs.append(tuple(v for v in range(n) if f>>v&1))
    C=[v for v in range(n) if not covered>>v&1]
    if len(C)!=m: return False
    for a in C:
        for b in C:
            if a!=b and not adj[a]>>b&1: return False
    for a in range(n):
        if covered>>a&1 and adj[a]&covered: return False
    return is_unique_matching(adj,C,pairs)

def check(c,i,mat,check_forcing=True):
    adj=neighbors(c,i,mat); forts=minimal_forts(adj)
    m=len(forts); n=c+i
    assert 3*m>=n,(c,i,mat,forts)
    assert m>=max(c-1,i-c)
    if c>=1 and i in (2*c-2,2*c-1) and n>=2: assert m>=c
    if n==3*m and n: assert equality_template(adj,forts)
    if check_forcing:
        z=min(x.bit_count() for x in range(1<<n) if forces(adj,x))
        assert z>=max(c-1,i-c)
        if c>=1 and i==2*c-1: assert z>=c
        assert (z==m)==all(not(a&b) for j,a in enumerate(forts) for b in forts[:j])
    return n==3*m and n>0

def main():
    count=eq=0
    for n in range(1,8):
        for c in range(n+1):
            i=n-c
            for mat in range(1<<(c*i)):
                eq+=check(c,i,mat); count+=1
    rng=random.Random(520261202)
    random_count=0
    for _ in range(500):
        n=rng.randrange(8,12); c=rng.randrange(n+1); i=n-c
        p=rng.random(); mat=sum((rng.random()<p)<<j for j in range(c*i))
        check(c,i,mat,False); random_count+=1
    constructions=0
    for k in range(1,7):
        for _ in range(40):
            mat=0
            for a in range(k):
                for b in range(k):
                    if a==b or (a<b and rng.randrange(2)):
                        mat|=3<<(a*2*k+2*b)
            adj=neighbors(k,2*k,mat)
            for select in range(1<<k):
                s=sum(1<<(k+2*j+((select>>j)&1)) for j in range(k))
                assert forces(adj,s)
            if k<=4:
                forts=minimal_forts(adj)
                assert len(forts)==k and equality_template(adj,forts)
            constructions+=1
    print(f'PASS split matrices={count}, equality matrices={eq}, random={random_count}, sharp constructions={constructions}')

if __name__=='__main__':main()
