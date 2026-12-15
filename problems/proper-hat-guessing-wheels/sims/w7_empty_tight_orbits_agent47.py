#!/usr/bin/env python3
"""Exact relaxation of the empty-plus-seven-adjacent-double W7 profile."""
from itertools import product
from functools import lru_cache

N = 7
ALL = (1 << N) - 1
BITS = [1 << x for x in range(N)]
TRIPLES = [[s for s in range(128) if s.bit_count() == 3 and not s & BITS[i]]
           for i in range(N)]
def comp(i, s): return ALL ^ BITS[i] ^ s
def rot(s, k): return ((s << k) | (s >> (N-k))) & ALL
def canon(seq):
    return min(",".join(str(rot(seq[(i-k)%N],k)) for i in range(N))
               for k in range(N))
def vals(mask): return [x for x in range(N) if mask & BITS[x]]

def allowed(i, s, t, u):
    """At site i+6, preservation of S_i,C_(i+1),S_(i+2);
       avoidance of label i+4; no loops."""
    d = (i+4)%N
    ts = (s, comp((i+1)%N,t), u)
    out = []
    for x in range(N):
        a = ALL ^ BITS[x]
        a &= ALL ^ BITS[d]
        for v in ts:
            if v & BITS[x]: a &= v
        if not a: return None
        out.append(a)
    return tuple(out)

@lru_cache(None)
def hall(i, a):
    """Capacity two for each target, excluding the source d."""
    src = ALL ^ BITS[(i+4)%N]
    t = src
    while t:
        union = 0
        for x in vals(t): union |= a[x]
        if 2*union.bit_count() < t.bit_count(): return False
        t = (t-1)&src
    return True

def graph(i):
    g = {}
    for s,t in product(TRIPLES[i],TRIPLES[(i+1)%N]):
        us = []
        for u in TRIPLES[(i+2)%N]:
            a = allowed(i,s,t,u)
            if a is not None and hall(i,a): us.append(u)
        if us: g[s,t] = tuple(us)
    return g

def first_return_possible(i, seq):
    a = allowed(i,seq[i],seq[(i+1)%N],seq[(i+2)%N])
    assert a
    c = comp((i+3)%N,seq[(i+3)%N])
    for x in vals(c):
        b = list(a); b[x] &= c
        if b[x] and hall(i,tuple(b)): return True
    return False

def catalogue():
    gs = [graph(i) for i in range(N)]
    assert all(len(g)==138 and sum(map(len,g.values()))==412 for g in gs)
    rows = []
    def visit(a):
        k = len(a)
        if k==N:
            if a[0] in gs[5].get((a[5],a[6]),()) and a[1] in gs[6].get((a[6],a[0]),()):
                rows.append(tuple(a))
            return
        for z in gs[k-2].get((a[-2],a[-1]),()):
            visit(a+[z])
    for x,y in product(TRIPLES[0],TRIPLES[1]): visit([x,y])
    assert len(rows)==len(set(rows))==36
    good = [s for s in rows if all(first_return_possible(i,s) for i in range(N))]
    assert len(good)==36
    reps = [tuple(map(int,x.split(","))) for x in sorted(set(map(canon,good)))]
    assert len(reps)==6
    sizes = [sum(canon(s)==",".join(map(str,r)) for s in good) for r in reps]
    assert sorted(sizes)==[1,7,7,7,7,7]
    return good,reps,sizes

def maps_at(seq,j):
    i=(j+1)%N; d=(i+4)%N
    a=allowed(i,seq[i],seq[(i+1)%N],seq[(i+2)%N])
    c=comp((i+3)%N,seq[(i+3)%N])
    for f in product(*(vals(x) for x in a)):
        counts=[sum(f[x]==y for x in range(N) if x!=d) for y in range(N)]
        if max(counts)>2: continue
        if not any(c & BITS[f[x]] for x in vals(c)): continue
        yield f


def exclusion(seq):
    """Two wasted guesses force all six rows tight. Find incompatible pair."""
    m=[list(maps_at(seq,j)) for j in range(N)]
    assert all(m)
    witnesses=[]
    for i in range(N):
        e=min(sum(f[x]==i for x in range(N) if x!=i) for f in m[(i+1)%N])
        c=comp(i,seq[i])
        k=max(sum(bool(c & BITS[f[x]]) for x in vals(c)) for f in m[(i+3)%N])
        if e>=2 and k<3: witnesses.append((i,e,k))
    assert witnesses, ("not excluded",seq)
    return witnesses

if __name__=="__main__":
    rows,reps,sizes=catalogue()
    print("local edges=138 local triples=412 each site; global rows",len(rows))
    for k,(s,n) in enumerate(zip(reps,sizes)):
        print(k,",".join(map(str,s)), "orbit",n,
              "maps",*[sum(1 for _ in maps_at(s,j)) for j in range(N)])
        print("  excluded pairs (hub,min_waste,max_preserved)",exclusion(s))
    print("PASS all six orbits excluded")
