#!/usr/bin/env python3
"""Exact direct fort / transversal replay for C4-free complements."""
from itertools import combinations
from random import Random
from dense_forts_agent26 import from_edges, complement, minimal_forts


def c4free(h):
    return all((h[u] & h[v]).bit_count() <= 1 for u,v in combinations(range(len(h)),2))


def direct_z(fs,n):
    for k in range(n+1):
        for s in combinations(range(n),k):
            mask=sum(1<<i for i in s)
            if all(mask&f for f in fs):
                return k
    raise AssertionError('no transversal')


def check(h,counts):
    if not c4free(h):
        return
    g=complement(h); n=len(h); fs=minimal_forts(g); f=len(fs); z=direct_z(fs,n)
    deg=sorted(x.bit_count() for x in g)
    exceptional=deg in ([1,1,2],[1,1,1,3],[0,1,1,2])
    bad=[]
    counts['graphs']+=1; counts['forts']+=f
    counts['four_forts']+=sum(s.bit_count()==4 for s in fs)
    for v in range(n):
        inc=sum(s>>v&1 for s in fs)
        small=any(s>>v&1 and s.bit_count()<=3 for s in fs)
        assert bool(inc)==(not exceptional or g[v].bit_count()!=max(deg)),(h,v,fs)
        assert 3*f-inc>=n-1
        if not exceptional and not small:
            bad.append(v)
            assert inc and any(s>>v&1 and s.bit_count()==4 for s in fs)
    # Distinct pendant-triangle pairs for every bad nonuniversal vertex.
    pairs=[]
    for v in bad:
        if not h[v]:
            continue
        pp=[(a,b) for a,b in combinations(range(n),2) if h[a]==(1<<v)|(1<<b) and h[b]==(1<<v)|(1<<a)]
        assert pp,(h,v,fs)
        a,b=pp[0]; assert (1<<a)|(1<<b) in fs
        assert a not in bad and b not in bad
        pairs.extend((a,b))
    assert len(set(pairs))==len(pairs)
    counts['bad_nonuniversal']+=len(pairs)//2
    counts['bad_universal']+=sum(not h[v] for v in bad)
    assert 2*f+z>=n and 3*f>=n
    equality=(n==0 or deg==[1,1,2])
    assert (2*f+z==n)==equality and (3*f==n)==equality,(h,f,z)
    counts['exceptions']+=exceptional


def main():
    counts=dict.fromkeys(('graphs','forts','four_forts','bad_nonuniversal','bad_universal','exceptions'),0)
    for n in range(7):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            check(from_edges(n,(e for j,e in enumerate(es) if mask>>j&1)),counts)
    rng=Random(138726)
    # Construct C4-free graphs directly, including triangles.
    for n in range(7,13):
        for trial in range(200):
            es=list(combinations(range(n),2)); rng.shuffle(es); h=[0]*n
            for u,v in es:
                if rng.randrange(100)<40:
                    h[u]|=1<<v;h[v]|=1<<u
                    if not c4free(h): h[u]^=1<<v;h[v]^=1<<u
            check(h,counts)
    # Windmills, pendant triangles and two hubs connected by one bridge.
    for t in range(1,6):
        edges=[e for i in range(t) for e in [(0,2*i+1),(0,2*i+2),(2*i+1,2*i+2)]]
        for extra in range(3):check(from_edges(2*t+1+extra,edges),counts)
    for a in range(1,3):
        for b in range(1,3):
            e=[(0,1)];n=2
            for root,t in [(0,a),(1,b)]:
                for j in range(t):e.extend([(root,n),(root,n+1),(n,n+1)]);n+=2
            check(from_edges(n,e),counts)
    print(counts,'PASS')

if __name__=='__main__':main()
