"""Exact rational diagnostics; no finite test is a proof premise."""
from fractions import Fraction as F
from math import comb
from random import Random
from itertools import combinations

def mul(p, q):
    z = [F(0)] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            z[i + j] += a * b
    return z

def sub(p, q):
    return [((p[i] if i < len(p) else 0) - (q[i] if i < len(q) else 0))
            for i in range(max(len(p), len(q)))]

def bern(p):
    n = len(p) - 1
    return [sum((p[i] * F(comb(k, i), comb(n, i)) for i in range(k + 1)), F(0))
            for k in range(n + 1)]

def compose_linear(p, a, b):
    z = [F(0)] * len(p)
    for j, c in enumerate(p):
        for i in range(j + 1):
            z[i] += c * comb(j, i) * a ** (j - i) * b ** i
    return z

r = [F(0), F(12, 11), -F(16, 33), F(16, 297)]
q = [1, F(3, 4)]
assert bern(sub(mul(r, q), [0, 1])) == [0, F(1,44), F(10,99), F(17,108), F(46,297)]
p = sub(mul(sub([F(1, 3)], r), q), [0, -F(2, 3)])
assert bern(p) == [F(1,3), F(51,176), F(151,792), F(49,432), F(113,1188)]
p = sub([F(7, 20)], mul(sub([1], compose_linear(r, 1, -F(1))), [1, -1, F(1,2)]))
assert bern(compose_linear(p, 0, F(1,4))) == [F(59,5940), F(19,1485), F(1363,95040), F(13,880), F(5,352), F(89,7040)]
assert F(143,560) > F(1719,2719)**3
assert F(209,512)*F(17,27) > F(143,560)

def prod(xs):
    p = F(1)
    for x in xs:
        p *= x
    return p

def leaf_data(rows):
    c = [1-x-y-z for x,y,z in rows]
    P = prod(1-x-z for x,y,z in rows)
    Q = prod(1-y-z for x,y,z in rows)
    R = prod(c)
    M = sum((x*y*prod(c[:i]+c[i+1:]) for i,(x,y,z) in enumerate(rows)), F(0))
    assert 0 <= M <= min(P-R,Q-R)
    return P,Q,R,M

def lower(rows, u, v, g):
    P,Q,R,M = leaf_data(rows)
    return 1-(1-u)*P-(1-v)*Q+(1-u-v+g)*R+max(0,1-u-v)*M

def covers(lists, s):
    universe = sorted(set().union(*lists))
    terms = []
    for k in range(len(lists)+1):
        for C in combinations(universe,k):
            t = frozenset(C)
            if all(t & l for l in lists) and not any(q <= t for q in terms):
                terms.append(t)
    return terms, sum((F(1,s**len(t)) for t in terms),F(0))

rng = Random(181217)
for i in range(2500):
    u,v = F(rng.randrange(11),10), F(rng.randrange(11),10)
    g = u*v*F(rng.randrange(11),10)
    rows = []
    for j in range(1+i%5):
        a,b,c = sorted(rng.randrange(11) for _ in range(3))
        rows.append((F(a,10),F(b-a,10),F(c-b,10)))
    j = rng.randrange(len(rows)); row=rows[j]; t=F(rng.randrange(11),10)
    split = rows[:j]+[tuple(t*x for x in row),tuple((1-t)*x for x in row)]+rows[j+1:]
    assert lower(split,u,v,g) <= lower(rows,u,v,g)

for i in range(100):
    s=3
    while True:
        core = [frozenset(rng.sample(range(6),s)) for _ in range(3)]
        if not set.intersection(*(set(x) for x in core)):
            break
    union = set.union(*(set(x) for x in core))
    leaves = [frozenset(range(6,9)),frozenset(range(9,12))]
    palette=sorted(union.union(*leaves))
    B,C = [frozenset(rng.sample(palette,s)) for _ in range(2)]
    B0,C0=B&union,C&union
    trans,w=covers(core,s)
    _,v=covers(core+[B0],s)
    _,u=covers(core+[C0],s)
    _,r0=covers(core+[B0,C0],s)
    d=sum((F(1,s**len(t)) for t in trans if not(t&(B0|C0))),F(0))
    rows=[(F(len(L&B-C),s),F(len(L&C-B),s),F(len(L&B&C),s)) for L in leaves]
    P,Q,R,M=leaf_data(rows)
    predicted=w*(1-P-Q+R)+v*(P-R)+u*(Q-R)+r0*R+d*M
    _,actual=covers(core+leaves+[B,C],s)
    assert actual==predicted
print('PASS: 3 exact Bernstein identities, rational margin, 2500 rational splits, 100 literal transversal identities')
