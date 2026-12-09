#!/usr/bin/env python3
"""Replay hard prime word for the order-784 affine group."""
from itertools import product
p=7
I=(1,0,0,1)
E=((0,0),I)
a=(0,1,6,3)
b=(1,5,1,6)
def mm(a,b):
    return tuple((a[2*i]*b[j]+a[2*i+1]*b[2+j])%p
                 for i in range(2) for j in range(2))
def mv(a,v):
    return ((a[0]*v[0]+a[1]*v[1])%p,(a[2]*v[0]+a[3]*v[1])%p)
def gm(x,y):
    u,h=x;v,k=y;z=mv(h,v)
    return (((u[0]+z[0])%p,(u[1]+z[1])%p),mm(h,k))
def word(xs):
    z=E
    for x in xs:
        z=gm(z,x)
    return z
a2=mm(a,a)
a4=mm(a2,a2)
Hs=(a,a2,a4,b)
H={word([((0,0),h) for h,e in zip(Hs,es) if e])[1]
   for es in product((0,1),repeat=4)}
assert len(H)==16 and all(mm(h,k) in H for h in H for k in H)
assert all((h[0]*h[3]-h[1]*h[2])%p==1 for h in H)
F=[]
for h in Hs:
    hv=mv(h,(1,0))
    t=mv(a,((hv[0]-1)%p,hv[1]))
    F.append([E,(t,h)])
B=[word(xs) for xs in product(*F)]
assert len({h for t,h in B})==16
assert all(t[0]==mv(h,(1,0))[1] for t,h in B)
A=[((0,j),I) for j in range(p)]
C=[((0,0),I),((5,3),a),((6,6),(1,4,3,6)),
   ((3,5),(6,0,0,6)),((3,2),(2,6,5,5)),((5,0),b),
   ((5,5),(6,2,6,1))]
products=[word(xs) for xs in product(A,*F,C)]
expected={(v,h) for v in product(range(p),repeat=2) for h in H}
assert len(products)==len(set(products))==len(expected)==784
assert set(products)==expected
print("Exact (7,2,2,2,2,7): 784 products PASS")
