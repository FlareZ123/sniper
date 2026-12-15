#!/usr/bin/env python3
"""Exact finite regressions for the halfspace-depth pencil charge (Agent 31)."""
from fractions import Fraction as F
from collections import defaultdict
from functools import cmp_to_key
from itertools import combinations, product
from random import Random

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def scale(a,t): return tuple(x*t for x in a)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def cross(a,b):
    return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def norm2(a): return dot(a,a)
def det(a,b,c): return dot(a,cross(b,c))
def normal(p): return (2*p[0],2*p[1],F(-1))
def direction(pair): return cross(normal(pair[0]),normal(pair[1]))
def circle_eval(c,p): return norm2(p)-2*dot(c[:2],p)+c[2]
def valid_circle(c): return norm2(c[:2])-c[2]>0
def qpair(p,q): return tuple(sorted((p,q)))
def half(v): return int(v[1]<0 or (v[1]==0 and v[0]<0))
def cyc_cmp(u,v):
    if half(u)!=half(v): return -1 if half(u)<half(v) else 1
    d=u[0]*v[1]-u[1]*v[0]
    return -1 if d>0 else 1 if d<0 else 0
def arcs(c,P):
    pts=[p for p in P if circle_eval(c,p)==0]
    pts.sort(key=cmp_to_key(lambda p,q:cyc_cmp(sub(p,c[:2]),sub(q,c[:2]))))
    if len(pts)<2: return []
    if len(pts)==2: return [qpair(*pts)]
    result=[qpair(p,q) for p,q in zip(pts,pts[1:]+pts[:1])]
    assert len(result)==len(set(result))
    return result

def unit_circle_point(t):
    return ((1-t*t)/(1+t*t),2*t/(1+t*t))
def test_cap():
    C=(F(0),F(0),F(-1))
    P=[unit_circle_point(F(t)) for t in range(-5,6)]+[(F(-1),F(0))]
    assert len(P)==len(set(P))
    count=0
    for mask in range(1<<len(P)):
        Q=[p for i,p in enumerate(P) if mask>>i&1]
        dirs=[direction(pair) for pair in arcs(C,Q)]
        for a,b,c in combinations(dirs,3):
            assert det(a,b,c)!=0,(Q,a,b,c)
            count+=1
    print("coplanarity exact triples:",count)

def pencil_circle(p,q,t):
    v=sub(q,p)
    center=add(scale(add(p,q),F(1,2)),scale((-v[1],v[0]),t))
    w=2*dot(center,p)-norm2(p)
    c=center+(w,)
    assert circle_eval(c,p)==circle_eval(c,q)==0 and valid_circle(c)
    return c

NORMALS=[tuple(map(F,v)) for v in product((-1,0,1),repeat=3) if any(v)]
def select_plane(c,C,pairs,extra=()):
    candidates=list(NORMALS)+list(extra)
    dirs=[direction(p) for p in pairs]
    for a,b in combinations(dirs,2):
        v=cross(a,b)
        assert any(v)
        candidates.append(v)
    best=None
    for v in candidates:
        if not any(v): continue
        signs=[dot(v,sub(x,c)) for x in C if x!=c]
        pos=sum(x>0 for x in signs)
        neg=sum(x<0 for x in signs)
        if neg<pos: v=scale(v,-1); pos=neg
        if best is None or pos<best[0]: best=(pos,v)
    return best

def check_arrangement(P,C,extra=()):
    C=sorted(set(C))
    marks={c:arcs(c,P) for c in C}
    depth={}
    planes={}
    orig=defaultdict(list)
    surviving=defaultdict(list)
    removed=0
    for c in C:
        h,v=select_plane(c,C,marks[c],extra)
        depth[c]=h
        planes[c]=v
        inside=0
        for pair in marks[c]:
            d=direction(pair)
            orig[pair].append(c)
            if dot(v,d)==0: inside+=1
            else: surviving[pair].append(c)
        assert inside<=2,(c,marks[c],v)
        removed+=inside
    assert removed<=2*len(C)
    H=sum(depth.values())
    E=sum(map(len,surviving.values()))
    M2=sum(len(v)**2 for v in surviving.values())
    witness=defaultdict(set)
    W=0
    for pair,L in surviving.items():
        d=direction(pair)
        L=sorted(L,key=lambda c:dot(c,d))
        assert len({dot(c,d) for c in L})==len(L)
        weights=0
        for j,c in enumerate(L):
            w=min(j,len(L)-j-1)
            U={x for x in L if dot(planes[c],sub(x,c))>0}
            assert len(U)>=w
            assert not (witness[c]&U)
            witness[c].update(U)
            weights+=w
        assert weights==(len(L)-1)**2//4
        W+=weights
    assert all(len(U)<=depth[c] for c,U in witness.items())
    assert W<=H and M2<=2*E+4*H
    for k in range(1,5):
        losses=defaultdict(int)
        for pair,L in orig.items():
            d=direction(pair)
            L=sorted(L,key=lambda c:dot(c,d))
            for c in L[k:len(L)-k] if len(L)>2*k else []:
                losses[c]+=1
        assert all(losses[c]<=2+depth[c]//k for c in losses)
        assert sum(losses.values())<=2*len(C)+H//k
    return (len(P),len(C),sum(map(len,orig.values())),H,E,M2,W)

def test_arrangements():
    rng=Random(311215)
    grid=[(F(x),F(y)) for x in range(-2,3) for y in range(-2,3)]
    p0=(F(0),F(0))
    C=[pencil_circle(p0,p,F(t,2)) for p in grid if p!=p0 for t in range(-1,2)]
    result=check_arrangement(grid,C,[normal(p0)])
    assert result[3]==0
    print("zero-depth arrangement:",result)
    total=[0]*7
    for _ in range(24):
        P=rng.sample(grid,rng.randint(8,15))
        C=[]
        for _ in range(32):
            p,q=rng.sample(P,2)
            C.append(pencil_circle(p,q,F(rng.randint(-3,3),2)))
        result=check_arrangement(P,C)
        total=[a+b for a,b in zip(total,result)]
    print("random rational arrangement totals:",tuple(total))

def stereo(t,R=F(1)):
    s=norm2(t)
    return scale((2*t[0],2*t[1],s-1),R/(1+s))
def test_sections():
    rng=Random(311216)
    n=0
    Q=[(F(x,2),F(y,2)) for x in range(-3,4) for y in range(-3,4)]
    for R in [F(1,2),F(1),F(3,2),F(2)]:
        for _ in range(35):
            t=rng.choice(Q)
            b=add(stereo(t,R),stereo(rng.choice(Q)))
            alpha=(R*R+norm2(b)-1)/(2*R)
            den=alpha-b[2]
            if den==0: continue
            c=(b[0]/den,b[1]/den,(b[2]+alpha)/den)
            for x in Q:
                a=stereo(x,R)
                assert (circle_eval(c,x)==0)==(norm2(sub(a,b))==1)
                n+=1
    for u in Q:
        z=F(2,3)
        b=u+(z,)
        c=u+(norm2(b)-1,)
        for p in Q:
            assert (circle_eval(c,p)==0)==(norm2(sub(p+(F(0),),b))==1)
            n+=1
    print("exact section identities:",n)

if __name__=="__main__":
    test_cap()
    test_arrangements()
    test_sections()
    print("PASS: halfspace depth pencil charge")
