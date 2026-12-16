#!/usr/bin/env python3
"""A106 exact joint central-probe slope polytopes; standard library only."""
from fractions import Fraction as F
from functools import lru_cache

def det(o,a,b):
    return (a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])

def hull(ps):
    ps=sorted(set(ps))
    if len(ps)<=1:return tuple(ps)
    def chain(seq):
        q=[]
        for p in seq:
            while len(q)>1 and det(q[-2],q[-1],p)<=0:q.pop()
            q.append(p)
        return q
    return tuple(chain(ps)[:-1]+chain(reversed(ps))[:-1])

@lru_cache(maxsize=2048)
def difference(g):
    p=hull(g)
    return hull((x-u,y-v) for x,y in p for u,v in p)

def clip(poly,a,b,c):
    """Intersection with a*x+b*y<=c, retaining point and segment degeneracies."""
    if not poly:return ()
    vals=[a*x+b*y-c for x,y in poly]
    if max(vals)<=0:return poly
    if min(vals)>0:return ()
    out=[]
    for i,p in enumerate(poly):
        q=poly[(i+1)%len(poly)];u,v=vals[i],vals[(i+1)%len(poly)]
        if u<=0:out.append(p)
        if u*v<0:out.append(tuple((v*x-u*y)/(v-u) for x,y in zip(p,q)))
    return tuple(dict.fromkeys(out))

@lru_cache(maxsize=16384)
def polygon(g,k,t,h,s,T):
    """(d,z) relative slopes of k and central probe, after unshearing g."""
    assert 0<t<F(1,2) and h>0 and 2*h*h<=t*(1-2*t) and s in (-1,1)
    B=4*T
    p=((-B,-B),(B,-B),(B,B),(-B,B))
    p=clip(p,-1,1,B);p=clip(p,1,-1,B)
    ps=[(F(0),x,y) for x,y in difference(g)]+[(F(1),x,y) for x,y in difference(k)]
    L=[(t*x*e,-t*x,t*y-s*h*x) for e,x,y in ps]+[(F(0),F(0),h)]
    R=[((1-t)*x*e,-(1-t)*x,(1-t)*y+s*h*x) for e,x,y in ps]+[(F(0),F(0),h)]
    best={}
    for a,b,c in L:
        for d,e,f in R:
            u,v=a+d,b+e;w=2*T-c-f
            if (u,v) not in best or w<best[u,v]:best[u,v]=w
    # Sorting is only for speed. All clipping and decisions are rational.
    for (a,b),c in sorted(best.items(),key=lambda z:(z[1]/(1+abs(z[0][0])+abs(z[0][1])),z[0])):
        p=clip(p,a,b,c)
        if not p:return ()
    return hull(p)

def interval(g,k,t,h,s,T):
    p=polygon(g,k,t,h,s,T)
    return None if not p else (min(x for x,y in p),max(x for x,y in p))

def facets(p):
    """Exact halfplanes describing nonempty convex point/segment/polygon."""
    assert p
    if len(p)==1:
        x,y=p[0]
        return ((1,0,x),(-1,0,-x),(0,1,y),(0,-1,-y))
    if len(p)==2:
        (x,y),(u,v)=p;a,b=u-x,v-y;d=a*x+b*y;e=a*u+b*v
        c=b*x-a*y
        return ((b,-a,c),(-b,a,-c),(a,b,e),(-a,-b,-d))
    out=[]
    for (x,y),(u,v) in zip(p,p[1:]+p[:1]):
        a,b=v-y,x-u
        out.append((a,b,a*x+b*y))
    return tuple(out)

def test():
    P=tuple((F(i,24),F(12,7)*F(i,24)*(1-F(i,24))) for i in range(25))
    U=((F(0),F(0)),(F(1,2),F(1,2)),(F(1),F(0)))
    T=F(37,100)
    for s,want in [(1,(F(-641,2730),F(673,5775))),(-1,(F(-673,5775),F(641,2730)))]:
        p=polygon(P,U,F(1,4),F(1,4),s,T)
        assert interval(P,U,F(1,4),F(1,4),s,T)==want
        assert all(a*x+b*y<=c for x,y in p for a,b,c in facets(p))
        print('JOINT PASS',s,want,'vertices',len(p))
if __name__=='__main__':test()
