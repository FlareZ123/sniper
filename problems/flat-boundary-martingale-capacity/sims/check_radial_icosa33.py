"""Independent exact supporting-facet check in Z[sqrt(5)].
Coordinates are doubled, so the intended edge length is four.
"""
from itertools import combinations, product

Z=(0,0)
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def neg(x): return (-x[0],-x[1])
def sub(x,y): return add(x,neg(y))
def mul(x,y): return (x[0]*y[0]+5*x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def sgn(x):
    a,b=x
    if not b: return (a>0)-(a<0)
    if not a: return (b>0)-(b<0)
    if a*b>0: return (a>0)-(a<0)
    return ((a*a>5*b*b)-(a*a<5*b*b))*((a>0)-(a<0))
def vsub(x,y): return tuple(sub(a,b) for a,b in zip(x,y))
def dot(x,y):
    t=Z
    for a,b in zip(x,y): t=add(t,mul(a,b))
    return t
def cross(x,y): return tuple(sub(mul(x[(i+1)%3],y[(i+2)%3]),mul(x[(i+2)%3],y[(i+1)%3])) for i in range(3))
V=[]
for i in range(3):
    for a,b in product((-1,1), repeat=2):
        x=[Z]*3
        x[(i+1)%3]=(2*a,0)
        x[(i+2)%3]=(b,b)
        V.append(tuple(x))
assert len(set(V))==12
assert all(tuple(neg(x) for x in v) in V for v in V)
F=[]
for tri in combinations(range(12),3):
    x,y,z=(V[i] for i in tri)
    N=cross(vsub(y,x),vsub(z,x))
    if N==(Z,Z,Z): continue
    c=dot(N,x)
    d=[sgn(sub(dot(N,v),c)) for v in V]
    if min(d)<0<max(d): continue
    assert d.count(0)==3 and c!=Z
    assert all(dot(vsub(V[i],V[j]),vsub(V[i],V[j]))==(16,0) for i,j in combinations(tri,2))
    assert dot(N,N)==(192,0)
    assert mul((3,0),mul(c,c))==mul((14,6),dot(N,N))
    F.append(tri)
assert len(F)==20
E={e for f in F for e in combinations(f,2)}
assert len(E)==30
assert all(sum(set(e)<=set(f) for f in F)==2 for e in E)
assert all(sum(i in f for f in F)==5 for i in range(12))
print('PASS: 220 triples, 20 equilateral supporting facets, 30 edges; all squared facet distances (14+6sqrt(5))/3 in doubled coordinates.')
