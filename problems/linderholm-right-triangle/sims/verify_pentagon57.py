"""Exact certificate: all enclosing right triangles have area > 403/200 area(P).
Run with Python 3; no dependencies, numerical optimization, or tolerance.
"""
from fractions import Fraction as F

P = [(0, 0), (40, 0), (42, 32), (26, 34), (-3, 32)]
ratio = F(403, 200)
S = F(sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(P,P[1:]+P[:1])), 2)
assert S == 1405
for i,p in enumerate(P):
    q = P[(i+1)%5]
    for k,r in enumerate(P):
        if k not in (i,(i+1)%5):
            assert (q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0]) > 0

# (rotation j, t-left*256, t-right*256, A vertex, B vertex,
#  W edge start, W edge interpolation fraction numerator /32)
CERT = [
 (0,-256,3,4,0,2,0), (0,3,26,4,1,2,0),
 (0,26,140,0,1,2,0), (0,140,256,0,1,2,29),
 (1,-256,-188,0,1,3,10), (1,-188,-143,0,1,3,17),
 (1,-143,-29,0,1,3,30), (1,-29,-13,0,1,4,0),
 (1,-13,48,0,2,4,0), (1,48,256,1,2,3,27),
 (2,-256,-23,1,2,0,0), (2,-23,-15,1,3,0,0),
 (2,-15,18,2,3,0,0), (2,18,205,2,4,0,0),
 (2,205,256,2,4,0,7), (3,-256,-77,2,4,0,25),
 (3,-77,19,3,4,1,0), (3,19,60,4,4,1,0),
 (3,60,256,4,0,0,31),
]
T = ratio*S/2
for j in range(4):
    cursor = -256
    for jj,ll,rr,ai,bi,i,k in CERT:
        if jj != j: continue
        assert cursor == ll < rr <= 256
        assert 0 <= ai < 5 and 0 <= bi < 5 and 0 <= i < 5 and 0 <= k <= 32
        l,r = F(ll,256),F(rr,256)
        A,B = P[ai],P[bi]
        W = tuple(F((32-k)*x+k*y,32) for x,y in zip(P[i],P[(i+1)%5]))
        x0,x1 = W[0]-A[0],W[1]-A[1]
        y0,y1 = W[1]-B[1],B[0]-W[0]
        assert min(x0+x1*l,x0+x1*r,y0+y1*l,y0+y1*r) >= 0
        a,b,c = x1*y1-T,x0*y1+x1*y0,x0*y0-T
        assert min(a*l*l+b*l+c,a*r*r+b*r+c) > 0
        if a > 0 and 2*a*l < -b < 2*a*r:
            assert 4*a*c > b*b
        cursor = rr
    assert cursor == 256
    P = [(y,-x) for x,y in P]
print('PASS: 19 exact orientation intervals, strict area ratio > 403/200')
