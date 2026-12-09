"""Exact rational helpers for the bounded-knot thin-worm theorem (A98).

Run with Python 3 (stdlib only). Polygon inequalities are A*x+B*y <= C;
the polygon must be compact. This checks specified rational PL graphs and
the sparse-rounding construction, not the quantified universality formula.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import isqrt
from random import Random

def energy(nodes):
    assert nodes[0] == (0, 0) and nodes[-1] == (1, 0)
    assert all(x < u for (x, y), (u, v) in zip(nodes, nodes[1:]))
    return sum(((v-y)**2/(u-x) for (x, y), (u, v)
                in zip(nodes, nodes[1:])), Q(0))

def value(nodes, t):
    for (x, y), (u, v) in zip(nodes, nodes[1:]):
        if x <= t <= u:
            return y + (v-y)*(t-x)/(u-x)
    raise ValueError("outside graph domain")

def sparse_round(nodes, m):
    """Preserve <=16 interior knots; exact rational grid and unit energy."""
    q = isqrt(m)
    assert q*q == m and m >= 64 and m % 2 == 0
    assert len(nodes) <= 18 and energy(nodes) <= 1
    r = len(nodes)-1
    lam = Q(m-17, m)*Q(q-5, q)
    out = [(Q(int((m-r)*x)+i, m), Q(round(m*lam*y), m))
           for i, (x, y) in enumerate(nodes)]
    assert len(out) == len(nodes)
    assert all(abs(x-u) <= Q(17,m)
               for (x,y),(u,v) in zip(nodes,out))
    assert all((v[0]-u[0]) >= Q(m-17,m)*(b[0]-a[0])
               for a,b,u,v in zip(nodes,nodes[1:],out,out[1:]))
    assert energy(out) <= 1
    assert all(abs(y) <= Q(1,2) for x,y in out)
    # Both functions are linear between successive knots in their union.
    knots = {x for x,y in nodes} | {x for x,y in out}
    assert max(abs(value(nodes,t)-value(out,t)) for t in knots) <= Q(8,q)
    return out

def det3(a,b,c):
    return (a[0]*(b[1]*c[2]-b[2]*c[1])
            -a[1]*(b[0]*c[2]-b[2]*c[0])
            +a[2]*(b[0]*c[1]-b[1]*c[0]))

def solve3(rows):
    a,b,c = [list(row[:3]) for row in rows]
    rhs = [row[3] for row in rows]
    D = det3(a,b,c)
    if D == 0:
        return None
    sol = []
    for k in range(3):
        mat = [a[:],b[:],c[:]]
        for i in range(3):
            mat[i][k] = rhs[i]
        sol.append(det3(*mat)/D)
    return tuple(sol)

def placement(facets, nodes, sigma, tau):
    """Find exact (horizontal shift, shear, vertical shift), or None.

    Both endpoints are among nodes. If nonempty, their constraints make
    the placement polytope bounded. A vertex has three independent active
    inequalities, including when its dimension is <3.
    """
    assert sigma in (-1,1) and tau in (-1,1)
    assert nodes[0] == (0,0) and nodes[-1] == (1,0)
    rows = [(Q(A), Q(B)*x, Q(B), Q(C)-Q(A)*sigma*x-Q(B)*tau*y)
            for x,y in nodes for A,B,C in facets]
    for tri in combinations(rows,3):
        sol = solve3(tri)
        if sol is not None and all(sum(a*b for a,b in zip(row[:3],sol))
                                   <= row[3] for row in rows):
            return sol
    return None

def cover_graph(facets,nodes):
    for sigma,tau in product((-1,1), repeat=2):
        p = placement(facets,nodes,sigma,tau)
        if p is not None:
            return sigma,tau,p
    return None

def rectangle(width,height):
    return [(1,0,width),(-1,0,0),(0,1,height),(0,-1,0)]

def test():
    rng = Random(98)
    tent = [(Q(0),Q(0)),(Q(1,2),Q(1,2)),(Q(1),Q(0))]
    assert energy(tent) == 1
    assert cover_graph(rectangle(1,Q(1,2)),tent) is not None
    assert cover_graph(rectangle(1,Q(49,100)),tent) is None
    assert cover_graph(rectangle(Q(99,100),1),tent) is None
    # Lower-dimensional feasible placement polytope: the first rectangle
    # has width exactly 1, forcing the horizontal shift.
    cases=0
    for _ in range(96):
        k=rng.randrange(17)
        times=[Q(0)]+[Q(j,2003) for j in sorted(rng.sample(range(1,2003),k))]+[Q(1)]
        ys=[Q(0)]+[Q(rng.randrange(-50,51),100) for _ in range(k)]+[Q(0)]
        nodes=list(zip(times,ys))
        while energy(nodes)>1:
            nodes=[(x,y/2) for x,y in nodes]
        for m in (64,100,256,1024):
            sparse_round(nodes,m)
            cases+=1
    for j in range(1,8):
        f=[(Q(0),Q(0)),(Q(1,2),Q(j,16)),(Q(1),Q(0))]
        assert energy(f)<=1
        assert cover_graph(rectangle(1,Q(j,16)),f) is not None
        assert cover_graph(rectangle(1,Q(j,16)-Q(1,100)),f) is None
    print(f"PASS {cases} exact sparse-rounding tests; 17 rational placement tests")

if __name__ == "__main__":
    test()
