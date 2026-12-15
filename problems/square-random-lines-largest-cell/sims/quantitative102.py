#!/usr/bin/env python3
"""Independent diagnostics for quantitative-extremes-agent102.md.
Exact rational zonotope/cap algebra, sampled (not certified) local-law inequalities.
Python standard library only. Fixed seed. No numerical claim substitutes for proof.
"""
from fractions import Fraction as Q
from math import log, sqrt, cos, sin, atan2, pi
from random import Random

def det(a,b):
    return a[0]*b[1]-a[1]*b[0]

def sub(a,b):
    return a[0]-b[0], a[1]-b[1]

def add(a,b):
    return a[0]+b[0], a[1]+b[1]

def poly_area(v):
    return sum(det(v[i], v[(i+1)%len(v)]) for i in range(len(v)))/2

def exact_zonotopes():
    for m in (1,2,3,4,5,8,13,16,31,64,127):
        # Z_* midpoint sums before the common 1/6 scaling.
        v=[(Q(1),Q(0)),(Q(0),Q(1))]
        for i in range(m):
            s=Q(2*i+1,2*m)
            v += [(Q(1,m),s/m),(s/m,Q(1,m))]
        v.sort(key=lambda a: a[1]/a[0] if a[0] else Q(10*m*m))
        expected=Q(61,12)-Q(1,3*m*m)
        by_pairs=sum(abs(det(a,b)) for i,a in enumerate(v) for b in v[i+1:])
        assert by_pairs==expected,(m,by_pairs,expected)
        p=(Q(0),Q(0)); vertices=[p]
        for e in v+[(-a,-b) for a,b in v]:
            p=add(p,e);vertices.append(p)
        assert p==(0,0)
        assert poly_area(vertices[:-1])==expected
    print("exact zonotope midpoint area: 11 cases; limit A=61/432")

def hull(points):
    p=sorted(set(points))
    def half(seq):
        h=[]
        for a in seq:
            while len(h)>=2 and det(sub(h[-1],h[-2]),sub(a,h[-1]))<=0:
                h.pop()
            h.append(a)
        return h
    return half(p)[:-1]+half(reversed(p))[:-1]

def arc_cap(rng):
    count=0
    for _ in range(250):
        p=hull([(Q(rng.randrange(-30,31)),Q(rng.randrange(-30,31))) for _ in range(30)])
        # Split an arbitrary convex boundary into disjoint directed arcs.
        if len(p)<3:
            continue
        indices=sorted(rng.sample(range(len(p)),rng.randint(3,len(p))))
        selected=[p[i] for i in indices]
        loss=Q(0);turn_total=0.
        for i,start in enumerate(indices):
            end=indices[(i+1)%len(indices)]
            if end<=start: end+=len(p)
            a=[p[j%len(p)] for j in range(start,end+1)]
            es=[sub(b,c) for c,b in zip(a,a[1:])]
            cap=poly_area(a)
            expanded=sum(det(e,f) for j,e in enumerate(es) for f in es[j+1:])/2
            assert cap==expanded and cap>=0,(a,cap,expanded)
            length=sum(sqrt(float(x*x+y*y)) for x,y in es)
            theta=sum(atan2(float(det(e,f)),float(e[0]*f[0]+e[1]*f[1]))%(2*pi)
                      for e,f in zip(es,es[1:]))
            assert float(cap)<=theta*length*length/4+1e-8
            loss+=cap;turn_total+=theta;count+=1
        assert loss==poly_area(p)-poly_area(selected)
        assert turn_total<=2*pi+1e-8
    print("exact arc-cap and disjoint area-loss algebra:",count,"arcs")

def simpson(f,a,b,n=128):
    if a==b:return 0.
    h=(b-a)/n
    return (h/3)*(f(a)+f(b)+4*sum(f(a+i*h) for i in range(1,n,2))
                  +2*sum(f(a+i*h) for i in range(2,n,2)))

def law(a,d):
    m=1+d*(a-1-log(a))
    j0=a*a/2-a*log(a)
    j1=a*a/2+1-a
    j=(1-d)*j0+d*j1
    # I=integral CDF(s)*(m-CDF(s)) ds by Fubini.
    base=m*a*a/2-a**3/3
    def integrand(u):
        s=a*pow(2.718281828459045,u)
        c=a+(1-d)*(1-a/s)+d*u
        return s*c*(m-c)
    # Geometric variable gives robust quadrature near a=0.
    I=base+simpson(integrand,0,-log(a),512)
    # Pointwise deficit integral: solve a(1-d)/s^2+d/s=1.
    zero=(d+sqrt(d*d+4*a*(1-d)))/2
    zero=max(a,min(1.,zero))
    Delta=(1-zero)-a*(1-d)*(1/zero-1)+d*log(zero)
    return m,j,I,Delta

def local(z):
    x,y=sorted(z)
    a,b,c,d=[law(*p) for p in (((1-y)/(1-x),x),
         (y/(1-x),x),(x/y,1-y),(x/(1-y),y))]
    ma,ja,ia,da=a;mb,jb,ib,db=b;mc,jc,ic,dc=c;md,jd,id_,dd=d
    N=ia+ib+ic+id_+ma*jb+mb*ja+mc*jd+md*jc+(ma+mb)*(mc+md)-(ja-jb)*(jc-jd)
    gap=.5*y*log(1/y)+.25*(1-x/y)**2
    for m,j,I,Delta in (a,b,c,d):
        assert m>=1-1e-10 and -1e-10<=j<=1+1e-10
        assert I>=1/6-Delta/2-2e-7,(z,m,j,I,Delta)
    assert N>=61/12+gap-2e-7,(z,N,gap)
    return N

def local_diagnostic(rng):
    pts=[(.5,.5),(.1,.1),(.1,.3),(.25,.5)]
    for k in range(1,10):
        y=10.**(-k)
        pts.extend((y*a,y) for a in (1.,.99,.9,.5,.1,.001))
    for _ in range(600):
        y=.5*rng.random()**3
        x=y*(.001+.999*rng.random()**2)
        pts.append((x,y))
    for z in pts:local(z)
    assert abs(local((.5,.5))-36*(5/27))<1e-9
    assert abs(local((1e-9,1e-9))-61/12)<1e-6
    print("sampled local law and strict gap:",len(pts),"points")

if __name__=="__main__":
    rng=Random(102283979)
    exact_zonotopes()
    arc_cap(rng)
    local_diagnostic(rng)
    print("PASS quantitative square-chord diagnostics (not end-to-end formal proof)")
