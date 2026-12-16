#!/usr/bin/env python3
"""Literal tests of the carry-one long-odd chain bound (not a proof)."""
from collections import Counter, defaultdict
from itertools import product
from math import factorial
from sys import argv

def carries(c):
    q = 0
    out = []
    for x in c:
        q = max(0, q + x - 1)
        out.append(q)
    return out

def entry(c):
    q = carries(c)
    n = len(c)
    e = q[-1]
    O = {j for j in range(n) if c[j] + (q[j-1] if j else 0)} | set(range(n,n+e))
    A = {j for j,x in enumerate(c) if x == 2 or x == 1 and q[j]%2 == 0}
    L = {j for j,x in enumerate(c) if x == 2 or x == 1 and q[j]%2 == 1}
    assert {j+1 for j in L} <= O
    E = O - {j+1 for j in L}
    assert len(A) == len(E)
    chains = []
    for j in sorted(L):
        if chains and j == chains[-1][-1]+1 and c[j] == 2:
            chains[-1].append(j)
        else:
            chains.append([j])
    chains = [row for row in chains if len(row)>1]
    return q,O,A,L,E,chains

def row_ranges(c, q, A, E):
    """Relaxed first-segment endpoints before any inherited cut or termination."""
    queue = []
    first = {}
    done = set()
    for x in sorted(A | E):
        if x not in E:
            first[x] = []
            if c[x] == 2:
                queue.insert(0,x)
            else:
                queue.append(x)
        elif x not in A:
            assert queue
            a = queue.pop(0)
            if a not in done:
                first[a].append(x)
                done.add(a)
        elif queue:
            a = queue[0]
            if a not in done:
                first[a].append(x)
            if c[x] == 1:
                assert q[x] > 0
                done.add(a)
                queue.append(queue.pop(0))
    assert not queue
    return first

def moves(c):
    n = len(c)
    q = carries(c)
    full = q + list(range(q[-1]-1,-1,-1))
    top = max((j for j,x in enumerate(c) if x == 1),default=-1)
    for j in range(max(0,top),n):
        if c[j] == 2 or (c[j] == 1 and j == top):
            b = j
            while full[b]: b += 1
            yield j,b-j,q[j]

def paths(c0,maxJ):
    c = list(c0)
    word, labels, marks = [], [], []
    def rec(rem):
        if not rem:
            if marks: yield tuple(word),tuple(labels),tuple(marks)
            return
        for j,d,q in moves(c):
            if d%2 and q != 1: continue
            long = d%2 and d>1
            if long and len(marks) == maxJ: continue
            if long:
                assert j+1 < len(c) and c[j+1] == 2
                marks.append((len(word),j))
            word.append(d); labels.append(j); c[j] -= 1
            yield from rec(rem-1)
            c[j] += 1; labels.pop(); word.pop()
            if long: marks.pop()
    yield from rec(sum(c0))

def certificate(l, chains, cand):
    """General J marked-chain sum; exact relaxed integer upper bound."""
    J = len(cand)
    total = 0
    for a in product(*cand):
        marked = set(a)
        if len(marked) != J: continue
        den = 1
        for chain in chains:
            run = 0
            for j in chain:
                if j in marked:
                    den *= factorial(run)
                    run = 0
                else:
                    run += 1
            den *= factorial(run)
        assert factorial(l-J)%den == 0
        total += factorial(l-J)//den
    return total

def main(N=8,maxJ=2):
    stats = Counter()
    for n in range(1,N+1):
        for c in product(range(3),repeat=n):
            hist = defaultdict(list)
            for w,labels,marks in paths(c,maxJ):
                hist[w].append((labels,marks))
            if not hist: continue
            q,O,A,L,E,chains = entry(c)
            l,k = len(L),sum(b<n for b in E)
            p = sum(b<n for b in O)
            h = (p+1)//2
            assert k+l==p+int(n-1 in L)
            first = row_ranges(c,q,A,E)
            for chain in chains:
                for a,b in zip(chain[1:],chain[2:]):
                    assert a not in E and b not in E
                    assert max(first[b]) < min(first[a])
                    stats['row_separations'] += 1
            stats['states'] += 1
            for w,histories in hist.items():
                J = sum(d>1 and d%2==1 for d in w)
                indices = [i for i,d in enumerate(w) if d>1 and d%2]
                cand = []
                for i in indices:
                    allowed = []
                    for chain in chains:
                        here = [j for j in chain[:-1] if j+w[i] in first[j+1]]
                        assert len(here)<=1
                        allowed.extend(here)
                    assert allowed
                    cand.append(allowed)
                bound = certificate(l,chains,cand)
                assert len(histories)<=bound
                if J==1:
                    assert bound<=factorial(l-1)
                    assert len(histories)<=factorial(h)
                    stats['one_fibers'] += 1
                    if l==h+1 and k==h:
                        stats['balanced_one_fibers'] += 1
                else:
                    stats['multi_fibers'] += 1
                    if min(bound,factorial(k+J))<=factorial(h):
                        stats['multi_certified'] += 1
                for labels,marks in histories:
                    odd_order = {j:i for i,j in enumerate(labels) if w[i]%2}
                    marked = {j for i,j in marks}
                    for i,j in marks:
                        assert j in cand[indices.index(i)]
                    for chain in chains:
                        for j,b in zip(chain,chain[1:]):
                            assert (odd_order[j]<odd_order[b]) == (j in marked)
                    stats['histories'] += 1
                stats['fibers'] += 1
        print(n,dict(sorted(stats.items())),flush=True)
    print('PASS',dict(sorted(stats.items())))

if __name__ == '__main__':
    main(*map(int,argv[1:]))
