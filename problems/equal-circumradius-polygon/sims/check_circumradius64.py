"""Exact rational regression checks for the four-triangle sliding gadget."""
from fractions import Fraction as Q
from random import Random
from math import ceil

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def mul(s,a): return tuple(s*x for x in a)
def rot(a): return (-a[1],a[0])
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def sq(a): return dot(a,a)
def det(a,b): return a[0]*b[1]-a[1]*b[0]
def area2(t): a,b,c=t; return det(sub(b,a),sub(c,a))
def radius2(t):
    a,b,c=t; p,q=sub(b,a),sub(c,a)
    return sq(p)*sq(q)*sq(sub(p,q))/(4*det(p,q)**2)
def circumcenter(t):
    a,b,c=t; p,q=sub(b,a),sub(c,a); k=2*det(p,q)
    return add(a,mul(1/k,sub(mul(sq(q),rot(p)),mul(sq(p),rot(q)))))
def slide(o,b,c,u):
    return mul(Q(1,2),add(add(b,c),mul(u,rot(sub(mul(2,o),add(b,c))))))
def inside(b,c,x):
    p,q=sub(c,b),sub(x,b); assert det(p,q)==0
    return 0<dot(p,q)<sq(p)

def check(t,u):
    a,b,c=t; o=circumcenter(t)
    assert sq(sub(o,a))==sq(sub(o,b))==sq(sub(o,c))==radius2(t)
    d,e,f=slide(o,b,c,u),slide(o,c,a,u),slide(o,a,b,u)
    assert inside(b,c,d) and inside(c,a,e) and inside(a,b,f)
    parts=[(a,f,e),(b,d,f),(c,e,d),(d,e,f)]
    assert all(area2(s)*area2(t)>0 for s in parts)
    assert sum(area2(s) for s in parts)==area2(t)
    want=radius2(t)*(1+u*u)/4
    assert all(radius2(s)==want for s in parts)

rng=Random(519585)
checks=0
for _ in range(5000):
    t=tuple((Q(rng.randint(-100,100)),Q(rng.randint(-100,100))) for _ in range(3))
    if not area2(t): continue
    a,b,c=t; o=circumcenter(t)
    bounds=[]
    for p,q in ((a,b),(b,c),(c,a)):
        v=sub(q,p); w=rot(sub(mul(2,o),add(p,q)))
        d=dot(v,w)
        if d: bounds.append(abs(sq(v)/(2*d)))
    u0=min([Q(1)]+bounds)
    for u in (Q(0),u0,-u0,u0*Q(7,13)):
        check(t,u); checks+=1
print(f'{checks} exact rational four-triangle configurations passed')
