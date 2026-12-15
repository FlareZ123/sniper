#!/usr/bin/env python3
"""Exact small-q certificate for m=q+3. Standard library only.

Coordinates x=t-k and y=phi on closed unit squares. The relaxed diameter
is max of affine functions; the mean upper bound is bilinear. On each
active-affine polygon their margin has no strict interior minimum unless
constant, so check vertices and quadratic stationary points on all edges.
This covers continuous real parameters, not a mesh.
"""
from fractions import Fraction as F
from math import gcd


def gaps(m,d):
    B=[]; H=[]; Q=[]
    for j in range(1,m+1):
        B.append((j-1)*d%m); B.sort()
        g=[(B[(i+1)%j]-B[i])%m or m for i in range(j)]
        H.append(max(g)); Q.append(sum(x*(x-1)//2 for x in g))
    assert Q[0]==m*(m-1)//2 and Q[-1]==0
    return H,[Q[i]-Q[i+1] for i in range(m-1)]


def val(f,p): return f[0]+f[1]*p[0]+f[2]*p[1]
def sub(f,g): return tuple(x-y for x,y in zip(f,g))


def clip(poly,f):
    """Intersect convex polygon (also point/segment) with f>=0."""
    if not poly: return []
    out=[]
    for a,b in zip(poly,poly[1:]+poly[:1]):
        va,vb=val(f,a),val(f,b)
        if va>=0: out.append(a)
        if va*vb<0:
            out.append(tuple((va*y-vb*x)/(va-vb) for x,y in zip(a,b)))
    return list(dict.fromkeys(out))


def min_quad(poly,A,B,C,E):
    def g(p): x,y=p; return A+B*x+C*y+E*x*y
    best=None
    for a,b in zip(poly,poly[1:]+poly[:1]):
        z=g(a)
        if best is None or z<best[0]: best=z,a
        x,y=a; dx,dy=b[0]-x,b[1]-y
        l=B*dx+C*dy+E*(x*dy+y*dx); k=E*dx*dy
        if k>0 and -2*k<l<0:
            r=-l/(2*k); p=(x+r*dx,y+r*dy); z=g(p)
            if z<best[0]: best=z,p
    assert best is not None
    return best


def square(m,k):
    return clip([(F(0),F(0)),(F(1),F(0)),(F(1),F(1)),(F(0),F(1))],(m-k,-1,-1))


def diameter(q,m,k,H):
    D={(F(1)+F(q-1,q)*k,F(q-1,q),F(q-1,q))}
    for j,Hj in enumerate(H[:-1],1):
        a=F(min(q-1,Hj-2),q)
        if j<=k: D.add((1+j+a*k,a,a))
        elif j==k+1:
            D.add((1+k+a*k,1+a,a)); D.add((1+k+a*k,a,1+a))
        else: D.add((1+k+a*k,1+a,1+a))
    return sorted(D)


def region_min(q,m,k,H,u):
    R=F(2,3)-F(1,6*q*q)
    u0,ux,uy,uxy=u
    D=diameter(q,m,k,H); poly=square(m,k)
    best=None; cells=0
    for f in D:
        region=poly
        for g in D:
            if f!=g: region=clip(region,sub(f,g))
            if not region: break
        if not region: continue
        cells+=1
        z,p=min_quad(region,R*f[0]-u0,R*f[1]-ux,R*f[2]-uy,-uxy)
        if best is None or z<best[0]: best=z,p
    assert best is not None
    return best,cells


def compensated(q,m):
    best=None; cells=0
    for d in range(1,m//2+1):
        if gcd(m,d)>1: continue
        H,Ds=gaps(m,d)
        for k in range(m):
            base=F(q-1,2*q)
            u0=F(1,2)+base*k; ux=uy=base; uxy=F(0)
            for j,delta in enumerate(Ds,1):
                f=F(delta,q*m)
                if j<=k: u0+=f*j
                elif j==k+1: u0+=f*k; ux+=f; uy+=f; uxy-=f
                else: u0+=f*k; ux+=f; uy+=f
            (z,p),n=region_min(q,m,k,H,(u0,ux,uy,uxy)); cells+=n
            if best is None or z<best[0]: best=z,d,k,p
    return best,cells


def forward_d(m,p,l):
    anchors={(i*p)%m for i in range(l+1)}
    return [min((ell-j)%m for j in anchors) for ell in range(m)]


def direct(q,m):
    """Two-cycle mean upper bound, retaining actual first-cycle holes."""
    best=None; cells=0
    for p in range(1,m//2+1):
        if gcd(m,p)>1: continue
        H,_=gaps(m,pow(p,-1,m))
        ds=[forward_d(m,p,l) for l in range(2*q)]
        for L in range(m):
            for k in range(m):
                base=F(q-1,2*q)
                u0=F(1,2)+base*k; ux=uy=base; uxy=F(0)
                for n in range(q):
                    for ell in range(m):
                        d0=ds[n][ell]
                        a0=k+ds[n+q][(ell-L)%m]
                        a1=k+1+ds[n+q][(ell-L-1)%m]
                        v0=min(d0,a0); b0=int(a0<d0)
                        v1=min(d0,a1); b1=int(a1<d0)
                        u0+=F(v0,q*m); ux+=F(b0,q*m); uy+=F(v1-v0,q*m); uxy+=F(b1-b0,q*m)
                (z,pt),n=region_min(q,m,k,H,(u0,ux,uy,uxy)); cells+=n
                if best is None or z<best[0]: best=z,p,L,k,pt
    return best,cells


def main():
    expected={3:'5/81',4:'1/448',5:'3/50',6:'75911/552960',7:'8/49',8:'34621/230400',9:'179635/1102248',10:'7993/51200',11:'20/121',12:'431573/2709504',13:'14497/87880',14:'3494161/21676032',15:'112/675',16:'104801/645120',17:'71633/432344',18:'44702177/273715200'}
    total=0
    for q in range(3,19):
        best,n=(direct if q==4 else compensated)(q,q+3)
        assert best[0]==F(expected[q]) and best[0]>0,(q,best)
        total+=n
        print(q,'minimum',best[0],'active polygons',n,'witness',best[1:])
    assert total==4401
    print('PASS:',total,'nonempty active-affine polygons; all minima exact and positive')

if __name__=='__main__': main()
