#!/usr/bin/env python3
"""Independent exact semigroup diagnostic for the Agent76 and Agent23 Hanes examples.

Uses Apéry minima and min-plus multiplication by the displayed generators.
No external packages. Analytic proof, not this finite test, establishes all parameters.
"""
from heapq import heappop, heappush
from math import gcd


def require(c, msg):
    if not c:
        raise AssertionError(msg)


def apery(gens):
    e = gens[0]
    dist = [float('inf')] * e
    dist[0] = 0
    queue = [(0, 0)]
    while queue:
        v, j = heappop(queue)
        if v != dist[j]:
            continue
        for g in gens[1:]:
            w, k = v + g, (j + g) % e
            if w < dist[k]:
                dist[k] = w
                heappush(queue, (w, k))
    require(all(x != float('inf') for x in dist), ('not a numerical semigroup', gens))
    return tuple(dist)


def power_step(w, gens):
    e = gens[0]
    return tuple(min(w[(j-g) % e] + g for g in gens) for j in range(e))


def profile(gens):
    e = gens[0]
    w = apery(gens)
    hs, rows = [], [w]
    for k in range(e+1):
        w1 = power_step(w, gens)
        diffs = [(v-u)//e for u,v in zip(w,w1)]
        require(all(v>=u and (v-u)%e==0 for u,v in zip(w,w1)), ('ideal inclusion',gens,k))
        # The difference counts the surviving monomial exponents by residue.
        hs.append(sum(diffs))
        rows.append(w1)
        if w1 == tuple(u+e for u in w):
            return k, hs, rows
        w = w1
    raise AssertionError(('not stabilized',gens))


def check(gens, expected_r):
    r, hs, rows = profile(gens)
    require(r == expected_r, (gens,r,expected_r))
    require(all(h < gens[0] for h in hs[:-1]) and hs[-1] == gens[0], ('Hilbert gate',gens,hs))
    return hs, rows


def main():
    hs, rs = check((4,7,17),3)
    ht, rt = check((4,21,51),2)
    print('Agent76 exact source Apéry-power rows:', rs, 'Hilbert:', hs)
    print('Agent76 exact target Apéry-power rows:', rt, 'Hilbert:', ht)
    # Three-generated complete-intersection family; include all D in [2,8]
    # satisfying coprimality, even parameters too, and the degree-tie case a=3,D=2.
    checked = 0
    for a in range(3,13):
        for b in range(2,13):
            e=a*b
            source=(e,e+1,2*e+a)
            hs, _ = check(source,e-1)
            require(hs[-2] < e, ('last source Hilbert deficit',a,b,hs))
            for d in range(2,9):
                if gcd(e,d)!=1:
                    continue
                target=(e,d*(e+1),d*(2*e+a))
                ht, _ = check(target,a+b-2)
                expected = [sum(i+j<=k for i in range(a) for j in range(b)) for k in range(a+b-1)]
                require(ht==expected, ('target Hilbert',a,b,d,ht,expected))
                checked+=1
    # Fixed target r=2 family, quadratic lift whenever e is odd.
    small=0
    for e in range(5,81,2):
        source=(e,e+1)+tuple(2*e+j for j in range(3,e))
        target=(e,)+tuple(2*g for g in source[1:])
        check(source,e-1)
        check(target,2)
        small+=1
    print('PASS:', checked, 'complete-intersection lifts;', small, 'fixed-target-r=2 lifts; exact min-plus rows and Hilbert functions')


if __name__=='__main__':
    main()
