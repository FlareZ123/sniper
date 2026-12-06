#!/usr/bin/env python3
"""Exact certificate and rational construction for independent-axis fourth annihilators.

Usage: python verify_axis_quartic_agent3.py [half_degree dimension]
The proof of positivity and of the operator formula is in the manuscript.
The default run verifies all six lower bounds and constructs exact kernels
for 3 <= k <= 16 at m=k+14; no floating-point or optimization dependency.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial, ceil
import sys


@lru_cache(None)
def partitions(n, top=None):
    if n == 0:
        return ((),)
    if top is None:
        top = n
    return tuple((a,) + p for a in range(min(n, top), 0, -1)
                 for p in partitions(n-a, a))


@lru_cache(None)
def eval_part(p, xs):
    if not p:
        return 1
    if not xs:
        return 0
    x, rest = xs[0], xs[1:]
    result = eval_part(p, rest)
    for a in set(p):
        q = list(p)
        q.remove(a)
        result += x**a * eval_part(tuple(q), rest)
    return result


def op_entry(m, q, p):
    result = 0
    for j, a in enumerate(q):
        v = list(q)
        v[j] += 2
        if tuple(sorted(v, reverse=True)) == p:
            result += comb(2*(a+2), 4)
    if tuple(sorted(q+(2,), reverse=True)) == p:
        result += m-len(q)
    return result


CERTS = {
    3: (16, [(1,1)], [15], [2], 0),
    4: (17, [(1,1,1)], [80], [15,16], 810),
    5: (18, [(1,1),(1,1,1,1)], [20655,1020], [2475,765,272], 474360),
    6: (19, [(1,1,1,1,1),(1,1),(1,1,1),(5,1,1)],
        [306816,2219520,1449165,42075],
        [1566000,1346400,327600,575280,102272], 107343360),
    7: (20, [(8,3),(8,2,1),(8,2,1,1),(4,1,1,1),(1,1,1,1),(1,1,1,1,1,1)],
        [130416405243395250,408274296786952200,302017631898156900,35581680689538332800,341629757657598752375,66295608479210245080],
        [5851570645288585156500,2394926075478204860900,830732247513537963000,927977182377543673650,435144634345562615100,248608531797038419050,26518243391684098032],
        3509110607523373088329170),
    8: (21, [(4,1),(8,3),(4,1,1),(1,1,1),(1,1,1,1),(8,2,2,1,1),(4,1,1,1,1),(1,1,1,1,1),(1,1,1,1,1,1,1)],
        [45247167084374118846450,18763712818995471285,5373472809438351084080,850748288755387500866880,12094770425392319160600,35926468124572602000,1562209087045389782760,25826939042684265403056,3282873978927742300800],
        [9419332773607117944325740,1594926313259262818760000,430587293638639282831440,377702240410960492745760,216890349746530808469600,277924832682858914535360,103489914041548326770400,25012234858229665851960,73882317260539158323040,21543860486713308849000,1532007856832946407040],
        12802824921751622049009360345),
}


def check_lower(k, data):
    m, profiles, w, u, neg = data
    pp, qq = partitions(k), partitions(k-2)
    assert len(profiles) == len(w) and len(qq) == len(u)
    assert all(v and len(v) <= m and min(v) > 0 for v in profiles)
    assert w and min(w)>0 and neg>=0
    for p in pp:
        ev = sum(z*eval_part(p,v) for z,v in zip(w,profiles))
        op = sum(z*op_entry(m,q,p) for z,q in zip(u,qq))
        assert ev-op == (-neg if p==(k,) else 0), (k,p)
    print(f"lower PASS k={k} m={m}: {len(pp)} coefficient identities")


def kernel_generator(k, m, s):
    h = k-s+1
    c = F(1)
    H = {}
    for j in range((h-1)//2+1):
        b = h-2*j
        p = tuple(sorted((b,)+(2,)*j+(1,)*(s-1), reverse=True))
        H[p] = c
        if b <= 2:
            break
        q = tuple(sorted((b-2,)+(2,)*j+(1,)*(s-1), reverse=True))
        c *= -F(comb(2*b,4)*q.count(b-2), m-len(q))
    return H


def check_kernel(k,m,cs):
    for q in partitions(k-2):
        assert sum(c*op_entry(m,q,p) for p,c in cs.items()) == 0, (k,m,q)


def construct(k,m):
    assert k>=3 and m>=k+14
    cs=defaultdict(F)
    for s in range(1,k-1):
        H = kernel_generator(k,m,s)
        check_kernel(k,m,H)
        negative = sum(-c for p,c in cs.items() if len(p)==s and c<0)
        reserve = F(1) if s<k-2 else 1-F(15,m-s)
        assert reserve>0
        C = 1+ceil(factorial(s)*negative/reserve)
        for p,c in H.items():
            cs[p]+=C*c
    if k==3:
        scale=1/(1-F(15,m-1))
        cs={p:scale*c for p,c in cs.items()}
    # The manuscript proves P0 >= sum(t_i**k) on support <= k-1.
    L=max(F(1),*(abs(c) for c in cs.values()))
    delta=1/(4*k*L*(k-1)**(k-1))
    C=ceil((L+1)*((m-k+1)/delta)**k)
    cs[(1,)*k]=F(C)
    cs={p:c for p,c in cs.items() if c}
    check_kernel(k,m,cs)
    return cs


if __name__ == '__main__':
    for k,data in CERTS.items():
        check_lower(k,data)
    if len(sys.argv)>1:
        k,m=map(int,sys.argv[1:])
        cs=construct(k,m)
        print('exact coefficients:',sorted(cs.items(),reverse=True))
    else:
        for k in range(3,17):
            cs=construct(k,k+14)
            print(f"upper PASS k={k} m={k+14}: {len(cs)} nonzero partition coefficients")
