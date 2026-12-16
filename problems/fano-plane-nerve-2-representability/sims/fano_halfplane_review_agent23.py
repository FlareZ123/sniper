"""Independent exact planar nerve verifier: no author inequality or certificate table used."""
from fractions import Fraction as Q
from itertools import combinations
from math import gcd

P = [(-2,-2), (-2,2), (-1,1), (-1,-1), (3,-2), (0,-1), (1,0)]
LINES = [(1,2,3),(1,4,5),(1,6,7),(2,4,6),(2,5,7),(3,4,7),(3,5,6)]

def value(h, p):
    a,b,c = h
    x,y = p
    return a*x+b*y+c

def inward(tri):
    out = []
    for i in range(3):
        (x,y),(u,v) = tri[i],tri[(i+1)%3]
        a,b = y-v,u-x
        c = -(a*x+b*y)
        q = value((a,b,c),tri[(i+2)%3])
        assert q != 0
        s = 1 if q > 0 else -1
        g = gcd(gcd(abs(a),abs(b)),abs(c))
        out.append((s*a//g,s*b//g,s*c//g))
    return out

def intersect(h,k):
    a,b,c = h
    d,e,f = k
    den = a*e-b*d
    if den:
        return Q(b*f-c*e,den),Q(c*d-a*f,den)
    return None

def vertices(H):
    V = set()
    for h,k in combinations(H,2):
        p = intersect(h,k)
        if p is not None and all(value(q,p)>=0 for q in H):
            V.add(p)
    return V

triangles = [inward([P[j-1] for j in L]) for L in LINES]
expected = set(LINES)
assert {tuple(i+1 for i,H in enumerate(triangles) if all(value(h,p)>=0 for h in H)) for p in P} == expected
seen = set()
max_vertices = 0
for T in combinations(range(1,8),3):
    H = [h for i in T for h in triangles[i-1]]
    V = vertices(H)
    if V:
        seen.add(T)
        max_vertices = max(max_vertices,len(V))
    assert bool(V) == (T in expected), (T,V)
assert seen == expected
# Strictly open rational enlargement. h(x,y)>-1/1000 for every side.
# Verify even the closed enlargement has no forbidden triple.
for T in combinations(range(1,8),3):
    H = [(1000*a,1000*b,1000*c+1) for i in T for a,b,c in triangles[i-1]]
    assert bool(vertices(H)) == (T in expected), T
    if T in expected:
        assert any(all(value(h,p)>0 for h in H) for p in P)
print('PASS: independently generated inequalities; all 35 closed triple feasibility tests; exactly 7 lines; every witness label exact at sample points; all 35 rational-enlarged closed feasibility tests and strict witnesses; max original allowed intersection vertex count', max_vertices)
print('independent inward sides:',triangles)
