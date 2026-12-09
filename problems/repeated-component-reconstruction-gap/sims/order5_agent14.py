#!/usr/bin/env python3
"""Exact order-five certificate for repeated-component reconstruction.
All 2^10 labelled graphs and all 4!/5! relabellings; no external packages.
A graph is encoded by the mask of its unordered pairs in lexicographic order.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations


def pairs(n):
    return list(combinations(range(n), 2))


@lru_cache(None)
def maps(n):
    ps = pairs(n)
    ind = {e:i for i,e in enumerate(ps)}
    return tuple(tuple(ind[tuple(sorted((p[u],p[v])))] for u,v in ps)
                 for p in permutations(range(n)))


@lru_cache(None)
def canon(n, mask):
    on = [i for i in range(len(pairs(n))) if mask >> i & 1]
    return min(sum(1 << mp[i] for i in on) for mp in maps(n))


def deletion(n, mask, v):
    rem = [x for x in range(n) if x != v]
    idx = {e:i for i,e in enumerate(pairs(n))}
    return sum(((mask >> idx[(rem[u],rem[w])]) & 1) << j
               for j,(u,w) in enumerate(pairs(n-1)))


def conn(n, mask):
    adj = [set() for _ in range(n)]
    for i,(u,v) in enumerate(pairs(n)):
        if mask >> i & 1:
            adj[u].add(v)
            adj[v].add(u)
    seen={0}
    todo=[0]
    while todo:
        for v in adj[todo.pop()] - seen:
            seen.add(v)
            todo.append(v)
    return len(seen)==n


def twinmax(n, mask):
    es = {e for i,e in enumerate(pairs(n)) if mask >> i & 1}
    def adjacent(u,v):
        return tuple(sorted((u,v))) in es
    return max(1+sum(all(adjacent(u,w)==adjacent(v,w)
                         for w in range(n) if w not in (u,v))
                     for v in range(n) if v!=u)
               for u in range(n))


def main():
    n=5
    reps=sorted({canon(n,m) for m in range(1<<len(pairs(n)))})
    decks={m:tuple(sorted(canon(n-1,deletion(n,m,v)) for v in range(n)))
           for m in reps}
    triples={m:set(combinations(d,3)) for m,d in decks.items()}
    support=Counter(t for ts in triples.values() for t in ts)
    connected=[m for m in reps if conn(n,m)]
    assert len(reps)==34 and len(connected)==21
    witnesses=[]
    for m in connected:
        if m==(1<<len(pairs(n)))-1:
            continue # K5: repeated complete components have rn=7, not 4 or 5.
        t=len(set(decks[m]))
        if t==1:
            assert all(conn(n-1,card) for card in decks[m])
            assert twinmax(n,m)==1
            choices=[z for z in triples[m] if support[z]==1]
            assert choices
            kind='one-type twin bound'
        else:
            choices=[z for z in triples[m] if support[z]==1 and len(set(z))>1
                     and any(conn(n-1,card) for card in z)]
            assert choices, (m,decks[m])
            kind='mixed connected-card triple'
        witnesses.append((m,min(choices),kind))
    assert len(witnesses)==20
    for w in witnesses: print(*w)
    print('PASS: 1024 labelled graphs; 34 isomorphism classes; 21 connected; 20 noncomplete witnesses')


if __name__=='__main__':main()
