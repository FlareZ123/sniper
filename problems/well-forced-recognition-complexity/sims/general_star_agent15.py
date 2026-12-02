#!/usr/bin/env python3
"""Independent exact spectrum/family check for marked private-row stars.
Standard library; all small binary row systems, including repeated rows.
"""
from itertools import combinations_with_replacement
import random


def peelable_table(n, rows):
    good = bytearray(1 << n)
    good[0] = 1
    for w in range(1, 1 << n):
        for r in rows:
            y = r & w
            if y and not y & (y - 1) and good[w ^ y]:
                good[w] = 1
                break
    return good


def min_seeds(n, rows):
    good = peelable_table(n, rows)
    universe = (1 << n) - 1
    result = set()
    for w in range(1 << n):
        if not good[w]:
            continue
        s = universe ^ w
        q = s
        while q:
            b = q & -q
            if good[w | b]:
                break
            q ^= b
        else:
            result.add(s)
    return result


def closure(w, rows):
    while True:
        q = 0
        for r in rows:
            y = w & r
            if y and not y & (y-1):
                q |= y
        if not q:
            return w
        w ^= q


def stopping(w, rows):
    return bool(w) and all((z := w & r) == 0 or z & (z-1) for r in rows)


def encode(n, rows, x, t):
    logical = [r for r in rows for _ in range(t)] + [1 << x]
    base = [r | (1 << (n+i)) for i,r in enumerate(logical)]
    N = n+len(logical)
    center = ((1 << N)-1) ^ ((1<<n)-1)
    return N, logical, base, center


def local_family(C0, indices, logical, n):
    # Compress only the original columns outside Y and disjoint private copies.
    positions = [i for i in range(n) if C0 >> i & 1] + [n+i for i in indices]
    compressed = []
    for i in indices:
        row = logical[i] | (1 << (n+i))
        compressed.append(sum(1 << j for j,p in enumerate(positions) if row >> p & 1))
    return {sum(1<<p for j,p in enumerate(positions) if mask>>j&1)
            for mask in min_seeds(len(positions), compressed)}


def check(n, rows, x, t):
    N, logical, base, center = encode(n, rows, x, t)
    universe = (1 << N)-1
    C = (1 << n)-1
    actual = min_seeds(N, base+[center])
    centerfree = min_seeds(N, base)
    assert all(s.bit_count()==n for s in centerfree)
    predicted = set(centerfree)
    closed_residuals = 0
    for y in range(1,1<<n):
        if not (y >> x & 1) or not stopping(y,rows) or closure(y^(1<<x),rows):
            continue
        disjoint = [i for i,r in enumerate(rows) if not r&y]
        union_disjoint = 0
        for i in disjoint:
            union_disjoint |= rows[i]
        C0 = C ^ y
        isolates = C0 & ~union_disjoint
        if any(not closure((y^(1<<x)) | (1<<c), rows)
               for c in range(n) if isolates>>c&1):
            continue
        closed_residuals += 1
        indices = [i*t+j for i in disjoint for j in range(t)]
        mandatory = sum(1<<(n+i) for i in range(t*len(rows)) if logical[i]&y)
        for local in local_family(C0,indices,logical,n):
            S = mandatory | local
            assert S.bit_count()==n-y.bit_count()+t*(len(rows)-len(disjoint))
            assert closure(universe^S,base)==(y|(1<<(N-1)))
            predicted.add(S)
    assert predicted == actual, (n,rows,x,t,predicted-actual,actual-predicted)
    assert min(s.bit_count() for s in actual)==n
    marked = []
    for y in range(1,1<<n):
        if not (y>>x&1) or not stopping(y,rows):
            continue
        if any(stopping(z,rows) and z&y==z for z in range(1,y)):
            continue
        marked.append(y)
    expected_bad = any(t*sum(bool(r&y) for r in rows)>y.bit_count() for y in marked)
    assert (len({s.bit_count() for s in actual})>1)==expected_bad
    return len(actual),closed_residuals,1<<N


def main():
    count=seeds=residuals=masks=0
    for n in range(1,4):
        for m in range(1,4):
            for rows in combinations_with_replacement(range(1,1<<n),m):
                union = 0
                for r in rows: union |= r
                if union != (1<<n)-1: continue
                for x in range(n):
                    for t in (2,3):
                        s,y,k=check(n,rows,x,t)
                        count+=1; seeds+=s; residuals+=y; masks+=k
    rng=random.Random(151774)
    for _ in range(75):
        n=4; m=rng.randint(1,4)
        rows=[rng.randrange(1,1<<n) for _ in range(m)]
        union=0
        for r in rows: union|=r
        if union!=(1<<n)-1: continue
        for t in (2,3):
            s,y,k=check(n,rows,rng.randrange(n),t)
            count+=1; seeds+=s; residuals+=y; masks+=k
    # t=1 is outside theorem; one row {x,y}, marked x gives only size 1.
    N,_,base,o=encode(2,[3],0,1)
    assert {s.bit_count() for s in min_seeds(N,base+[o])}=={1}
    print(f'PASS {count} stars; {masks} original augmented masks; {seeds} minimal seed sets; {residuals} closed marked residuals; t=1 counterexample verified')

if __name__=='__main__': main()
