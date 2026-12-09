#!/usr/bin/env python3
"""Necessary joint type-assignment filter for compressed Davenport family B.

Input JSON: p (odd prime), pairs (4*p-7 four-vectors), singletons (12
four-vectors in binary-type order 4,...,15). A rejection is mathematical;
a surviving assignment is NOT a realization or a proof of minimality.
"""
import argparse
import itertools as it
import json
from math import isqrt

TYPES = tuple(range(4, 16))
GOOD = tuple(J for J in it.combinations(TYPES, 3)
             if len({g // 4 for g in J}) == 1 or J[0] ^ J[1] ^ J[2] == 0)
ZERO = (0, 0, 0, 0)


def mul_lin(poly, v, p):
    out = {}
    for e, c in poly.items():
        for r, a in enumerate(v):
            if a and e[r] < p - 1:
                f = e[:r] + (e[r] + 1,) + e[r+1:]
                out[f] = (out.get(f, 0) + c*a) % p
    return {e: c for e, c in out.items() if c}


def product(vs, p, initial=None):
    q = {ZERO: 1} if initial is None else initial
    for v in vs:
        q = mul_lin(q, v, p)
    return q


def coeff(q, indices, p):
    e = [p-1]*4
    for r in indices:
        e[r] -= 1
    return q.get(tuple(e), 0)


def matrix(q, p):
    return tuple(tuple(coeff(q, (r,s), p) for s in range(4))
                 for r in range(4))


def bil(B, x, z, p):
    return sum(x[r]*B[r][s]*z[s] for r in range(4) for s in range(4)) % p


def diff(B, C, p):
    return tuple(tuple((a-b) % p for a,b in zip(u,v)) for u,v in zip(B,C))


def rank4(B, p):
    A = [list(row) for row in B]
    for k in range(4):
        r = next((r for r in range(k, 4) if A[r][k] % p), None)
        if r is None:
            return False
        A[k], A[r] = A[r], A[k]
        u = pow(A[k][k] % p, -1, p)
        for r in range(k+1, 4):
            t = A[r][k]*u % p
            A[r] = [(a-t*b) % p for a,b in zip(A[r], A[k])]
    return True


def same_type_ok(forms, y, a, b, p):
    c = pow(64, -1, p)
    for B in forms:
        if (bil(B,y,a,p) != 2*c % p or bil(B,y,b,p) != 2*c % p
                or bil(B,a,b,p) != 4*c % p):
            return False
    for B,C in it.combinations(forms, 2):
        D = diff(B,C,p)
        if all(bil(D,v,v,p) for v in (y,a,b)) and rank4(D,p):
            return False
    return True


def different_type_ok(forms, y, z, a, b, p):
    c = pow(64, -1, p)
    return all(bil(B,y,z,p) == c and bil(B,a,z,p) == 2*c % p
               and bil(B,y,b,p) == 2*c % p and bil(B,a,b,p) == 4*c % p
               for B in forms)


def assign(domains, relations):
    """Exhaustive MRV/forward-check search, returns one necessary assignment."""
    def rec(D, chosen):
        if not D:
            return chosen
        i = min(D, key=lambda j: len(D[j]))
        for g in sorted(D[i]):
            E = {}
            for j in D:
                if j == i:
                    continue
                if i < j:
                    E[j] = {h for h in D[j] if (g,h) in relations[i,j]}
                else:
                    E[j] = {h for h in D[j] if (h,g) in relations[j,i]}
                if not E[j]:
                    break
            else:
                sol = rec(E, {**chosen, i:g})
                if sol is not None:
                    return sol
        return None
    return rec(dict(enumerate(domains)), {})


def filter_types(p, pairs, singletons):
    if p < 3 or p % 2 == 0 or any(p % d == 0 for d in range(2,isqrt(p)+1)):
        raise ValueError('p must be an odd prime')
    if (len(pairs) != 4*p-7 or len(singletons) != 12 or
            any(len(v) != 4 for v in list(pairs)+list(singletons))):
        raise ValueError('wrong vector count or dimension')
    A = [tuple(x % p for x in v) for v in pairs]
    Y = dict(zip(TYPES, (tuple(x % p for x in v) for v in singletons)))
    n = len(A)
    if any((sum(a[r] for a in A)+sum(y[r] for y in Y.values())) % p
           for r in range(4)):
        return {'rejected': True, 'reason': 'nonzero total'}
    q = product(A,p)
    if any(coeff(product((Y[g] for g in J),p,q),(),p) != pow(16,-1,p)
           for J in GOOD):
        return {'rejected': True, 'reason': 'compressed cubic'}
    domains = []
    for i in range(n):
        q = product((A[j] for j in range(n) if j != i),p)
        L = {J: tuple(coeff(product((Y[g] for g in J),p,q),(r,),p)
                      for r in range(4)) for J in GOOD}
        domains.append({g for g in TYPES if all(
            sum(a*b for a,b in zip(L[J],Y[g])) % p == pow(32,-1,p)
            for J in GOOD if g not in J)})
        if not domains[-1]:
            return {'rejected': True, 'reason': 'unary split', 'pair': i}
    relations = {}
    for i,j in it.combinations(range(n),2):
        q = product((A[k] for k in range(n) if k not in (i,j)),p)
        B = {J: matrix(product((Y[g] for g in J),p,q),p) for J in GOOD}
        rel = set()
        for g,h in it.product(domains[i],domains[j]):
            forms = [B[J] for J in GOOD if g not in J and h not in J]
            if g == h:
                ok = same_type_ok(forms,Y[g],A[i],A[j],p)
            else:
                ok = different_type_ok(forms,Y[g],Y[h],A[i],A[j],p)
            if ok:
                rel.add((g,h))
        relations[i,j] = rel
        if not rel:
            return {'rejected': True, 'reason': 'joint split', 'pairs': [i,j]}
    sol = assign(domains,relations)
    return {'rejected': sol is None, 'reason': 'type CSP unsatisfiable' if sol is None
            else 'necessary conditions only', 'assignment': sol,
            'domain_sizes': [len(D) for D in domains],
            'relation_sizes': {f'{i},{j}':len(R) for (i,j),R in relations.items()}}


def self_test():
    import random
    assert len(GOOD) == 28
    assert all(sum(g not in J and h not in J for J in GOOD) ==
               (21 if g == h else 16 if g//4 == h//4 else 15)
               for g,h in it.product(TYPES,repeat=2))
    # Independently compare truncated-ring matrices with literal group-ring
    # finite differences on deterministic nonresearch test fixtures.
    rng = random.Random(4309)
    for p in (3,5):
        for _ in range(4):
            A = [tuple(rng.randrange(p) for _ in range(4)) for _ in range(4*p-9)]
            ys = [tuple(rng.randrange(p) for _ in range(4)) for _ in range(5)]
            B = matrix(product(ys[2:],p,product(A,p)),p)
            Q = {ZERO:1}
            for a in A:
                R = Q.copy()
                for t,c in Q.items():
                    u = tuple((x+y)%p for x,y in zip(t,a))
                    R[u] = (R.get(u,0)-c)%p
                Q = {u:c for u,c in R.items() if c}
            actual = 0
            for bits in range(32):
                u = tuple(-sum(ys[j][r] for j in range(5) if bits>>j&1)%p
                          for r in range(4))
                actual += (-1)**bits.bit_count()*Q.get(u,0)
            assert actual%p == bil(B,ys[0],ys[1],p)
    # An abstract pair of forms passes every one-pair/total contraction but
    # fails the new same-type anisotropic test (not a Davenport candidate).
    p = 5; c = pow(64,-1,p)
    y,a,b = ((1,0,0,0),(0,1,0,0),(0,0,1,0))
    B = ((0,2*c%p,2*c%p,0),(2*c%p,0,4*c%p,0),
         (2*c%p,4*c%p,0,0),(0,0,0,0))
    C = tuple(tuple((B[i][j]+(i==j))%p for j in range(4)) for i in range(4))
    assert same_type_ok([B],y,a,b,p) and same_type_ok([C],y,a,b,p)
    assert not same_type_ok([B,C],y,a,b,p)
    assert assign([{4,5},{4,5},{4,5}],{(0,1):{(4,5),(5,4)},
        (0,2):{(4,5),(5,4)},(1,2):{(4,5),(5,4)}}) is None
    print('PASS: 144 binary counts, 8 literal group-ring checks, anisotropic and CSP fixtures')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('input', nargs='?', help='compressed candidate JSON')
    parser.add_argument('--self-test', action='store_true')
    args = parser.parse_args()
    if args.self_test:
        self_test()
    if args.input:
        with open(args.input, encoding='utf-8') as f:
            data = json.load(f)
        print(json.dumps(filter_types(data['p'],data['pairs'],data['singletons']),indent=2))
    if not args.self_test and not args.input:
        parser.error('supply input or --self-test')
