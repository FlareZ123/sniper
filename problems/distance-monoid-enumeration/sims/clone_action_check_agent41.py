#!/usr/bin/env python3
"""Exact clone-contraction diagnostic for distance monoids (standard library)."""
from collections import Counter
from math import comb
import sys


def laws(n):
    a = [[0] * (n + 1) for _ in range(n + 1)]
    for i in range(n + 1):
        a[0][i] = a[i][0] = i
    def row(i, j):
        if i == 0:
            yield tuple(map(tuple, a))
        elif j < i:
            # All triples with least input i now have all cells available.
            if all(a[a[i][y]][z] == a[i][a[y][z]] == a[a[i][z]][y]
                   for y in range(i, n + 1) for z in range(y, n + 1)):
                yield from row(i - 1, n)
        else:
            hi = n
            if i < n:
                hi = min(hi, a[i + 1][j])
            if j < n:
                hi = min(hi, a[i][j + 1])
            for v in range(j, hi + 1):
                a[i][j] = a[j][i] = v
                yield from row(i, j - 1)
    yield from row(n, n)


def powers(a, r):
    s = [r]
    while a[s[-1]][r] != s[-1]:
        s.append(a[s[-1]][r])
    return s


def terminal(a):
    n = len(a) - 1
    if n < 3:
        return None
    p = powers(a, 1)
    if len(p) < 3 or p[-1] != n:
        return None
    allowed = set(p) | set(range(p[-2], n + 1))
    return len(p) if all(a[x][y] in allowed for x in range(1, n+1)
                         for y in range(x, n+1)) else None


def contract(a, b):
    n = len(a)-1
    r = b+1
    if b < 0 or r > n or any(a[p][p] != p or a[p][r] != r for p in range(1,r)):
        return None
    if any(a[p][a[x][y]] != a[x][y] for p in range(1,r)
           for x in range(r,n+1) for y in range(x,n+1)):
        return None
    fixed = [x for x in range(r,n+1) if all(a[p][x]==x for p in range(1,r))]
    ix = {x:i+1 for i,x in enumerate(fixed)}
    core = [[0]*(len(fixed)+1) for _ in range(len(fixed)+1)]
    for i in range(len(fixed)+1):
        core[0][i] = core[i][0] = i
    for x in fixed:
        for y in fixed:
            core[ix[x]][ix[y]] = ix[a[x][y]]
    words=[]
    for v in fixed:
        start = r if not words else fixed[len(words)-1]+1
        word=[]
        for x in range(start,v):
            assert all(a[x][y] == a[v][y] for y in range(r,n+1))
            label=max([0]+[p for p in range(1,r) if a[p][x]==x])
            assert label<b
            word.append(label)
        words.append(tuple(word))
    assert words[0] == ()
    return tuple(map(tuple,core)),tuple(words)


def inflate(core, b, words):
    # words[i-1] contains the labels of clones inserted just before rank i.
    owners=[0]*(b+1); labels=[b]*(b+1); survivors=[0]
    for i, word in enumerate(words,1):
        for label in word:
            assert 0<=label<b
            owners.append(i); labels.append(label)
        owners.append(i); labels.append(b); survivors.append(len(owners)-1)
    n=len(owners)-1; r=b+1
    a=[[0]*(n+1) for _ in range(n+1)]
    for x in range(n+1):
        a[0][x]=a[x][0]=x
    for x in range(1,n+1):
        for y in range(x,n+1):
            if y<r:
                v=y
            elif x<r:
                v=next(t for t in range(y,survivors[owners[y]]+1) if labels[t]>=x)
            else:
                v=survivors[core[owners[x]][owners[y]]]
            a[x][y]=a[y][x]=v
    return tuple(map(tuple,a))


def check(nmax):
    seen=Counter(); base=Counter(); total=eligible=0; strict=0; active_terminal=0
    for n in range(1,nmax+1):
        for a in laws(n):
            total+=1
            k=terminal(a)
            if k is not None: base[n,k]+=1
            # Test every b, including general cores not satisfying terminal().
            for b in range(n):
                result=contract(a,b)
                if result is None: continue
                core,words=result
                assert inflate(core,b,words)==a
                eligible+=1
                k=terminal(core)
                if k is None: continue
                assert len(powers(a,b+1))==k and powers(a,b+1)[-1]==n
                seen[n,b,k]+=1
                if b and any(words):
                    strict+=1
                    # Clone before the top implies a nonfixed terminal rank.
                    if words[-1]: active_terminal+=1
    for n in range(3,nmax+1):
        for b in range(n-2):
            for k in range(3,n-b+1):
                expect=sum(comb(n-b-2,t)*b**t*base[n-b-t,k]
                           for t in range(n-b-k+1))
                assert seen[n,b,k]==expect,(n,b,k,seen[n,b,k],expect)
                if k>=4 and 2*k>n+1:
                    assert seen[n,b,k-1]>seen[n,b,k],(n,b,k)
    print(f'PASS n<={nmax}: {total} laws; {eligible} exact general round trips; '
          f'{sum(seen.values())} terminal-output cases; {strict} nontrivial clone cases; '
          f'{active_terminal} with a nonfixed terminal rank.')

if __name__=='__main__':
    check(int(sys.argv[1]) if len(sys.argv)>1 else 7)
