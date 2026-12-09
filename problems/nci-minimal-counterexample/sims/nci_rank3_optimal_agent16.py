#!/usr/bin/env python3
"""Exact coefficient-optimal left-linear construction for bounded height <=3 posets.
Input profiles are the containing coatoms of active atoms, all of size >=2.
The optional private atoms are irrelevant to scheduling but included in replay.
"""
from itertools import combinations, combinations_with_replacement
import random


def construct(v, profiles):
    assert v >= 1
    inc = [[] for _ in range(v)]
    for a, S in enumerate(profiles):
        assert len(S) >= 2 and len(S) == len(set(S))
        for c in S:
            inc[c].append(a)
    # Each coatom connected component is explored using its active atoms.
    seen_c, seen_a, words, degrees = set(), set(), [], []
    for first in range(v):
        if first in seen_c:
            continue
        seen_c.add(first)
        q = [first]
        for c in q:
            for a in inc[c]:
                if a not in seen_a:
                    seen_a.add(a)
                    for d in profiles[a]:
                        if d not in seen_c:
                            seen_c.add(d)
                            q.append(d)
        present = set()
        word = []
        for c in q:
            for a in inc[c]:
                if a in present:
                    word.append((-1, ('a', a)))
                    present.remove(a)
            if word:
                assert word[-1][0] == -1
            word.append((1, ('c', c)))
            present.update(inc[c])
        s = sum(x[0] == -1 for x in word) - len(q) + 1
        assert s == sum(word[i][0] == word[i+1][0] == -1 for i in range(len(word)-1)) >= 0
        words.append(word)
        degrees.append(s)
    r = sum(len(S)-1 for S in profiles)
    mu0 = v-1-r
    if mu0 < 0:
        for _ in range(-mu0):
            words.append([(1, ('b', 0))])
            degrees.append(0)
    t = max(mu0, 0) + 1
    assert sum(degrees) == len(words)-t
    # Rooted ordered forest with specified outdegrees: fill open slots,
    # positive-degree vertices first, then degree-zero vertices.
    children = [[] for _ in words]
    roots = []
    slots = [None]*t
    for x in sorted(range(len(words)), key=lambda i: degrees[i] == 0):
        p = slots.pop()
        (roots if p is None else children[p]).append(x)
        slots.extend([x]*degrees[x])
    assert not slots and len(roots) == t
    # Iterative rendering (no Python recursion limit).  Child words fill
    # consecutive-minus gaps; root words are joined by bottom subtractions.
    output = []
    stack = []
    for i, x in enumerate(roots):
        if i:
            stack.append(('move', (-1, ('b', 0))))
        stack.append(('node', x))
    stack.reverse()
    while stack:
        kind, x = stack.pop()
        if kind == 'move':
            output.append(x)
            continue
        chunk = []
        it = iter(children[x])
        for i, move in enumerate(words[x]):
            if i and words[x][i-1][0] == move[0] == -1:
                chunk.append(('node', next(it)))
            chunk.append(('move', move))
        assert next(it, None) is None
        stack.extend(reversed(chunk))
    assert len(output) == 2*max(v, r+1)-1
    return output


def replay(v, profiles, private=False):
    w = construct(v, profiles)
    m = len(profiles)
    bottom = 1
    active = [1 << (1+a) for a in range(m)]
    coatoms = [1 << (1+m+c) for c in range(v)]
    privates = [1 << (1+m+v+c) if private else 0 for c in range(v)]
    leaves = {('a', a): bottom | bit for a, bit in enumerate(active)}
    for c, bit in enumerate(coatoms):
        leaves['c', c] = bottom | bit | privates[c] | sum(active[a] for a,S in enumerate(profiles) if c in S)
    r = sum(len(S)-1 for S in profiles)
    mu0 = v-1-r
    if mu0:
        leaves['b', 0] = bottom
    state = 0
    coeff = {}
    for i,(sgn,x) in enumerate(w):
        assert sgn == (1 if i%2 == 0 else -1)
        leaf = leaves[x]
        assert state & leaf == (0 if sgn == 1 else leaf)
        state ^= leaf
        coeff[x] = coeff.get(x, 0) + sgn
    assert state == (1 << (1+m+v+v*private))-1
    assert all(coeff['c', c] == 1 for c in range(v))
    assert all(coeff['a', a] == 1-len(S) for a,S in enumerate(profiles))
    assert coeff.get(('b',0),0) == -mu0
    assert len(w) == v+r+abs(mu0)
    return len(w), mu0


def main():
    counts = [0,0,0]; total = 0; maxlen = 0
    for v in range(1,6):
        opts = [S for k in range(2,v+1) for S in combinations(range(v),k)]
        for m in range(6):
            for P in combinations_with_replacement(opts,m):
                for private in [False,True]:
                    length, mu0 = replay(v,P,private)
                    total += 1
                    counts[(mu0>0)-(mu0<0)+1] += 1
                    maxlen = max(maxlen,length)
    print('exhaustive presentations',total,'bottom signs (-,0,+)',counts,'max optimal length',maxlen)
    rng = random.Random(1603)
    mx = 0
    for i in range(2000):
        v = rng.randint(2,80); m = rng.randint(0,200)
        P = [tuple(sorted(rng.sample(range(v),rng.randint(2,min(v,8))))) for _ in range(m)]
        length, _ = replay(v,P,bool(i%2)); mx=max(mx,length)
    print('seeded larger presentations 2000, max optimal length',mx)
    # Many cyclic components + dummy bottom additions, deep forest.
    v = 4000
    P = [(i,i+1) for i in range(0,v,2) for _ in range(3)]
    print('large disjoint cyclic components optimal length',replay(v,P)[0]); print('PASS')

if __name__ == '__main__':
    main()
