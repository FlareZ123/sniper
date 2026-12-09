#!/usr/bin/env python3
"""Exact rational certificate of the head-stratified odd-cactus upper bound.
No external packages or floating-point decisions are used.
"""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, product
from functools import lru_cache
from math import comb, gcd, isqrt

LAM=Q(5343,4000); W=Q(21,20); H=4; D=10**10
GRID=(
 ((2954835756,2954835756,3045774982),(3712723489,0,3855024691),(3741087977,0,3740975594)),
 ((4161755656,4161755656,2160633678),(4193550664,4193550664,2096712344),(4424234708,2212117354,4567098296),(4432253634,4432253634,1044692200),(4640904361,3712723489,2822951915)),
 ((4776236813,0,4977593195),(4811198830,0,4921572191)),
 ((4979119161,0,5017863652),),
 ((4997108295,0,4996958180),),
)
VERTICES=tuple(tuple(tuple(Q(z,D) for z in v) for v in vs) for vs in GRID)
EXTRA=('((((((()()))()))())(((()()))()))','(((((()()))()))())','((((()()))())((())()))','((((()()))())(()()))')
L=()
def U(t): return (t,)
def P(t,s): return tuple(sorted((t,s)))
def parse(s):
    stack=[]
    for i,c in enumerate(s):
        if c=='(':stack.append([])
        elif c==')':
            t=tuple(sorted(stack.pop())); assert len(t)<=2
            if stack:stack[-1].append(t)
            else:assert i+1==len(s); return t
        else:raise ValueError(s)
    raise ValueError(s)
def show(t):return '('+''.join(map(show,t))+')'
@lru_cache(None)
def size(t):return 1+sum(map(size,t))
@lru_cache(None)
def trees(n):
    if n==1:return (L,)
    out={U(t) for t in trees(n-1)}
    for i in range(1,(n-1)//2+1):
        for t in trees(i):
            for s in trees(n-1-i):out.add(P(t,s))
    return tuple(sorted(out))
@lru_cache(None)
def ab(t):
    if not t:return 1,(1,)
    if len(t)==1:
        a,b=ab(t[0]);return a,(a,)+b
    s,t=t;a,b=ab(s);c,e=ab(t);m=max(len(b),len(e));b=b+(0,)*(m-len(b));e=e+(0,)*(m-len(e))
    if s==t:return comb(a+1,2)+sum(comb(z+1,2) for z in b),(0,)+tuple(a*z for z in b)
    return a*c+sum(z*y for z,y in zip(b,e)),(0,)+tuple(c*z+a*y for z,y in zip(b,e))
def state(t):return min(H,next(i for i,z in enumerate(ab(t)[1]) if z))
def normalize(t):
    a,b=ab(t);den=LAM**(size(t)+1);b=b+(0,)*max(0,3-len(b))
    return Q(a)/den,tuple(Q(z)/den for z in b)
def wt(i):return W if i==2 else Q(1)
def norm2(b):return sum(wt(i)*z*z for i,z in enumerate(b) if i>=2)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def normal(ps):
    u=sub(ps[1],ps[0])
    if len(u)==2:return (u[1],-u[0])
    v=sub(ps[2],ps[0]);return (u[1]*v[2]-u[2]*v[1],u[2]*v[0]-u[0]*v[2],u[0]*v[1]-u[1]*v[0])

def facets(h):
    # The downward convex hull is the convex hull of all coordinate projections.
    active=(0,1,2) if h<2 else (0,2)
    d=len(active)
    assert any(all(v[j]>0 for j in active) for v in GRID[h])
    assert all(v[1]==0 for v in GRID[h]) if h>=2 else True
    points=sorted({tuple(v[j]*b for j,b in zip(active,mask)) for v in GRID[h] for mask in product((0,1),repeat=d)})
    result=set()
    for ps in combinations(points,d):
        n=normal(ps)
        if not any(n):continue
        r=dot(n,ps[0]);vals=[dot(n,p) for p in points]
        if min(vals)>=r:n=tuple(-z for z in n);r=-r
        elif max(vals)>r:continue
        if min(n)<0:
            # Downward closure implies only coordinate lower facets.
            assert r==0 and sum(z!=0 for z in n)==1
            continue
        g=gcd(*n);n=tuple(z//g for z in n);r//=g
        assert all(dot(n,p)<=r for p in points)
        full=tuple(n[active.index(j)] if j in active else 0 for j in range(3))
        result.add((full,r))
    assert result
    return tuple(sorted(result))
FACETS=tuple(facets(h) for h in range(H+1))
guards=0
def le(a,b,label):
    global guards
    a,b=Q(a),Q(b);assert a<=b,(label,float(a),float(b),a,b);guards+=1

def ceilroot(q):
    scale=10**15;k=isqrt(q.numerator*scale**2//q.denominator)+1;r=Q(k,scale)
    le(q,r*r,'root ceiling');return r

def inside(h,a,b,x2,label):
    le(0,a,label);le(0,b,label);le(0,x2,label)
    if h>=2:assert b==0,(h,b,label)
    for (u,v,w),r in FACETS[h]:
        rhs=Q(r,D)-u*a-v*b
        le(0,rhs,(label,h,(u,v,w),r,'linear'))
        le(w*w*x2,rhs*rhs,(label,h,(u,v,w),r,'square'))

def main():
    E={t for n in range(1,8) for t in trees(n)}|set(map(parse,EXTRA));assert len(E)==51
    for h,vs in enumerate(VERTICES):
        for a,b,x in vs:le(a,1,'vertex A');inside(h,a,b,x*x,'vertex')
    for t in E:
        a,b=normalize(t);le(a,1,'exception A '+show(t))
    finite=0
    for t in [U(t) for t in E]+[P(t,s) for t,s in combinations_with_replacement(sorted(E),2)]:
        if t in E:continue
        a,b=normalize(t);inside(state(t),a,b[1],norm2(b),'finite '+show(t));finite+=1
    for h,vs in enumerate(VERTICES):
        i=int(h==0)
        for a,b,x in vs:
            inside(0,a/LAM,i*a/LAM,(W*b*b+x*x)/LAM**2,'unary')
            A=(1+i)*a/LAM**2
            inside(1,A,A,(W*b*b+x*x)/LAM**4,'leaf')
            for jh,ws in enumerate(VERTICES):
                j=int(jh==0);out=min(H,1+min(h,jh))
                for c,f,y in ws:
                    A=(1+i*j)*a*c+b*f+x*y;B=(i+j)*a*c
                    X2=W*(c*b+a*f)**2+(c*x+a*y)**2
                    inside(out,A,B,X2,'binary')
    for t in sorted(E-{L}):
        c,e=normalize(t);j=int(len(t)==1);th=state(t);f=e[1];f2=sum(z*z for z in e[2:])
        for h,vs in enumerate(VERTICES):
            i=int(h==0);out=min(H,1+min(h,th))
            d2=sum(z*z/wt(k) for k,z in enumerate(e) if k>=max(2,h))
            le(d2,f2,'mixed convexity');d=ceilroot(d2)
            for a,b,x in vs:
                A=(1+i*j)*c*a+b*f+d*x;B=(i+j)*c*a
                X2=W*(c*b+a*f)**2+c*c*x*x+f2*a*a+2*c*a*d*x
                inside(out,A,B,X2,'mixed '+show(t))
    print('PASS:',finite,'exact finite compositions;',guards,'rational guards; facet counts',tuple(map(len,FACETS)))
if __name__=='__main__':main()
