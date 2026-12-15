#!/usr/bin/env python3
"""Exact scalar/stencil/barrier and polynomial-current regression; no tiling realization claim."""
from fractions import Fraction as F
from random import Random

rng = Random(16012026)

def mass(v):
    x,y,c,p=v
    return 2*x*y-c*c-p*p

def polar(v,w):
    x,y,c,p=v; u,z,s,t=w
    return y*u+x*z-c*s-p*t

def op(v,a,e,w,n,s,ne,sw):
    x,y,c,p=v
    return (y-c)*(e-a)+(y-p)*(w-a)+(x-c)*(n-a)+(x-p)*(s-a)+c*(ne-a)+p*(sw-a)

def shape(g,i,j):
    a=g[i,j]; e=g[i+1,j]; w=g[i-1,j]; n=g[i,j+1]; s=g[i,j-1]; ne=g[i+1,j+1]; sw=g[i-1,j-1]
    return (e+w-2*a,n+s-2*a,e+n-ne-a,w+s-sw-a)

def rndshape():
    while True:
        x,y=rng.randint(1,1000),rng.randint(1,1000)
        c,p=rng.randint(0,min(x,y)),rng.randint(0,min(x,y))
        if mass((x,y,c,p))>0: return x,y,c,p

def support_checks():
    for _ in range(25000):
        v,w,z=rndshape(),rndshape(),rndshape()
        x,y,c,p=v; u,vv,s,t=w
        a=min(mass(v),mass(w),mass(z)); d=max(mass(v),mass(w),mass(z))-a
        assert 2*x*u*(polar(v,w)-a)==u*u*(mass(v)-a)+x*x*(mass(w)-a)+a*(u-x)**2+(u*c-x*s)**2+(u*p-x*t)**2
        assert polar(v,w)>=a
        assert polar(v,w)+polar(v,z)-2*mass(v)>=-2*d
        assert y<=x+F(mass(v),2*x)
    return 25000

def stencil_checks():
    count=0
    for _ in range(1000):
        # Uniformly strictly convex stencil, perturbed by integer noise.
        X,Y=rng.randint(90,180),rng.randint(90,180); c=rng.randint(20,35)
        g={(i,j): X*i*(i-1)//2+Y*j*(j-1)//2-c*i*j+rng.randint(-3,3) for i in range(9) for j in range(9)}
        v={(i,j):shape(g,i,j) for i in range(1,8) for j in range(1,8)}
        assert all(x>0 and y>0 and 0<=c<=min(x,y) and 0<=p<=min(x,y) and mass((x,y,c,p))>0 for x,y,c,p in v.values())
        a=min(map(mass,v.values())); d=max(map(mass,v.values()))-a
        widths={k:u[0] for k,u in v.items()}
        for i in range(2,7):
            for j in range(2,7):
                values=[widths[i+di,j+dj] for di,dj in [(0,0),(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1)]]
                lv=op(v[i,j],*values)
                assert lv==polar(v[i,j],v[i+1,j])+polar(v[i,j],v[i-1,j])-2*mass(v[i,j])
                assert lv>=-2*d
                count+=1
    return count

def barrier_checks():
    for _ in range(20000):
        T,S=rng.randint(2,60),rng.randint(1,90)
        j=rng.randint(1,T-1); l=0; u=rng.randint(4,70); i=rng.randint(1,u-1)
        lam=F(1,16*T*S); b=1-lam
        f=lambda k: b**(k-l)+b**(u-k)
        phi=lambda j: 1+F(j*(T-j),T*T)
        x=rng.randint(1,1000); y=rng.randint(1,S*S*x); c,p=rng.randint(0,min(x,y)),rng.randint(0,min(x,y))
        v=(x,y,c,p)
        values=[f(i+di)*phi(j+dj) for di,dj in [(0,0),(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1)]]
        assert op(v,*values)<=-x*f(i)/T**2
        bfun=lambda j: F(j*(T-j),2)
        assert op(v,*[bfun(j+dj) for dj in (0,0,0,1,-1,1,-1)])==-x
    return 20000

def polynomial_checks():
    for _ in range(10000):
        h=rng.randint(2,30); d=rng.randint(2,30)
        a=[F(0)]+[F(rng.randint(-100,100),rng.randint(1,30)) for _ in range(h-1)]+[F(0)]
        b=[F(rng.randint(-100,100),rng.randint(1,30))]
        for j in range(1,h): b.append(b[-1]+d*(d-1)*a[j])
        lhs=sum(2*b[j]*(a[j+1]-a[j]) for j in range(h))
        rhs=sum(d*d*(a[j+1]**2+a[j]**2) for j in range(h))
        assert lhs==-2*d*(d-1)*sum(v*v for v in a)
        assert rhs==2*d*d*sum(v*v for v in a)
        assert lhs<rhs if any(a) else lhs==rhs
    # Terminal width gain from the preceding common majorant.
    for CU in [1,2,7,100,10000]:
        cb=64*CU; ca=F(1,4096*CU)
        for k in range(2,100):
            for bk in [F(1,2),F(1,100),F(1,10**9)]:
                assert F(9,2)*CU*bk*(F(1,cb*cb*k*k)+ca)<1
    return 10000+5*98*3

if __name__=='__main__':
    vals=[support_checks(),stencil_checks(),barrier_checks(),polynomial_checks()]
    print('PASS support, stencil, barrier, polynomial/terminal:',vals,'total',sum(vals))
