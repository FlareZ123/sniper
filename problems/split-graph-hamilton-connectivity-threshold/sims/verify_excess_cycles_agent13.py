#!/usr/bin/env python3
"""Exact necessary-condition exclusions for a 28 by 28 near-biplane incidence.
Python standard library only. Nothing here proves existence of any survivor.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product


def require(condition):
    if not condition:
        raise AssertionError('verification failed')


def partitions(n, least=2):
    if n == 0:
        yield ()
    for i in range(least, n+1):
        for tail in partitions(n-i, i):
            yield (i,) + tail


def ldl(matrix):
    a = [list(map(Q, row)) for row in matrix]
    diag = []
    for k in range(len(a)):
        d = a[k][k]
        require(d > 0)
        diag.append(d)
        for i in range(k+1, len(a)):
            for j in range(i, len(a)):
                a[i][j] -= a[k][i]*a[k][j]/d
                a[j][i] = a[i][j]
    return diag


def cycle_block(n):
    a = [[6*int(i == j) for j in range(n)] for i in range(n)]
    for i in range(n):
        j = (i+1) % n
        a[i][j] += 1
        a[j][i] += 1
    return a


def valuation_unit(x, p):
    def strip(t):
        e = 0
        while t % p == 0:
            e += 1
            t //= p
        return e, t
    e, a = strip(x.numerator)
    f, b = strip(x.denominator)
    # In a quadratic character modulo p, or modulo 8 at p=2,
    # multiplying by b gives the same square class as dividing by b.
    return e-f, (a*b) % (8 if p == 2 else p)


def hilbert(x, y, p):
    a, u = x
    b, v = y
    if p == 2:
        e = (u-1)*(v-1)//4 + a*(v*v-1)//8 + b*(u*u-1)//8
        return (-1)**(e % 2)
    e = a*b*((p-1)//2)
    e += b*int(pow(u, (p-1)//2, p) == p-1)
    e += a*int(pow(v, (p-1)//2, p) == p-1)
    return (-1)**(e % 2)


def hasse(diag, p):
    uv = [valuation_unit(x, p) for x in diag]
    h = 1
    for x, y in combinations(uv, 2):
        h *= hilbert(x, y, p)
    return h


def hasse_filter():
    local = {}
    for l in range(2, 29):
        a = cycle_block(l)
        local[l] = ldl([[a[i][j]-a[i][-1]-a[-1][j]+a[-1][-1]
                         for j in range(l-1)] for i in range(l-1)])
    allparts = list(partitions(28))
    require(len(allparts) == 708)
    count = Counter()
    surviving = []
    for ls in allparts:
        if len(ls) % 2 == 0:
            continue
        diag = sum((local[l] for l in ls), [])
        diag += ldl([[2*l*m+8*l*int(i == j) for j,m in enumerate(ls)]
                     for i,l in enumerate(ls)])
        bad = next((p for p in (2,3,5,11,29,197) if hasse(diag,p) == -1), None)
        if bad is None:
            surviving.append(ls)
        else:
            count[bad] += 1
    require(dict(count) == {2:180,3:70,5:48,11:5,29:10,197:1})
    require(len(surviving) == 39)
    return surviving


def basis_vectors(l, p):
    v = [(1,0),(0,1)]
    while len(v) < l+2:
        v.append(tuple((-6*b-a)%p for a,b in zip(v[-2],v[-1])))
    require(v[-2:] == v[:2])
    return v[:-2]


def subset_sums(v,p):
    s = [(0,0)]
    for a,b in v:
        s += [((x+a)%p,(y+b)%p) for x,y in s]
    return s


def incidence_bits(mask,n):
    val = mask
    for k,(i,j) in enumerate(combinations(range(n),2),n):
        if (mask>>i)&(mask>>j)&1:
            val |= 1<<k
    return val


def parity_contains(vectors,target):
    basis = {}
    for x in vectors:
        while x:
            j = x.bit_length()-1
            if j in basis:
                x ^= basis[j]
            else:
                basis[j] = x
                break
    while target:
        j = target.bit_length()-1
        if j not in basis:
            return False
        target ^= basis[j]
    return True


def mmul(L,R,p):
    a,b,c,d = L
    e,f,g,h = R
    return ((a*e+b*g)%p,(a*f+b*h)%p,(c*e+d*g)%p,(c*f+d*h)%p)


def two_pentagons():
    l,p = 5,29
    v = basis_vectors(l,p)
    s = subset_sums(v,p)
    require(len(set(s)) == 31 and s[0] == s[31] == (0,0))
    index = {x:i for i,x in enumerate(s) if i not in (0,31)}
    # Independent dihedral relabelings preserve every incidence target.
    H = [(v[a][0],v[(a+e)%l][0],v[a][1],v[(a+e)%l][1])
         for a in range(l) for e in (1,-1)]
    seen = set()
    bits = [incidence_bits(m,10) for m in range(1024)]
    target = sum(1<<k for k,(i,j) in enumerate(combinations(range(10),2),10)
                 if i//5 == j//5 and j-i in (1,4))
    reps = 0
    for L in product(range(p),repeat=4):
        a,b,c,d = L
        if (a*d-b*c)%p == 0 or L in seen:
            continue
        reps += 1
        seen.update(mmul(S,mmul(L,T,p),p) for S in H for T in H)
        masks = [0,31,31<<5,1023]
        for i,(x,y) in enumerate(s[1:31],1):
            j = index.get(((a*x+b*y)%p,(c*x+d*y)%p))
            if j is not None:
                masks.append(i+(j<<5))
        require(not parity_contains((bits[m] for m in masks),target))
    require(len(seen) == (p*p-1)*(p*p-p))
    print('two pentagons: all', len(seen), 'maps excluded;', reps, 'dihedral representatives')


def single_hexagon():
    # The residual degree and concurrence requirements are integers.
    # Exhaustive search selects one nonempty zero-sum subset per column.
    n,p = 6,7
    pairs = list(combinations(range(n),2))
    goal = [8]*n+[3 if j-i in (1,5) else 2 for i,j in pairs]
    for b in range(2,7):
        coeff = [1,b,b-1,6,(7-b)%7,(8-b)%7]
        require(all(coeff))
        patterns = []
        for m in range(1,1<<n):
            ix = [i for i in range(n) if (m>>i)&1]
            if sum(coeff[i] for i in ix)%p == 0:
                patterns.append(ix+[n+k for k,(i,j) in enumerate(pairs)
                                    if (m>>i)&(m>>j)&1])
        by = [[k for k,x in enumerate(patterns) if i in x] for i in range(len(goal))]
        visited = set()
        def feasible(r):
            if not any(r):
                return True
            if r in visited:
                return False
            visited.add(r)
            cap = [min(r[i] for i in x) for x in patterns]
            options = []
            for i,t in enumerate(r):
                if t:
                    o = [k for k in by[i] if cap[k]]
                    if sum(cap[k] for k in o) < t:
                        return False
                    options.append(o)
            for k in min(options,key=len):
                s = list(r)
                for i in patterns[k]:
                    s[i] -= 1
                if feasible(tuple(s)):
                    return True
            return False
        require(not feasible(tuple(goal)))
    print('single hexagon: all five nonzero coefficient ratios excluded')


def main():
    surviving = hasse_filter()
    # Small-support lemma: if the only cycles divisible by 3 are two
    # triangles, the F_5 kernel contains a vector supported on <=5 rows.
    surviving = [ls for ls in surviving if tuple(l for l in ls if l%3 == 0) != (3,3)]
    require(len(surviving) == 27)
    two_pentagons()
    single_hexagon()
    surviving = [ls for ls in surviving if tuple(l for l in ls if l%5 == 0) != (5,5)]
    require(len(surviving) == 19)
    surviving = [ls for ls in surviving if tuple(l for l in ls if l%6 == 0) != (6,)]
    require(len(surviving) == 15)
    print('15 remaining cycle partitions:')
    for ls in surviving:
        print(ls)

if __name__ == '__main__':
    main()
