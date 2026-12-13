#!/usr/bin/env python3
"""Exact finite model of C3*C3 / ((derived)' derived^3).
Coordinates in F3[X,Y]/(X^2,Y^3) e1 and F3[X,Y]/(X^3,Y^2) e2.
No external group library needed. Checks all 8 ideal quotients.
"""
from itertools import product
from collections import deque

P=3
BASIS=[[(i,j) for i in range(2) for j in range(3)],
       [(i,j) for i in range(3) for j in range(2)]]
ZERO=(0,)*12
E1=(1,)+(0,)*11
E2=(0,)*6+(1,)+(0,)*5
I=(ZERO,0,0)

def add(a,b): return tuple((x+y)%3 for x,y in zip(a,b))
def scale(a,k): return tuple((k*x)%3 for x in a)
def shift(a,x,y):
    out=[0]*12
    for s,bs in enumerate(BASIS):
        for k,(i,j) in enumerate(bs):
            v=(i+x,j+y)
            if v in bs: out[s*6+bs.index(v)]=a[s*6+k]
    return tuple(out)

def act(a,x,y):
    # (1+X)^x (1+Y)^y, x,y=0,1,2
    from math import comb
    out=ZERO
    for i in range(x+1):
        for j in range(y+1):
            out=add(out,scale(shift(a,i,j),comb(x,i)*comb(y,j)))
    return out

def mul(g,h):
    v,x,y=g; w,u,t=h
    return add(v,act(w,x,y)),(x+u)%3,(y+t)%3

def inv(g):
    v,x,y=g; u,t=(-x)%3,(-y)%3
    return scale(act(v,u,t),-1),u,t

def cube(g): return mul(mul(g,g),g)
def comm(g,h): return mul(mul(mul(inv(g),inv(h)),g),h)
def pow_(g,n):
    a=I
    for _ in range(n): a=mul(a,g)
    return a

def span(basis):
    s={ZERO}
    for b in basis: s={add(v,scale(b,k)) for v in s for k in range(3)}
    return s

x=(E1,1,0); y=(E2,0,1)
assert cube(x)==cube(y)==I
c0=add(shift(E2,1,0),scale(shift(E1,0,1),-1))
cX=shift(c0,1,0); cY=shift(c0,0,1); cXY=shift(c0,1,1)
D=span([c0,cX,cY,cXY]); assert len(D)==81
assert comm(x,y)[0] in D
# Generate whole group by right multiplying generators.
seen={I}; q=deque([I])
while q:
    g=q.popleft()
    for h in (x,y):
        gh=mul(g,h)
        if gh not in seen: seen.add(gh); q.append(gh)
assert len(seen)==729
assert {v for v,a,b in seen if (a,b)==(0,0)}==D
assert all(cube(g)[0] in D and cube(g)[1:]==(0,0) for g in seen)
for r,t in product(range(3),repeat=2):
    z=mul(pow_(x,r),pow_(y,t))
    leading=add(scale(cX,r*r*t),scale(cY,-r*t*t))
    assert cube(z)[0] in {add(leading,scale(cXY,k)) for k in range(3)}
    for d in D:
        g=mul(z,(d,0,0))
        diff=add(cube(g)[0],scale(cube(z)[0],-1))
        assert diff==scale(shift(d,1,1),2*r*t)

ideals=[('zero',[]),('socle',[cXY])]
for a,b in [(1,0),(0,1),(1,1),(1,2)]:
    ideals.append((f'line({a},{b})',[cXY,add(scale(cX,a),scale(cY,b))]))
ideals += [('maximal',[cX,cY,cXY]),('whole',[c0,cX,cY,cXY])]
print('ideal,order,root_count,allowed_lines,nonclosed,minimal')
for name,basis in ideals:
    K=span(basis)
    assert all(shift(d,i,j) in K for d in K for i,j in [(1,0),(0,1)])
    count=0; allowed=[]
    for r,t in [(1,0),(0,1),(1,1),(1,2)]:
        roots={g for g in seen if g[1:]==(r,t) and cube(g)[0] in K}
        assert len(roots) in (0,len(D)), 'mixed eligibility in a single coset'
        if roots: allowed.append((r,t))
    root_count=sum(cube(g)[0] in K for g in seen)//len(K)
    assert root_count==(len(D)//len(K))*(1+2*len(allowed))
    # All proper max subgroups have either all roots or exactly D.
    minimal=2<=len(allowed)<4
    print(name,len(seen)//len(K),root_count,len(allowed),len(allowed)<4,minimal,sep=',')
