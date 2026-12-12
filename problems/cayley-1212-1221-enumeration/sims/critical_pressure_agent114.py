#!/usr/bin/env python3
"""Literal finite guards for the critical-pressure and binary-budget shuffles.

No finite test is a premise of the asymptotic proof.  The main checker computes
parents from endpoints, checks shielding and the reconstructed event word
independently, and verifies the exact constrained-endpoint/leaf accounting.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement, permutations
from math import comb, factorial
from random import Random

F, M, L = range(3)
RNG = Random(114121221)


def inspect(word):
    n = len(word) // 3
    assert len(word) == 3*n
    positions = {a: [None]*3 for a, _ in word}
    for i, (a, v) in enumerate(word):
        assert positions[a][v] is None
        positions[a][v] = i
    assert len(positions) == n
    root = max(positions)
    assert word[0] == (root, F) and word[-1] == (root, L)
    for f, m, l in positions.values():
        assert f < m < l
    parent = {}
    for a, (f, _, l) in positions.items():
        containers = [b for b, (fb, _, lb) in positions.items()
                      if fb < f < l < lb]
        assert all(a < b for b in containers)
        parent[a] = min(containers, default=root+1)
    assert parent[root] == root+1
    for a in positions:
        assert a == root or parent[a] in positions
    for b, (_, mb, _) in positions.items():
        for a, (fa, _, la) in positions.items():
            if a < parent[b] and fa < mb < la:
                x = a
                while x != b and x in parent:
                    x = parent[x]
                assert x == b, ('shield', a, b)
    # Literal recovered event word, omitting the virtual root marker.
    raw = [(i, parent[a] if v == M else a)
           for i, (a, v) in enumerate(word) if (a, v) != (root, M)]
    for a, (fa, _, la) in positions.items():
        seen = set()
        for i, b in raw:
            if fa < i < la and a < b:
                assert b not in seen, ('1221', a, b)
                seen.add(b)
    c = sum(any(b < a and fb < x < lb
                for b, (fb, _, lb) in positions.items())
            for a, (f, _, l) in positions.items() for x in (f, l))
    out = Counter(parent[a] for a in positions if a != root)
    leaves = sum(a not in out for a in positions)
    return c, leaves, max(out.values(), default=0)


def rootword(root, inside, orientation):
    if orientation == 'early':
        g = 0
    elif orientation == 'late':
        g = len(inside)
    else:
        g = RNG.randrange(len(inside)+1)
    return [(root,F)] + inside[:g] + [(root,M)] + inside[g:] + [(root,L)]


def laminar(labels, orientation, unary=False):
    labels = sorted(labels)
    root, lower = labels[-1], labels[:-1]
    RNG.shuffle(lower)
    children = []
    while lower:
        s = len(lower) if unary else RNG.randint(1,len(lower))
        children += laminar(lower[:s], 'random', unary)
        lower = lower[s:]
    return rootword(root, children, orientation)


def insert(word, tokens, gaps):
    assert len(tokens) == len(gaps)
    assert gaps == sorted(gaps)
    at = {g: [] for g in gaps}
    for x,g in zip(tokens,gaps):
        at[g].append(x)
    out = []
    for g in range(len(word)+1):
        out += at.get(g,[])
        if g < len(word):
            out.append(word[g])
    return out


def shuffle(root, top, x, y, z, fx, my, lz, morder, binary, orientation):
    top = sorted(top)
    a = insert(x, [(v,F) for v in reversed(top)], list(fx))
    b = insert(y, [(v,M) for v in morder], list(my))
    closers = top[:-1] if binary else top
    c = insert(z, [(v,L) for v in closers], list(lz))
    if binary:
        c += [(top[-1],L)]
    return rootword(root, a+b+c, orientation)


def fixed_cases():
    count = 0
    for l,m,s,r in [(1,1,1,1),(1,1,1,2),(1,1,2,2),(2,2,1,1),(2,1,2,1)]:
        lower = l+m+s
        x = laminar(range(1,l+1),'early')
        y = laminar(range(l+1,l+m+1),'late')
        z = laminar(range(l+m+1,lower+1),'late')
        top = list(range(lower+1,lower+r+1))
        for binary in (False,True):
            seen = set()
            for fx in combinations_with_replacement(range(2,len(x)),r):
                for my in combinations_with_replacement(range(len(y)+1),r):
                    for lz in combinations_with_replacement(range(1,len(z)-1),r-int(binary)):
                        for mo in permutations(top):
                            w = shuffle(lower+r+1,top,x,y,z,fx,my,lz,mo,binary,'late')
                            assert tuple(w) not in seen
                            seen.add(tuple(w))
                            c, leaves, deg = inspect(w)
                            assert c == 2*r-int(binary)
                            if binary:
                                assert leaves == sum(inspect(v)[1] for v in (x,y,z))
            target = (comb(3*l+r-3,r)*comb(3*m+r,r)*factorial(r)*
                      comb(3*s+r-3-int(binary),r-int(binary)))
            assert len(seen) == target
            count += target
    return count


def random_word(labels, binary, orientation):
    labels = sorted(labels)
    w = len(labels)
    if w < 5 or RNG.random() < 0.15:
        word = laminar(labels,orientation,unary=binary)
        return word,0,1 if binary else inspect(word)[1]
    r = RNG.randint(1,w-4)
    root, top, lower = labels[-1], labels[-r-1:-1], labels[:-r-1]
    RNG.shuffle(lower)
    i = RNG.randint(1,len(lower)-2)
    j = RNG.randint(i+1,len(lower)-1)
    x,cx,lx = random_word(lower[:i],binary,'early')
    y,cy,ly = random_word(lower[i:j],binary,'late')
    z,cz,lz = random_word(lower[j:],binary,'late')
    a = sorted(RNG.choices(range(2,len(x)),k=r))
    b = sorted(RNG.choices(range(len(y)+1),k=r))
    d = sorted(RNG.choices(range(1,len(z)-1),k=r-int(binary)))
    mo = top[:]
    RNG.shuffle(mo)
    return (shuffle(root,top,x,y,z,a,b,d,mo,binary,orientation),
            cx+cy+cz+2*r-int(binary),lx+ly+lz)


def rational_guards():
    count = 0
    for l in range(1,8):
        for m in range(1,8):
            for s in range(1,8):
                for r in range(1,8):
                    w = 1+l+m+s+r
                    num = comb(3*l+r-3,r)*comb(3*m+r,r)*comb(3*s+r-3,r)
                    unnorm = Fraction(factorial(l+m+s)*factorial(r)*num,factorial(w))
                    assert unnorm == Fraction(num,w*comb(w-1,r))
                    ratio = Fraction(comb(3*s+r-4,r-1),comb(3*s+r-3,r))
                    assert ratio == Fraction(r,3*s+r-3)
                    count += 1
    return count


if __name__ == '__main__':
    q = fixed_cases()
    r = rational_guards()
    for i in range(600):
        binary = bool(i%2)
        w,c,l = random_word(range(1,RNG.randint(6,100)),binary,'late')
        actual,leaves,degree = inspect(w)
        assert actual == c
        if binary:
            assert leaves == l and degree <= 2
    print(f'PASS: {q} exact shuffle words; {r} rational factor identities; 600 recursive literal/shielding checks')
