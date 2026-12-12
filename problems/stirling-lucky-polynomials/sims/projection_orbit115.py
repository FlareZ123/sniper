#!/usr/bin/env python3
"""Orbit-quotiented bipartite projection cut for common large words."""
from collections import Counter, defaultdict, deque
from math import factorial
from fractions import Fraction
from itertools import combinations
import random
from timing_classes115 import carries, large_layouts, random_history, count


def root_pairs(c):
    q=carries(c)
    return tuple((j,j+1) for j in range(len(c)-1) if c[j]==c[j+1]==2 and (j==0 or q[j-1]==0))


def key_and_free(labels,pairs):
    # Normalize each selected pair in order of its large occurrences first.
    mate={x:a for a,b in pairs for x in (a,b)}
    seen=Counter();key=[]
    for j in labels:
        if j in mate:
            a=mate[j];key.append(a+seen[a]);seen[a]+=1
        else:key.append(j)
    return tuple(key),len(pairs)-len(seen)


def network(c,large,layouts=None):
    P=root_pairs(c);t=sum(a==2 for a in c);r=len(P)
    if layouts is None:layouts=large_layouts(c,large)
    cap=[{},{}];edges=set();B=sum(d%2==0 for d in large);K=len(large)-B
    for H in layouts:
        keys=[]
        for pi in range(2):
            v=tuple(j for j,d in zip(H,large) if d%2==pi)
            if len(set(v))!=len(v):break
            key,free=key_and_free(v,P)
            s=factorial(t-(B,K)[pi]);assert s%2**free==0
            cap[pi][key]=s//2**free
            keys.append(key)
        if len(keys)==2:edges.add(tuple(keys))
    return cap,edges


def maxflow(cap,edges):
    """Integer augmenting paths, capacity compression (no permutation enumeration)."""
    s=(2,0);z=(2,1);a=defaultdict(dict)
    def add(u,v,n):a[u][v]=n;a[v].setdefault(u,0)
    total=sum(cap[0].values())+sum(cap[1].values())
    for k,v in cap[0].items():add(s,(0,k),v)
    for k,v in cap[1].items():add((1,k),z,v)
    for k,l in edges:add((0,k),(1,l),total)
    out=0
    while True:
        prev={s:None};Q=deque([s])
        while Q and z not in prev:
            u=Q.popleft()
            for v,w in a[u].items():
                if w and v not in prev:prev[v]=u;Q.append(v)
        if z not in prev:return out
        v=z;b=total
        while v!=s:u=prev[v];b=min(b,a[u][v]);v=u
        v=z
        while v!=s:u=prev[v];a[u][v]-=b;a[v][u]+=b;v=u
        out+=b


def bound(c,large,layouts=None):
    return maxflow(*network(c,large,layouts))


def brute_orbits(c,large,layouts):
    # Used only tiny sizes to check exact ambient orbit capacities.
    from itertools import permutations
    P=root_pairs(c);labs=[j for j,a in enumerate(c) if a==2];out=[]
    for pi in range(2):
        sigs={tuple(j for j,d in zip(H,large) if d%2==pi) for H in layouts}
        m=sum(d%2==pi for d in large);orbits=set()
        for p in permutations(labs):
            if p[:m] in sigs:orbits.add(key_and_free(p,P)[0])
        out.append(len(orbits))
    return out


def sample_pure(t,e,rng):
    # Uniform-ish Dyck prefixes, all explicit slots occupied. Rejection fine at small t.
    n=2*t-e
    while True:
        twos=set(rng.sample(range(n),t));c=tuple(2 if j in twos else 0 for j in range(n));q=carries(c)
        if q[n-1]==e:return c


def check():
    rng=random.Random(1154280);worst={};improve=0;tested=0;flow_strict=0
    for i in range(20000):
        e=rng.choice((4,6));t=rng.randrange(e,14);c=sample_pure(t,e,rng)
        w=random_history(c,rng);large=tuple(d for d in w if d>=2)
        B=sum(d%2==0 for d in large);K=len(large)-B
        if B!=3:continue
        H=large_layouts(c,large);cap,edges=network(c,large,H);v=maxflow(cap,edges)
        k=(e,K);ratio=Fraction(v,factorial(t-max(B,K)))
        if k not in worst or ratio>worst[k][0]:worst[k]=(ratio,t,c,large,len(H))
        old=len(H)*factorial(t-max(B,K))
        improve+=v<old;flow_strict+=v<min(map(lambda x:sum(x.values()),cap));tested+=1
        if tested<=200:
            assert count(c,w)<=v
            if t<=7:assert [sum(d.values()) for d in cap]==brute_orbits(c,large,H)
    print('tested',tested,'improve',improve,'flow strict',flow_strict)
    for k,z in sorted(worst.items()):print(k,z)

if __name__=='__main__':check()
