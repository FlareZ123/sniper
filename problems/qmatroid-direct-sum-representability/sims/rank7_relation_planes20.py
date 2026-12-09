#!/usr/bin/env python3
"""Exact F5/F125 replay of the rank-seven common-kernel relation-plane theorem."""
from collections import Counter
from itertools import combinations, product

q = 5
Z = (0, 0, 0)
O = (1, 0, 0)
E = list(product(range(q), repeat=3))


def add(a, b):
    return tuple((x+y) % q for x, y in zip(a, b))


def neg(a):
    return tuple(-x % q for x in a)


def sub(a, b):
    return add(a, neg(b))


def mul(a, b):
    c = [0]*5
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] = (c[i+j]+x*y) % q
    # z^3+z^2+1=0; the polynomial has no F5 root.
    for k in (4, 3):
        c[k-1] = (c[k-1]-c[k]) % q
        c[k-3] = (c[k-3]-c[k]) % q
    return tuple(c[:3])


def power(a, n):
    out = O
    while n:
        if n & 1:
            out = mul(out, a)
        a = mul(a, a)
        n >>= 1
    return out


def inv(a):
    assert a != Z
    return power(a, q**3-2)


def div(a, b):
    return mul(a, inv(b))


def trace(a):
    t = add(add(a, power(a, q)), power(a, q*q))
    assert t[1:] == (0, 0)
    return t[0]


def normalize(x):
    k = pow(next(v for v in x if v), -1, q)
    return tuple(v*k % q for v in x)


def points(n):
    return sorted({normalize(x) for x in product(range(q), repeat=n) if any(x)})


def combine(a, b, x, y):
    return add(mul(a, (x, 0, 0)), mul(b, (y, 0, 0)))


def det3(a, b, c):
    return add(sub(mul(a[0], sub(mul(b[1], c[2]), mul(b[2], c[1]))),
                   mul(a[1], sub(mul(b[0], c[2]), mul(b[2], c[0])))),
               mul(a[2], sub(mul(b[0], c[1]), mul(b[1], c[0]))))


def split_cubic(c, r, lam):
    rr = [r, power(r, q), power(r, q*q)]
    v = mul((c, 0, 0), mul(lam[0], mul(lam[1], lam[2])))
    for i in range(3):
        v = add(v, mul(rr[i], mul(mul(lam[(i+1)%3], lam[(i+1)%3]), lam[(i+2)%3])))
    return v


def split_base_points(c, r):
    # Use coordinates (z_0,z_1,t), with z_2=-z_0-z_1.
    p = (c*pow(3,-1,q) % q, 0, 0)
    rr = [r, power(r, q), power(r, q*q)]
    inf = [(Z, O, Z), (O, Z, Z), (O, neg(O), Z)]
    roots = []
    for lam in [(O, v, neg(add(O,v))) for v in E]+[(Z, O, neg(O))]:
        if split_cubic(c, r, lam) != Z:
            continue
        roots.append(lam)
    assert len(roots) == 3
    aff = []
    for lam in roots:
        if r == Z:
            assert c != 0 and lam.count(Z) == 1
            z = [neg(p)]*3
            i = lam.index(Z)
            z[i] = add(z[i], (c, 0, 0))
        else:
            assert Z not in lam
            z = [neg(add(p, mul(rr[i], div(lam[(i+1)%3], lam[i])))) for i in range(3)]
        assert add(add(z[0],z[1]),z[2]) == Z
        # Check the literal rank-drop equations in eigen-coordinates.
        for i in range(3):
            assert add(mul(add(z[i],p),lam[i]),mul(rr[i],lam[(i+1)%3])) == Z
        aff.append((z[0],z[1],O))
    assert len(set(aff)) == 3
    allp = inf+aff
    return sum(det3(*t)==Z for t in combinations(allp,3))


def main():
    assert all((a**3+a*a+1)%q for a in range(q))
    tracezero = sorted({normalize(x) for x in E if x != Z and trace(x)==0})
    assert len(tracezero) == 6
    d0, d1 = tracezero[:2]
    assert len({combine(d0,d1,x,y) for x,y in product(range(q),repeat=2)})==q*q
    h = [x for x in points(4) if all((x[0]+trace(mul(x[1:],power(l,q-1))))%q for l in tracezero)]
    assert len(h) == 40
    seen = set(); orbits = Counter(); geometry = Counter(); mass = Counter(); count = 0
    Fbasis = [O, (0,1,0), (0,0,1)]
    P2 = points(3); P3 = points(4)
    for c,*rl in h:
        r = tuple(rl)
        p = (c*pow(3,-1,q) % q,0,0)
        o = {normalize((c,)+power(r,q**i)) for i in range(3)}
        assert o <= set(h)
        if not o & seen:
            orbits[len(o)] += 1
            seen |= o
        typ = split_base_points(c,r)
        assert typ == (4 if r==Z else 1)
        geometry[typ]+=1
        # Independent literal matrix test: each projective R(z,t)^* is injective,
        # and its annihilator is a unique point of P^3(F5).
        fibers = Counter()
        for x,y,t in P2:
            z = combine(d0,d1,x,y)
            cols=[]
            for b in Fbasis:
                val = add(mul(z,b),mul((t,0,0),add(mul(p,b),mul(r,power(b,q)))))
                cols.append(val+((t*trace(b))%q,))
            kernels=[v for v in P3 if all(sum(a*b for a,b in zip(v,col))%q==0 for col in cols)]
            assert len(kernels)==1
            fibers[kernels[0]]+=1
            count+=1
        assert Counter(fibers.values())==Counter({1:25,6:1})
        mass[len(fibers)]+=1
    assert seen==set(h) and orbits==Counter({1:4,3:12})
    assert geometry==Counter({1:39,4:1}) and mass==Counter({26:40})
    print('admissible projective parameters:',len(h))
    print('Frobenius orbit sizes -> number:',dict(sorted(orbits.items())))
    print('geometric contracted lines -> parameters:',dict(sorted(geometry.items())))
    print('rational cubic surface point counts -> parameters:',dict(mass))
    print('literal projective matrix tests:',count)

if __name__=='__main__':
    main()
