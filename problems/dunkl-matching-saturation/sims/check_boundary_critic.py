#!/usr/bin/env python3
"""Independent exact rank diagnostics over F_2 and F_3, not a proof premise.

All labeled complements of degree <=2 on the boundary (n=4,5,6),
plus deterministic seeded degree <=3 samples, including K_3,3 components,
and cubic samples on n=6,8,10.  Check actual polynomial coefficients.
"""
from itertools import combinations
from math import comb
from random import Random
from functools import lru_cache


@lru_cache(None)
def matchings(vertices, k):
    if k == 0:
        return ((),)
    if len(vertices) < 2 * k:
        return ()
    a, rest = vertices[0], vertices[1:]
    result = list(matchings(rest, k))
    for i, b in enumerate(rest):
        for m in matchings(rest[:i] + rest[i+1:], k-1):
            result.append(((a, b),) + m)
    return tuple(result)


@lru_cache(None)
def rows(n, k):
    out = []
    edges = list(combinations(range(n), 2))
    idx = {e:i for i,e in enumerate(edges)}
    for m in matchings(tuple(range(n)), k):
        e_mask = sum(1 << idx[e] for e in m)
        terms = [(0, 0)]
        for a,b in m:
            terms = [(s | 1 << v, sign ^ t) for s,sign in terms
                     for v,t in ((a,0),(b,1))]
        pos = sum(1 << s for s,sign in terms if sign == 0)
        neg = sum(1 << s for s,sign in terms if sign == 1)
        out.append((e_mask,pos,neg))
    return tuple(out)


def rank2(n, k, H):
    pivots = {}
    for e,pos,neg in rows(n,k):
        if e & H: continue
        x = pos | neg
        while x:
            i = x.bit_length()-1
            if i not in pivots:
                pivots[i] = x
                break
            x ^= pivots[i]
    return len(pivots)


def add3(x,y):
    a,b=x; c,d=y
    return ((a & ~(c|d)) | (c & ~(a|b)) | (b&d),
            (b & ~(c|d)) | (d & ~(a|b)) | (a&c))


def rank3(n,k,H):
    pivots = {}
    for e,a,b in rows(n,k):
        if e & H: continue
        while a or b:
            i = (a|b).bit_length()-1
            if (b>>i)&1:
                a,b=b,a
            if i not in pivots:
                pivots[i]=a,b
                break
            c,d=pivots[i]
            a,b=add3((a,b),(d,c))
    return len(pivots)


def graph(n, mask):
    adj = [set() for _ in range(n)]
    for i,(a,b) in enumerate(combinations(range(n),2)):
        if mask>>i&1:
            adj[a].add(b); adj[b].add(a)
    return adj


def obstruction(n,d,adj):
    if d == 2 and n == 6 and all(len(a)==2 for a in adj):
        # The two disjoint triangles are not a C6.
        seen={0}; stack=[0]
        while stack:
            v=stack.pop()
            for w in adj[v]-seen:
                seen.add(w); stack.append(w)
        if len(seen)==6: return True
    for a in range(n):
        V=adj[a]
        if len(V)!=d: continue
        U=adj[next(iter(V))]
        if len(U)==d and not U&V and all(adj[u]==V for u in U) and all(adj[v]==U for v in V):
            return True
    return False


def check(n,d,mask):
    k=n-2*d+1
    assert 1<=k<=n//2
    adj=graph(n,mask)
    assert max(map(len,adj))<=d
    bad=obstruction(n,d,adj)
    target=comb(n,k)-comb(n,k-1)
    r2=rank2(n,k,mask); r3=rank3(n,k,mask)
    assert (r2<target)==bad and (r3<target)==bad, (n,d,mask,r2,r3,target,bad)
    return int(bad)


def random_mask(n,d,rng,force_kdd=False):
    edges=list(combinations(range(n),2)); order=list(range(len(edges)))
    rng.shuffle(order)
    deg=[0]*n; mask=0
    if force_kdd:
        for i,(a,b) in enumerate(edges):
            if a<d<=b<2*d:
                mask|=1<<i; deg[a]+=1; deg[b]+=1
    threshold=rng.random()
    for i in order:
        a,b=edges[i]
        if not (mask>>i)&1 and deg[a]<d and deg[b]<d and rng.random()<threshold:
            mask|=1<<i; deg[a]+=1; deg[b]+=1
    return mask


def main():
    count=bad=0
    for n in range(4,7):
        here=fail=0
        for m in range(1<<comb(n,2)):
            if max(map(len,graph(n,m)))>2: continue
            fail+=check(n,2,m); here+=1
        count+=here; bad+=fail
        print(f'd=2,n={n}: {here} exhaustive labeled graphs; {fail} obstructions')
    rng=Random(20261208)
    for n in range(6,11):
        masks=set()
        for t in range(300):
            masks.add(random_mask(n,3,rng,force_kdd=(t%10==0)))
        # A separate uniform random cubic construction, by shuffling stubs.
        if n%2==0:
            edges={e:i for i,e in enumerate(combinations(range(n),2))}
            cubic=0
            while cubic<60:
                stubs=[v for v in range(n) for _ in range(3)]
                rng.shuffle(stubs)
                pairs=[tuple(sorted(stubs[i:i+2])) for i in range(0,len(stubs),2)]
                if any(a==b for a,b in pairs) or len(set(pairs))!=len(pairs): continue
                masks.add(sum(1<<edges[e] for e in pairs)); cubic+=1
        fail=sum(check(n,3,m) for m in masks)
        count+=len(masks); bad+=fail
        print(f'd=3,n={n}: {len(masks)} distinct seeded samples; {fail} obstructions')
    print(f'PASS: {count} graph instances, {2*count} exact prime-field ranks; {bad} obstructions')

if __name__=='__main__': main()
