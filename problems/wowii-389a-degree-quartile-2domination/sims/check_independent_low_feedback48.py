#!/usr/bin/env python3
"""Exact arithmetic certificate for the independent-low feedback theorem.

No solver, float inequalities, or graph enumeration. The LP found dual constants
but is not used by this replay. Graph/probability arguments are in the manuscript.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import prod

p = F(37, 200)
t = 1-p
z = 1-2*p
D = 10**9
P = dict(zip(range(3, 7), (F(x,D) for x in
    [-54216552, -50342753, -42395897, -26961882])))
H = dict(zip(range(7, 31), (F(x,D) for x in
    [186097069,164420372,146240421,135727361,127001053,119760211,
     116381199,122330375,112264425,137616137,117575619,100240181,
     85294829,72448538,61436159,52018809,43983227,37140466,
     31324201,26388822,22207462,18670049,15681428,13159614])))

def allowed(d):
    if d <= 8: return (2,3)
    if d <= 13: return (2,)
    if d <= 15: return (1,2)
    if d <= 20: return (0,1)
    return (0,)

def low_cost(a):
    return t**a + a*p*t**(a-1)

def u(a):
    """Probability low neighbor gets at least two other high seeds."""
    return 1-t**(a-1)-(a-1)*p*t**(a-2)

def mass(d, aa):
    c = d-len(aa)
    assert c >= 0
    vv = tuple(map(u,aa))
    q0 = prod(vv)
    q1 = sum((1-v)*prod(vv[:i]+vv[i+1:]) for i,v in enumerate(vv))
    alpha,beta = q0+q1,q0
    if c == 0:
        # A vertex with no high neighbor cannot be matched in H.
        return t*alpha
    n0 = z*t**(c-1)
    n1 = p*t**(c-1)
    if c >= 2:
        n1 += z*(c-1)*p*t**(c-2)
    return alpha*n0+beta*n1

def departure(d, aa):
    return max(F(0), mass(d,aa)-H[min(d,30)]-sum(P[a] for a in aa))

def main():
    checks = 0
    min_slack = F(2)
    for d in range(7,31):
        for k in allowed(d):
            for aa in combinations_with_replacement(range(3,7), k):
                slack = H[d]+sum(P[a] for a in aa)-mass(d,aa)
                assert slack >= 0, (d,aa,slack)
                min_slack=min(min_slack,slack)
                checks += 1
    total=24*p+sum(map(low_cost,range(3,7)))+sum(a*P[a] for a in range(3,7))+sum(H.values())
    assert total < F(89793,10000)
    w30=p+H[30]
    assert all(low_cost(a)+a*P[a] >= w30 for a in range(3,7))
    assert all(p+H[d] >= w30 for d in range(7,31))
    assert 4*w30 < 1
    # Tail d>30 with no exposure is bounded by the monotone d=30 law.
    assert mass(30,()) <= H[30]
    assert total + F(2,100) < 9
    # Analytic local grouping lemmas use only these scalar inequalities.
    assert 0<z<t<1
    assert 3*p/z<1
    assert p/z+4*p/t>1
    assert 5*p/t>1
    assert all(0<u(a)<F(1,2) for a in range(3,7))
    print("PASS",checks,"profile inequalities; min slack =",min_slack)
    print("Exact normalized base =",total,"~",float(total))
    print("Available budget =",9-total,"~",float(9-total)); print("w30 =",w30)
    # Sample departure charges on profiles outside the unrestricted-credit class.
    examples = [(7,(3,)),(15,()),(16,(3,3)),(21,(6,)),(30,(6,6))]
    for d,aa in examples:
        print("Departure",d,aa,"=",departure(d,aa))

if __name__ == "__main__":
    main()
