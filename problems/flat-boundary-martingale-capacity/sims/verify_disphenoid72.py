from fractions import Fraction

verts = [
    (1, 2, 3),
    (1, -2, -3),
    (-1, 2, -3),
    (-1, -2, 3),
]
faces = [(0,1,2), (0,1,3), (0,2,3), (1,2,3)]

def sub(x, y): return tuple(a-b for a,b in zip(x,y))
def dot(x, y): return sum(a*b for a,b in zip(x,y))
def cross(x, y):
    return (x[1]*y[2]-x[2]*y[1],
            x[2]*y[0]-x[0]*y[2],
            x[0]*y[1]-x[1]*y[0])
def det3(a,b,c): return dot(a,cross(b,c))

assert tuple(sum(v[k] for v in verts) for k in range(3)) == (0,0,0)
assert not any(tuple(-x for x in v) in verts for v in verts)

areas_squared=[]
plane_distances_squared=[]
for ids in faces:
    a,b,c=(verts[i] for i in ids)
    ab,ac=sub(b,a),sub(c,a)
    normal=cross(ab,ac)
    norm2=dot(normal,normal)
    offset=dot(normal,a)
    side_squares=sorted(dot(sub(x,y),sub(x,y)) for x,y in ((a,b),(a,c),(b,c)))
    assert side_squares == [20,40,52], (ids,side_squares)
    areas_squared.append(Fraction(norm2,4))
    plane_distances_squared.append(Fraction(offset*offset,norm2))

assert areas_squared == [Fraction(196)]*4, areas_squared
assert plane_distances_squared == [Fraction(36,49)]*4, plane_distances_squared

det=abs(det3(sub(verts[1],verts[0]),sub(verts[2],verts[0]),sub(verts[3],verts[0])))
assert det == 96, det
volume=Fraction(det,6)
surface_area=4*14
capacity=volume/surface_area
assert volume == 16 and surface_area == 56 and capacity == Fraction(2,7)
assert 3*capacity == Fraction(6,7)

print("PASS: four congruent faces, each with squared side lengths {20,40,52} and area 14")
print("PASS: centroid is the origin; no antipodal vertex pairing; every face plane has distance 6/7")
print("PASS: volume 16, surface area 56, inradius 6/7, capacity V/P=2/7")
