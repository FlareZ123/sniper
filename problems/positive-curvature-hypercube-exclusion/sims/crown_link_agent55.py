#!/usr/bin/env python3
"""Prime-field diagnostics for the crown-link obstruction and constructive lift."""
from itertools import combinations
from math import isqrt
def prime(p): return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def div(a,b,p): return a*pow(b%p,-1,p)%p
def det(u,v,p): return (u[0]*v[1]-u[1]*v[0])%p
def dot(u,v,p): return (u[0]*v[0]+u[1]*v[1])%p
def orbit(v,p):
    v=tuple(x%p for x in v); assert v!=(0,0)
    return min(v,tuple(-x%p for x in v))
EDGES=[(j,k) for j in range(4) for k in range(4,8) if j!=k-4]
def crown_vectors(x,u,p):
    b=(div(2,x,p)-1)%p; c=div(1+x,1-x,p)
    if b!=(1-div(2,u,p))%p or c!=div(u+1,u-1,p): return None
    vs=[tuple(z%p for z in v) for v in [(1,0),(0,1),(x,1-x),(u,u-1),(1,b),(c,1),(1,1),(-1,1)]]
    if any(det(v,w,p)==0 for v,w in combinations(vs,2)): return None
    assert all(det(vs[j],vs[k],p) in (1,p-1) for j,k in EDGES)
    return vs
def avoid_vertical(vs,p):
    for swap in (False,True):
        base=[(y,-x) for x,y in vs] if swap else vs
        for s in range(p):
            vv=[((x+s*y)%p,y%p) for x,y in base]
            if all(x for x,y in vv):
                assert all(det(vv[j],vv[k],p) in (1,p-1) for j,k in EDGES)
                return vv
    return None
def lift(vs,t,p):
    m=[div(y,x,p) for x,y in vs]; assert len(set(m))==8
    y=[2*x*x*t%p if j<4 else div(-2*x*x,t,p) for j,(x,z) in enumerate(vs)]
    points={'a':(1,0)}; blocks={}; incidences=[]
    for j in range(8):
        points[j]=(-1-m[j]*y[j],y[j]); blocks[('a',j)]=(1,m[j])
        incidences.extend([('a',('a',j)),(j,('a',j))])
    for j,k in EDGES:
        d=(m[k]-m[j])%p; A=div(d*y[j],2,p)
        assert (d*d*y[j]*y[k]+4)%p==0
        if A==1: return False
        points[(j,k)]=(div(m[j]+m[k],d,p),div(-2,d,p))
        blocks[(j,k)]=(div(A+1,A-1,p),div(m[j]*A+m[k],A-1,p))
        incidences.extend([(j,(j,k)),(k,(j,k)),((j,k),(j,k)),((j,k),('a',j)),((j,k),('a',k))])
    assert len(points)==21 and len(blocks)==20 and len(incidences)==76
    assert all(dot(points[a],blocks[b],p) in (1,p-1) for a,b in incidences)
    return len({orbit(v,p) for v in points.values()})==21 and len({orbit(v,p) for v in blocks.values()})==20
def main():
    count=configs=tested=lifts=0
    for p in (p for p in range(3,202,2) if prime(p)):
        valid=[]
        for x in range(2,p):
            for u in range(2,p):
                vs=crown_vectors(x,u,p)
                if vs is not None:
                    assert (x+u)%p==1 and x*u%p==1
                    valid.append(vs)
        roots=[x for x in range(p) if (x*x-x+1)%p==0]
        assert len(valid)==(len(roots) if p!=3 else 0)
        count+=1; configs+=len(valid); good=0
        for vs in valid:
            vv=avoid_vertical(vs,p)
            if vv is None: continue
            for t in range(1,p):
                tested+=1; good+=lift(vv,t,p)
        lifts+=good
        print(f'p={p:3} roots={len(roots)} determinant_configs={len(valid)} valid_lifts={good}')
    print(f'PASS: {count} odd primes, {configs} normalized configurations, {tested} lift parameters, {lifts} successful embeddings.')
if __name__=='__main__': main()
