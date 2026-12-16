"""Exact rational check of the seven-cell chart template, all small triangles.
Not needed for existence (a finite PL triangulation suffices), but certifies a
convenient universal Lipschitz bound for the rounding step.
"""
from fractions import Fraction as F
from itertools import combinations

def avg(points):
    n=len(points)
    return tuple(sum(p[j] for p in points)/n for j in range(3))

def unit(a): return tuple(F(int(i==a)) for i in range(3))

def e(a,b): return tuple(F(2,3) if i==a else F(1,3) if i==b else F(0) for i in range(3))

def core(a): return tuple(F(1,2) if i==a else F(1,4) for i in range(3))

def mid(a,b): return avg([e(a,b),core(a)])

def cross(p,q,r):
    return (q[1]-p[1])*(r[2]-p[2])-(q[2]-p[2])*(r[1]-p[1])

triangles=[tuple(core(a) for a in range(3))]
for a,b in combinations(range(3),2):
    for quad in [(e(a,b),e(b,a),mid(b,a),mid(a,b)),
                 (mid(a,b),mid(b,a),core(b),core(a))]:
        center=avg(quad)
        signs=[cross(quad[j],quad[(j+1)%4],quad[(j+2)%4]) for j in range(4)]
        assert all(x>0 for x in signs) or all(x<0 for x in signs)
        triangles.extend((quad[j],quad[(j+1)%4],center) for j in range(4))
for a in range(3):
    b,c=[i for i in range(3) if i!=a]
    path=[e(a,b),mid(a,b),core(a),mid(a,c),e(a,c)]
    triangles.extend((unit(a),path[j],path[j+1]) for j in range(4))

maxgrad=F(0); min_det=F(1); area=F(0)
for t in triangles:
    det=cross(*t)
    assert det
    min_det=min(min_det,abs(det));area+=abs(det)
    # barycentric lambda_i: cross(p_j,p_k,p) / det(p_j,p_k,p_i)
    for i in range(3):
        p,q=t[(i+1)%3],t[(i+2)%3]
        maxgrad=max(maxgrad,abs((q[1]-p[1])/det),abs((q[2]-p[2])/det))
assert area==1
print('triangles',len(triangles),'sum doubled area',area,'minimum doubled area',min_det,'max abs gradient',maxgrad)
