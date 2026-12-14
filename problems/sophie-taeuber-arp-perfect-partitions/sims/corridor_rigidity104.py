#!/usr/bin/env python3
"""Exact local polygon diagnostics and high-precision smooth-iteration diagnostic.
Not a search for a complete H(n) tiling; not a premise of the proof.
"""
from fractions import Fraction as F
from functools import lru_cache

DIRS = [(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1)]

def clip(poly, a,b,c):
    out=[]
    for p,q in zip(poly,poly[1:]+poly[:1]):
        fp=a*p[0]+b*p[1]-c; fq=a*q[0]+b*q[1]-c
        if fp<=0: out.append(p)
        if (fp<0<fq) or (fq<0<fp):
            t=fp/(fp-fq)
            out.append((p[0]+t*(q[0]-p[0]), p[1]+t*(q[1]-p[1])))
    return out

def area(poly):
    # Twice axial-coordinate area = unit-triangle area.
    return abs(sum(p[0]*q[1]-p[1]*q[0] for p,q in zip(poly,poly[1:]+poly[:1])))

def strip_case(n,h,first,last,g,wedge):
    def u(i,j):return g(i+1,j)-g(i,j)
    def q(i,j):
        if j==0:return F(0)
        if j==h:
            return 2*n-(u(i,h-1)+u(i-1,h-1))/2 if wedge else F(2*n)
        return n+g(i,j)-g(i,j-1)
    def c(i,j):return q(i,j)-q(i+1,j) if 0<j<h else F(0)
    def cell(i,j):
        # In a local strip, fixed lower/upper parent supports and all existing
        # six-grid neighbor inequalities. The large x box is inactive.
        poly=[(F(-2*n),F(-2*n)),(F(2*n),F(-2*n)),(F(2*n),F(2*n)),(F(-2*n),F(2*n))]
        poly=clip(poly,0,-1,n)
        poly=clip(poly,1,1,n) if wedge else clip(poly,0,1,n)
        for a,b in DIRS:
            if 0<=j+b<h:
                poly=clip(poly,a,b,g(i+a,j+b)-g(i,j))
        X=u(i,j)-u(i-1,j);Y=q(i,j+1)-q(i,j)
        K=2*X*Y-c(i,j+1)**2-c(i-1,j)**2
        assert X>0 and Y>0 and K>0
        assert area(poly)==K,(i,j,area(poly),K,poly)
        if wedge:
            assert all(abs(x)<=n and abs(y)<=n and abs(x+y)<=n for x,y in poly)
        return K
    def cap(i):
        assert wedge
        pts=[(u(i,0),F(-n))]
        for j in range(1,h):
            pts.extend([(u(i,j-1),q(i+1,j)-n),(u(i,j),q(i,j)-n)])
        pts.extend([(u(i,h-1),n-u(i,h-1)),(F(n),F(0)),(F(n),F(-n))])
        assert all(0<=x<=n and abs(y)<=n and abs(x+y)<=n for x,y in pts)
        assert all(c(i,j)>0 for j in range(1,h))
        z=2*n-u(i,h-1)
        expected=z*z-n*n-2*sum(c(i,j)*q(i,j) for j in range(1,h))+sum(c(i,j)**2 for j in range(1,h))
        assert area(pts)==expected,(i,area(pts),expected)
        return expected
    for i in range(first,last+1):
        K=[cell(i,j) for j in range(h)]
        for j in range(1,h):
            assert q(i+1,j)-2*q(i,j)+q(i-1,j)==(u(i,j)-u(i-1,j))-(u(i,j-1)-u(i-1,j-1))
        if wedge:assert cap(i-1)-cap(i)==sum(K)
    return (last-first+1)*h

def smooth_iteration(h,r,steps=5):
    import mpmath as mp
    mp.mp.dps=90
    n=mp.mpf(10)**6
    A=6*n*n/r
    def ell(t):return (mp.mpf('1.7')*n)**2-h*A*t
    def s(t):return mp.sqrt(ell(t))
    # G is the inverse of the negative-definite Dirichlet second difference.
    G=mp.matrix(h-1)
    for j in range(1,h):
        for k in range(1,h):G[j-1,k-1]=-mp.mpf(min(j,k)*(h-max(j,k)))/h
    @lru_cache(None)
    def q(level,t):
        if level==0:return tuple(mp.mpf(j)*s(t)/h for j in range(1,h))
        data=terms(level-1,t)
        vals=data['values']; f=data['f']; a0=data['a0']; N=data['N']; dd=data['dd']
        rhs=mp.matrix([f[j]+N[j]-dd[j] for j in range(h-1)])
        upd=G*rhs/a0
        return tuple(mp.mpf(j)*vals[-1]/h+upd[j-1] for j in range(1,h))
    @lru_cache(None)
    def z(level,t):
        cur=q(level,t); nxt=q(level,t+1)
        c=[x-y for x,y in zip(cur,nxt)]
        return mp.sqrt(ell(t)+2*sum(x*y for x,y in zip(c,cur))-sum(x*x for x in c))
    @lru_cache(None)
    def terms(level,t):
        cur=q(level,t); nxt=q(level,t+1); prev=q(level,t-1)
        c=[mp.mpf(0)]+[x-y for x,y in zip(cur,nxt)]+[mp.mpf(0)]
        em=[mp.mpf(0)]+[x-y for x,y in zip(prev,cur)]+[mp.mpf(0)]
        vals=(mp.mpf(0),)+cur+((z(level,t)+z(level,t-1))/2,)
        Y=[vals[j+1]-vals[j] for j in range(h)]
        assert min(Y)>0
        Fv=[(c[j+1]**2+em[j]**2)/(2*Y[j]) for j in range(h)]
        a0=A*h*h/(2*ell(t))
        f=[Fv[j]-Fv[j-1] for j in range(1,h)]
        N=[(a0-A/(2*Y[j]*Y[j-1]))*(Y[j]-Y[j-1]) for j in range(1,h)]
        dd=[x-2*y+z0 for x,y,z0 in zip(nxt,cur,prev)]
        res=[dd[j-1]+A/(2*Y[j]*Y[j-1])*(Y[j]-Y[j-1])-f[j-1] for j in range(1,h)]
        return dict(values=vals,f=f,a0=a0,N=N,dd=dd,res=res)
    residuals=[]
    for l in range(steps+1):
        # Normalize by n to observe fixed-order asymptotic powers of 1/r.
        residuals.append(max(abs(x) for x in terms(l,0)['res'])/n)
    assert all(b<a for a,b in zip(residuals,residuals[1:])),residuals
    return residuals

if __name__=='__main__':
    total=0
    # Wedge: actual local cells lie within H(n); no completion of the rest
    # of the parent is asserted. Vary h and integer quadratic parameters.
    for h in range(2,7):
        n=1000
        b=F(1600,h)
        g=lambda i,j,b=b: F(4*i*i+250*i-2*i*j)+b*j*j/2+(-n+b/2)*j
        total+=strip_case(n,h,0,4,g,True)
    # Parallel local slab: validate exact stencil formula; the global
    # hexagon projection bound is a separate geometric proof.
    for h in range(2,7):
        n=500;b=F(2*n,h)
        g=lambda i,j,b=b: F(5*i*i-3*i*j)+b*j*j/2+(-n+b/2)*j
        total+=strip_case(n,h,-2,2,g,False)
    print('Exact rational clipped cells and cut identities:',total,'PASS')
    for h in (2,4,8):
        for r in (1000,10000):
            vals=smooth_iteration(h,r)
            print('h,r',h,r,'normalized residuals',*[f'{float(v):.3e}' for v in vals])
