#!/usr/bin/env python3
"""Exact CF flower colouring and fold counts. No numerical optimizer."""
from collections import deque
from math import gcd
import argparse

def rho(p):
    x,y=p;return -y,x+y

def rot(p,k):
    for _ in range(k%6):p=rho(p)
    return p

def reflect(p):return p[1],p[0]

def inside3(p,poly):
    # p represents three times a face barycenter; lattice polygon vertices unscaled.
    cross=[]
    for (x,y),(u,v) in zip(poly,poly[1:]+poly[:1]):
        cross.append((u-x)*(p[1]-3*y)-(v-y)*(p[0]-3*x))
    return min(cross)>=0 or max(cross)<=0

def flower(a,b):
    """List of lattice polygons, with alternating colours; all remaining caps white."""
    assert 0<a<=b and gcd(a,b)==1
    polygons=[];parity=1;flip=False
    def transform(p):return reflect(p) if flip else p
    while True:
        X=[(a,b),(a-b,b),(2*a-b,b-a),(a,b-a)]
        for k in range(6):
            polygons.append((tuple(transform(rot(p,k)) for p in X),parity))
        if a==b:
            assert a==1
            for k in range(6):
                polygons.append((tuple(transform(p) for p in ((0,0),rot((1,0),k),rot((1,0),k+1))),k%2))
            break
        if b-a<a:
            a,b=b-a,a;flip=not flip
        else:a,b=a,b-a
        parity=1-parity
    return polygons

def fold_formula(a,b):
    f=3
    while True:
        f+=2*(a+b)
        if a==b:assert a==1;return f
        a,b=sorted((a,b-a))

def check(a,b):
    N=a*a+a*b+b*b;det=3*N
    u=(2*a+b,b-a);v=(a-b,a+2*b)
    assert u[0]*v[1]-u[1]*v[0]==det
    def key(x,y):return ((v[1]*x-v[0]*y)%det,(-u[1]*x+u[0]*y)%det)
    reps={key(0,0):(0,0)};queue=deque([(0,0)])
    while queue:
        x,y=queue.popleft()
        for p in ((x+1,y),(x,y+1)):
            k=key(*p)
            if k not in reps:reps[k]=p;queue.append(p)
    assert len(reps)==det
    poly=flower(a,b)
    H=tuple(rot((a,b),k) for k in range(6))
    def literal_color(x,y,t):
        p=(3*x+1+t,3*y+1+t)
        m=(v[1]*p[0]-v[0]*p[1])//(3*det)
        n=(-u[1]*p[0]+u[0]*p[1])//(3*det)
        found=[]
        for i in range(m-1,m+3):
            for j in range(n-1,n+3):
                q=(p[0]-3*(i*u[0]+j*v[0]),p[1]-3*(i*u[1]+j*v[1]))
                if inside3(q,H):
                    cs=[c for X,c in poly if inside3(q,X)]
                    assert len(cs)<=1,(a,b,q,cs)
                    found.append(cs[0] if cs else 0)
        assert found and len(set(found))==1,(a,b,p,found)
        return found[0]
    c={(k,t):literal_color(*p,t) for k,p in reps.items() for t in (0,1)}
    def f(x,y,t):return c[key(x,y),t]
    for x,y in reps.values():
        for t in (0,1):
            assert f(x,y,t)==f(-x-y-1-t,x,t),(a,b,x,y,t)
        z=f(x,y,0)+f(x-1,y,0)+f(x,y-1,0)+f(x-1,y-1,1)+f(x-1,y,1)+f(x,y-1,1)
        assert z in (0,3,6),(a,b,x,y,z)
        if key(-x-y,x)==key(x,y):assert z==3,(a,b,x,y)
    assert sum(c.values())==det
    e=0
    for x,y in reps.values():
        e+=sum(f(x,y,0)!=f(i,j,1) for i,j in ((x,y),(x-1,y),(x,y-1)))
    assert e%3==0
    assert e//3==fold_formula(a,b),(a,b,e//3,fold_formula(a,b))
    return e//3

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-b',type=int,default=10);args=p.parse_args()
    count=0
    for b in range(1,args.max_b+1):
        for a in range(1,b+1):
            if gcd(a,b)==1:check(a,b);count+=1
    print('PASS:',count,'primitive parameters through b =',args.max_b)
