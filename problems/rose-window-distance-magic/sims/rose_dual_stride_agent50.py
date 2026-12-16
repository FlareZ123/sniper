#!/usr/bin/env python3
"""Exact affine certificate of the dual-stride sparse seed; stdlib only."""
from math import gcd,lcm

def add(x,y):return (x[0]+y[0],x[1]+y[1])
def neg(x):return (-x[0],-x[1])
def labels(f,c):
    return [add(c,s) for a in f[:2] for s in (a,neg(a))]+[add(neg(c),s) for a in f[2:] for s in (a,neg(a))]
F=[[(12,0),(20,0),(12,8),(20,2)],
   [(-20,3),(12,5),(-12,-3),(-20,-5)],
   [(8,-3),(-32,-5),(0,-5),(0,3)],
   [(6,0),(10,0),(6,4),(10,18)],
   [(-10,-7),(6,11),(-6,7),(-10,-11)],
   [(4,7),(-16,-11),(0,-11),(0,-7)]]
CS=[[(6,2*i+1) for i in range(2)]+[(10,2*i+1) for i in range(9)],
    [(0,0)],
    [(-2*i-1,-7) for i in range(2)]+[(-2*i-1,-11) for i in range(8)]+[(0,0)],
    [(-20,-1)]+[(-12,-2*i-1) for i in range(4)],
    [(0,0)],
    [(2*i+1,-3) for i in range(4)]+[(2*i+1,5) for i in range(16)]+[(0,0)]]
def val(x,q):return x[0]*q+x[1]
def frames(u):
    a,b,c,d=u
    return [(2*a,2*b,2*c,2*d),(-a-b+c-d,a-b+c+d,-a-b-c+d,a-b-c-d),(-a+b-c+d,-a-b-c-d,a+b-c-d,-a+b+c-d)]
def oddpart(x):
    while x%2==0:x//=2
    return x
L=[x for f,cc in zip(F,CS) for c in cc for x in labels(f,c)]
assert list(map(len,CS))==[11,1,11,5,1,21]
assert len(L)==len(set(L))==400
assert set(L)==set(map(neg,L))
bad=set()
for i,(k,r) in enumerate(L):
    for l,s in L[:i]:
        if k!=l and (s-r)%(k-l)==0:bad.add((s-r)//(k-l))
assert max(bad)==33
assert (47,16) in L
assert all(k<=47 and val((k,r),35)<=47*35+16 for k,r in L)
assert all((k+r)%2 for k,r in L)
# The polynomial congruences and affine nondegeneracy are also checked directly.
for q in range(35,400,4):
    u=(6*q,10*q,6*q+4,10*q+1);v=(3*q,5*q,3*q+2,5*q+9)
    f=frames(u)+frames(v)
    assert f==[tuple(val(x,q) for x in row) for row in F]
    assert all(all(row) and len(set(map(abs,row)))==4 for row in f)
    assert max(map(abs,[x for row in f for x in row]))==32*q+5
    assert gcd(*u,*v)==1
    assert all((val(c,q)+row[0])%2 for row,cc in zip(f,CS) for c in cc)
    assert len({val(x,q) for x in L})==400
    assert max(val(x,q) for x in L)==47*q+16
    e=[sum(val(c,q)%4==2 for ix in [3*s+1,3*s+2] for c in CS[ix]) for s in range(2)]
    assert e==[5,10]
    su=sum(x*x for x in u);sv=sum(x*x for x in v)
    assert su%4==1 and sv%4==3 and (su+sv)%8==0
    z=10-3*(su+sv+su*su+sv*sv)
    assert z%4==0 and z//4%4==(3 if q%8==3 else 1)
    j=lcm(*(oddpart(gcd(*a)) for a in [(u[2],u[3]),(v[2],v[3]),(u[0]+u[1],u[0]-u[1]),(v[0]+v[1],v[0]-v[1])]))
    assert j==lcm(q,17 if q%17==5 else 1)
print("PASS: 400 distinct affine labels, exact sign symmetry, collision cutoff 33, moments and J")
