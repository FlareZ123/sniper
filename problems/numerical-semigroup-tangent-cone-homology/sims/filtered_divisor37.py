#!/usr/bin/env python3
"""Exact filtered divisor-complex Betti numbers for numerical semigroup tangent cones.

Usage: python3 filtered_divisor37.py 5 6 13 --prime 3
       python3 filtered_divisor37.py --self-test
The algorithm uses augmented simplicial homology over F_p. For arbitrary
characteristic use integer boundary matrices or rational elimination.
"""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations
from math import gcd, isqrt


def order_table(g, limit):
    order = [-1] * (limit + 1)
    order[0] = 0
    for s in range(1, limit + 1):
        a = [order[s-x] + 1 for x in g if s >= x and order[s-x] >= 0]
        if a:
            order[s] = max(a)
    return order


def check_gens(g):
    g = tuple(sorted(set(g)))
    if not g or g[0] < 1 or gcd(*g) != 1:
        raise ValueError('positive generators with gcd 1 required')
    for i, x in enumerate(g):
        if i and order_table(g[:i], x)[x] >= 0:
            raise ValueError('generators are not minimal')
    return g


def masks(g):
    return [(u, sum(x for i, x in enumerate(g) if u >> i & 1), u.bit_count())
            for u in range(1 << len(g))]


def face_levels(s, order, table):
    return {u: order[s-w] + i for u, w, i in table if s >= w and order[s-w] >= 0}


def rank(mat, p):
    if not mat:
        return 0
    a = [[x % p for x in row] for row in mat]
    r = 0
    for c in range(len(a[0])):
        k = next((k for k in range(r, len(a)) if a[k][c]), None)
        if k is None:
            continue
        a[r], a[k] = a[k], a[r]
        iv = pow(a[r][c], -1, p)
        a[r] = [(x * iv) % p for x in a[r]]
        for k in range(r+1, len(a)):
            v = a[k][c]
            if v:
                a[k] = [(x-v*y) % p for x,y in zip(a[k],a[r])]
        r += 1
        if r == len(a):
            break
    return r


def boundary(src, dst):
    pos = {u:i for i,u in enumerate(dst)}
    a = [[0] * len(src) for _ in dst]
    for c,u in enumerate(src):
        v, sign = u, 1
        while v:
            b = v & -v
            w = u ^ b
            if w in pos:
                a[pos[w]][c] = sign
            sign = -sign
            v ^= b
    return a


def homology(faces, n, p):
    # Index i = cardinality of a face, i.e. reduced homological degree i-1.
    by = [sorted(u for u in faces if u.bit_count() == i) for i in range(n+1)]
    r = [0] + [rank(boundary(by[i], by[i-1]), p) for i in range(1,n+1)] + [0]
    h = [len(by[i])-r[i]-r[i+1] for i in range(n+1)]
    assert min(h) >= 0
    return h


def cone_model(levels, j, e):
    a = {u for u,l in levels.items() if l >= j}
    b = {u for u,l in levels.items() if l >= j+1}
    # If b is void, this leaves a unchanged. If b={empty face}, adds a vertex.
    return a | {u | (1 << e) for u in b}


def direct_koszul(g, s, j, order, table, p):
    # Build bases directly from homogeneous monomial times wedge terms;
    # multiplication by t^g is allowed iff it increases order exactly one.
    e = len(g)
    by = [[] for _ in range(e+1)]
    for u,w,i in table:
        r = s-w
        if r >= 0 and j >= i and order[r] == j-i:
            by[i].append((u,r))
    ranks = [0]
    for i in range(1,e+1):
        pos = {x:k for k,x in enumerate(by[i-1])}
        mat = [[0] * len(by[i]) for _ in by[i-1]]
        for c,(u,r) in enumerate(by[i]):
            v,sign = u,1
            while v:
                b = v & -v
                idx = b.bit_length()-1
                t = r+g[idx]
                if order[t] == order[r]+1:
                    mat[pos[(u^b,t)]][c] = sign
                sign = -sign
                v ^= b
        ranks.append(rank(mat,p))
    ranks.append(0)
    return [len(by[i])-ranks[i]-ranks[i+1] for i in range(e+1)]


def betti(g, p=2, verify=False):
    g = check_gens(g)
    e,m,M = len(g),g[0],g[-1]
    bound = (m-1)*M + sum(g[1:])
    table = masks(g)
    order = order_table(g, bound+2*M)
    result = Counter()
    tested = 0
    for s in range(bound+1):
        lev = face_levels(s,order,table)
        for u,l in lev.items():
            for v in range(e):
                if u >> v & 1:
                    assert lev[u ^ (1<<v)] >= l
        for j in sorted(set(lev.values())):
            cone = cone_model(lev,j,e)
            if verify:
                for u in cone:
                    for v in range(e+1):
                        assert not (u >> v & 1) or (u ^ (1<<v)) in cone
            a = homology(cone,e+1,p)
            assert a[e+1] == 0
            if verify:
                assert a[:-1] == direct_koszul(g,s,j,order,table,p)
                assert a[:-1] == homology({u for u,l in lev.items() if l == j},e,p)
            for i,h in enumerate(a[:-1]):
                if h:
                    result[i,j,s] = h
            tested += 1
    if verify:
        for s in range(bound+1,bound+2*M+1):
            lev = face_levels(s,order,table)
            for u,w,i in table:
                if not (u&1):
                    assert lev.get(u) == lev.get(u|1)
            for j in set(lev.values()):
                assert not any(homology(cone_model(lev,j,e),e+1,p))
    return result,tested


def self_test():
    count=0; strands=0
    for e in range(1,5):
        for g in combinations(range(1,16),e):
            try:
                check_gens(g)
            except ValueError:
                continue
            for p in (2,3):
                b,t=betti(g,p,True)
                assert b[0,0,0] == 1 and sum(v for (i,j,s),v in b.items() if i==0)==1
                assert sum((-1)**i*v for (i,j,s),v in b.items())==0 if e>1 else b=={(0,0,0):1}
                strands+=t
            count+=1
    print('PASS:', count, 'minimal numerical semigroups;', strands, 'field/strand comparisons')
    b,_=betti((5,6,13),3,True)
    print('Example <5,6,13> nonzero (i,j,s):', sorted(b.items()))
    print('Total:', [sum(v for (k,j,s),v in b.items() if k==i) for i in range(4)])


if __name__ == '__main__':
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('generators', type=int, nargs='*')
    parser.add_argument('--prime',type=int,default=2)
    parser.add_argument('--self-test',action='store_true')
    args=parser.parse_args()
    if args.self_test:
        self_test()
    else:
        p=args.prime
        if p<2 or any(p%d==0 for d in range(2,isqrt(p)+1)):
            parser.error('--prime must be prime')
        b,t=betti(args.generators,p,True)
        print('Nonzero (homological degree, standard degree, semigroup degree):')
        for k,v in sorted(b.items()):
            print(k,v)
        print('Compared',t,'strands')
