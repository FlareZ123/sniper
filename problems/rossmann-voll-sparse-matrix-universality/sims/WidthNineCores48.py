"""Exhaustive enumeration of the nine-point linear cores of minimum degree 3.

No third-party packages. Triples-only search fixes a maximum-degree point 0;
the remaining rooted symmetries are pair permutations/flips and permutations
of unused points. The one-quadruple reduction is documented in the proof.
"""
from itertools import combinations, permutations, product
from collections import Counter

N = 9
pairidx = {p: i for i, p in enumerate(combinations(range(N), 2))}

def mask(T):
    return sum(1 << pairidx[p] for p in combinations(T, 2))

def enumerate_root(d):
    roots = [(0, 2*i+1, 2*i+2) for i in range(d)]
    pairs = sum(mask(T) for T in roots)
    candidates = [(T, mask(T)) for T in combinations(range(1,9),3)
                  if not pairs & mask(T)]
    deg = [d] + [1]*(2*d) + [0]*(8-2*d)
    out = []
    calls = 0

    def go(start, used, deg, ls):
        nonlocal calls
        calls += 1
        if min(deg) >= 3:
            out.append(tuple(sorted(roots+ls)))
            if d == 3:
                return
        if len(roots)+len(ls) == 12 or start >= len(candidates):
            return
        avail = [0]*N
        valid = []
        for i in range(start,len(candidates)):
            T,m = candidates[i]
            if m & used or any(deg[j] >= d for j in T):
                continue
            valid.append((i,T,m))
            for j in T:
                avail[j] += 1
        if any(deg[j]+avail[j] < 3 for j in range(N)):
            return
        for i,T,m in valid:
            dd = deg.copy()
            for j in T:
                dd[j] += 1
            go(i+1,used|m,dd,ls+[T])

    go(0,pairs,deg,[])
    return out, calls

def canon(H,d):
    D = Counter(x for T in H for x in T)
    ans = None
    for o in range(9):
        if D[o] != d:
            continue
        pair = [tuple(x for x in T if x != o) for T in H if o in T]
        rest = tuple(x for x in range(9)
                     if x != o and all(x not in p for p in pair))
        for P in permutations(pair):
            for bs in product((0,1),repeat=d):
                start = [o]+[x for p,b in zip(P,bs)
                             for x in (p if not b else p[::-1])]
                for R in permutations(rest):
                    mp = {x:i for i,x in enumerate(start+list(R))}
                    t = tuple(sorted(tuple(sorted(mp[x] for x in T))
                                     for T in H))
                    if ans is None or t < ans:
                        ans = t
    return ans

def parse(s):
    return tuple(tuple(map(int,t)) for t in s.split())

ABCs = [
    "012 034 056 135 147 238 267 468 578",
    "012 034 056 135 147 248 267 368 578",
    "012 034 056 137 158 248 267 368 457",
]
DEFs = [
    "012 034 056 078 135 146 237 248 368 457",
    "012 034 056 078 135 146 237 258 368 457",
    "012 034 056 078 135 147 168 238 246 257",
]
DEFs += [DEFs[2]+" 367", DEFs[2]+" 367 458"]

def one_quadruple():
    V = range(4,9)
    missing = {(4,5),(6,7)}
    E = set(combinations(V,2))-missing
    def partitions(E):
        if not E:
            yield ()
            return
        e = min(E)
        for f in sorted(E-{e}):
            if set(e)&set(f):
                continue
            for R in partitions(E-{e,f}):
                yield (tuple(sorted((e,f))),)+R
    S = list(partitions(E))
    G = [dict(zip(V,p)) for p in permutations(V)
         if {tuple(sorted((p[0],p[1]))),
             tuple(sorted((p[2],p[3])))} == missing]
    def can(s):
        return min(tuple(sorted(tuple(sorted(tuple(sorted(g[a] for a in e))
                                            for e in pair))
                                for pair in s)) for g in G)
    assert len(S)==2 and len(G)==8 and len(set(map(can,S)))==1
    # Identify the prior Falk--Sturmfels family with its unique orbit.
    HF = parse("048 056 147 158 257 268 346 378 0123")
    triples = [T for T in HF if len(T)==3]
    assert all(len(set(T)&set(range(4)))==1 for T in triples)
    outside = {tuple(x for x in T if x>=4) for T in triples}
    miss = set(combinations(V,2))-outside
    assert len(miss)==2 and not set.intersection(*map(set,miss))
    return len(S), len(set(map(can,S)))

if __name__ == "__main__":
    for d,expected,nraw,ncalls in [(3,ABCs,176,4199),(4,DEFs,392,3661)]:
        raw,calls = enumerate_root(d)
        cs = Counter(canon(H,d) for H in raw)
        assert len(raw)==nraw and calls==ncalls
        assert set(cs)==set(map(parse,expected))
        print("degree",d,"raw",len(raw),"nodes",calls,"classes",len(cs))
        for s in expected:
            print(s, "rooted labelled count",cs[parse(s)])
    print("one quadruple: partitions, classes =",one_quadruple())
