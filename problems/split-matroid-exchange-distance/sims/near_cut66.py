#!/usr/bin/env python3
"""Independent exact replay for the five-slot singleton residual.
No sampling, and no search over speculative actual matroids. Every returned
path uses only known bases or triples forced good by a pair intersection.
"""
from collections import Counter, deque
from itertools import combinations, product


def mask(xs):
    return sum(1 << x for x in xs)


def bits(x):
    while x:
        y = x & -x
        yield y
        x -= y


def profiles5():
    n = 5
    for b in product((False, True), repeat=n):
        reject = [{(p+1)%n} | ({(p+2)%n} if b[p] else set()) |
                  ({(p-2)%n} if not b[(p-2)%n] else set()) for p in range(n)]
        for bad in product(*(sorted(f) for f in reject)):
            fixed = [f-{z} for f,z in zip(reject,bad)]
            if Counter(z for f in fixed for z in f) != Counter(range(n)):
                continue

            def rec(p, nn, rows, ends, K, F):
                if p == n:
                    yield tuple(rows), tuple(ends), frozenset(K), frozenset(F)
                    return
                need = 2-len(fixed[p])
                for i in range(need+1):
                    for old in combinations(range(n,nn),i):
                        P = fixed[p] | set(old) | set(range(nn,nn+need-i))
                        f = mask(P|{bad[p]})
                        S, T = mask(P|{p}), mask(P|{(p-1)%n})
                        K0 = {mask(P|{z}) for z in range(n) if z not in reject[p]}
                        if f in K|K0 or F&K0 or any((f&g).bit_count()>1 and f!=g for g in F):
                            continue
                        yield from rec(p+1,nn+need-i,rows+[S],ends+[T],K|K0,F|{f})

            yield from rec(0,n,[],[],set(),set())


def witness(S,T,K,F,budget=5):
    # Keep outside labels fixed, search only on the five moving label bits.
    O = tuple(r & ~31 for r in S)
    start, target = tuple(r&31 for r in S), tuple(r&31 for r in T)
    seen, Q = {start:None}, deque([(start,0)])
    good = lambda r: r in K or any((r&f).bit_count()>=2 and r!=f for f in F)
    assert all(r.bit_count()==3 and good(r) for r in S+T)
    while Q:
        s,d = Q.popleft()
        if s == target:
            path = []
            while seen[s] is not None:
                prev, move = seen[s]
                path.append(move)
                s = prev
            return path[::-1]
        if d == budget:
            continue
        for i,j in combinations(range(5),2):
            for a in bits(s[i]&~s[j]):
                for b in bits(s[j]&~s[i]):
                    u,v = s[i]^a^b,s[j]^a^b
                    if not good(u|O[i]) or not good(v|O[j]):
                        continue
                    t = list(s); t[i]=u; t[j]=v; t=tuple(t)
                    if t not in seen:
                        seen[t]=(s,(i,j,a,b)); Q.append((t,d+1))
    return None


def replay(S,T,K,F,moves):
    # Independent literal-set check of the found path.
    rows = [set(bits(r)) for r in S]
    for i,j,a,b in moves:
        assert i!=j and a in rows[i]-rows[j] and b in rows[j]-rows[i]
        rows[i].remove(a); rows[i].add(b)
        rows[j].remove(b); rows[j].add(a)
        for z in (i,j):
            rr = sum(rows[z])
            assert len(rows[z])==3 and rr not in F
            assert rr in K or any((rr&f).bit_count()>=2 and rr!=f for f in F)
    assert tuple(sum(r) for r in rows)==T


if __name__ == '__main__':
    C = Counter()
    for S,T,K,F in profiles5():
        path = witness(S,T,K,F)
        assert path is not None and len(path)<=5, (S,T,K,F)
        replay(S,T,K,F,path)
        C[len(path)] += 1
    assert C=={4:344,5:2}, C
    print('PASS 346 profiles, guaranteed witness lengths',dict(sorted(C.items())))
