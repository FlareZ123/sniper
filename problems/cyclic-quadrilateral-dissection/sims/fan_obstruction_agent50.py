#!/usr/bin/env python3
"""Integer-only certificate of the pentagon oblique-fan obstruction."""
V=[(-7,3),(-6,1),(2,-7),(5,-8),(4,-1)]
sub=lambda a,b:(a[0]-b[0],a[1]-b[1])
dot=lambda a,b:a[0]*b[0]+a[1]*b[1]
cross=lambda a,b:a[0]*b[1]-a[1]*b[0]
J=lambda a:(-a[1],a[0])
E=[sub(V[(i+1)%5],V[i]) for i in range(5)]
for i in range(5):
    for j in range(5):
        if j not in (i,(i+1)%5):
            assert cross(E[i],sub(V[j],V[i]))>0
Z=[(dot(E[i-1],E[i]),cross(E[i-1],E[i])) for i in range(5)]
assert Z==[(-19,18),(24,8),(32,16),(-10,20),(39,73)]
for mask in range(1,31):
    a,b=1,0
    for j,(c,d) in enumerate(Z):
        if mask>>j&1:a,b=a*c-b*d,a*d+b*c
    assert b!=0,(mask,a,b)
A=[(*e,dot(v,J(e))) for v,e in zip(V,E)]
lo=[dot(v,e) for v,e in zip(V,E)]
hi=[b+dot(e,e) for b,e in zip(lo,E)]
rows=[A[0],A[3],tuple(-v for v in A[2]),tuple(-v for v in A[4])]
rhs=[hi[0],hi[3],-lo[2],-lo[4]]
weights=[730,189,657,130]
assert all(w>0 for w in weights)
assert [sum(w*a[j] for w,a in zip(weights,rows)) for j in range(3)]==[0,0,0]
assert sum(w*b for w,b in zip(weights,rhs))==-10220
print("Strict convexity, all 30 angle subsets and Farkas certificate verified.")
