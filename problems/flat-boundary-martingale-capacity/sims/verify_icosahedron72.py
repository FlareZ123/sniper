from fractions import Fraction as Q
from itertools import combinations, product

class Q5:
    __slots__ = ("a", "b")
    def __init__(self, a=0, b=0):
        self.a, self.b = Q(a), Q(b)
    def __add__(self, other):
        other = as_q5(other)
        return Q5(self.a + other.a, self.b + other.b)
    __radd__ = __add__
    def __neg__(self): return Q5(-self.a, -self.b)
    def __sub__(self, other): return self + (-as_q5(other))
    def __rsub__(self, other): return as_q5(other) - self
    def __mul__(self, other):
        other = as_q5(other)
        return Q5(self.a*other.a + 5*self.b*other.b,
                  self.a*other.b + self.b*other.a)
    __rmul__ = __mul__
    def __eq__(self, other):
        other = as_q5(other)
        return self.a == other.a and self.b == other.b
    def sign(self):
        a, b = self.a, self.b
        if b == 0: return (a > 0) - (a < 0)
        if a == 0: return (b > 0) - (b < 0)
        if a > 0 and b > 0: return 1
        if a < 0 and b < 0: return -1
        cmp = a*a - 5*b*b
        if a > 0 and b < 0: return (cmp > 0) - (cmp < 0)
        if a < 0 and b > 0: return -((cmp > 0) - (cmp < 0))
        raise AssertionError
    def __repr__(self): return f"({self.a})+({self.b})sqrt5"

def as_q5(x): return x if isinstance(x, Q5) else Q5(x)
def dot(x,y): return sum((a*b for a,b in zip(x,y)), Q5())
def sub(x,y): return tuple(a-b for a,b in zip(x,y))
def cross(x,y):
    return (x[1]*y[2]-x[2]*y[1],
            x[2]*y[0]-x[0]*y[2],
            x[0]*y[1]-x[1]*y[0])

phi = Q5(Q(1,2), Q(1,2))
verts=[]
for s,t in product((-1,1), repeat=2):
    verts.append((Q5(0), Q5(s), t*phi))
    verts.append((Q5(s), t*phi, Q5(0)))
    verts.append((t*phi, Q5(0), Q5(s)))
assert len(set(tuple((x.a,x.b) for x in v) for v in verts)) == 12

# Central symmetry and common circumradius.
for v in verts:
    assert tuple(-x for x in v) in verts
r2 = Q5(Q(7,6), Q(1,2))  # (7+3 sqrt(5))/6
for v in verts:
    assert dot(v,v) == 1 + phi*phi

faces=[]
for ids in combinations(range(12),3):
    a,b,c=(verts[i] for i in ids)
    if not all(dot(sub(x,y),sub(x,y)) == 4 for x,y in ((a,b),(a,c),(b,c))):
        continue
    normal=cross(sub(b,a),sub(c,a))
    norm2=dot(normal,normal)
    if norm2 == 0: continue
    offset=dot(normal,a)
    signs=[(dot(normal,v)-offset).sign() for v in verts]
    if all(s <= 0 for s in signs) or all(s >= 0 for s in signs):
        on_plane=sum(s == 0 for s in signs)
        assert on_plane == 3, (ids,on_plane)
        assert offset*offset == r2*norm2, (ids,offset*offset,r2*norm2)
        faces.append(ids)

assert len(faces) == 20, len(faces)
incidence=[sum(i in f for f in faces) for i in range(12)]
assert incidence == [5]*12, incidence
edge_incidence={}
for f in faces:
    for i,j in combinations(f,2):
        e=tuple(sorted((i,j)))
        edge_incidence[e]=edge_incidence.get(e,0)+1
assert len(edge_incidence)==30, len(edge_incidence)
assert set(edge_incidence.values()) == {2}, edge_incidence

# Every face is equilateral with area sqrt(3), so P=20 sqrt(3).
# The common face distance is r=sqrt((7+3 sqrt(5))/6), and V=rP/3.
print("PASS: 12 antipodal vertices; 20 supporting equilateral facets; 30 edges, each in exactly two facets")
print("PASS: each vertex lies in 5 facets; each facet plane has distance^2 (7+3 sqrt(5))/6")
print("Exact values: r^2=(7+3 sqrt(5))/6; P=20 sqrt(3); V=20*r*sqrt(3)/3")
print("Capacity: V/P=r/3=(3+sqrt(5))/(6*sqrt(3))")
