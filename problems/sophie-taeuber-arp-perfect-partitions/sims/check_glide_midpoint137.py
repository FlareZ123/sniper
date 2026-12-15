#!/usr/bin/env python3
"""Exact local regression, including a literal geometric two-column witness.
No external dependencies. This is not a full tiling or a finite search proof.
"""
from fractions import Fraction as Q
from itertools import product
import random


def mass(x, y, c):
    return 2*x*y-c*c


def polar(x, y, c, u, v, d):
    return x*v+u*y-c*d


def clip(poly, a, b, d):
    """Clip a convex rational polygon by a*x+b*y<=d."""
    out = []
    if not poly:
        return out
    for p, q in zip(poly, poly[1:]+poly[:1]):
        fp = a*p[0]+b*p[1]-d
        fq = a*q[0]+b*q[1]-d
        if fp <= 0:
            out.append(p)
        if (fp < 0 < fq) or (fq < 0 < fp):
            t = fp/(fp-fq)
            out.append(tuple(x+t*(y-x) for x, y in zip(p, q)))
    return out


def area2(poly):
    return abs(sum(x*v-u*y for (x,y),(u,v) in zip(poly,poly[1:]+poly[:1])))


def geometric_witness():
    n = 51
    # g(i,0), g(i,1) for i=-1,0,1,2.
    g = {(i,j):v for i, pair in zip(range(-1,3),[(-1,0),(9,2),(35,18),(85,50)])
         for j,v in enumerate(pair)}
    hexagon = [(Q(x),Q(y)) for x,y in [(n,0),(0,n),(-n,n),(-n,0),(0,-n),(n,-n)]]
    cells = {}
    for (i,j), v in g.items():
        poly = hexagon[:]
        for (k,l), w in g.items():
            if (i,j)!=(k,l):
                poly = clip(poly,k-i,l-j,w-v)
        cells[i,j] = poly
    assert sum(map(area2,cells.values())) == 6*n*n
    assert all(area2(cells[i,j]) == 1308 for i,j in product((0,1),(0,1)))
    # Exact local shape equations for the four complete cells.
    q={i:n+g[i,1]-g[i,0] for i in range(-1,3)}
    z={i:2*n-(g[i+1,1]-g[i,1]) for i in range(-1,2)}
    c={i:q[i]-q[i+1] for i in range(-1,2)}
    bottom=[]
    for i in (0,1):
        x=g[i-1,0]-2*g[i,0]+g[i+1,0]
        X=z[i-1]-z[i]
        Y=z[i-1]-q[i]
        p=c[i-1]
        assert 0<c[i]<min(x,q[i]) and 0<p<min(X,Y) and 0<X<Y
        assert X-x==p-c[i]
        assert mass(x,q[i],c[i])==1308
        assert 2*X*Y-X*X-p*p==1308
        # All four cells touch the designated parent side and not x=+-n.
        for j in (0,1):
            poly=cells[i,j]
            assert all(-n<x0<n for x0,y0 in poly)
            assert sum(y0==-n if j==0 else x0+y0==n for x0,y0 in poly)>=2
        bottom.append((x,q[i],c[i]))
    assert bottom==[(16,44,10),(24,34,18)]
    mid=tuple(Q(a+b,2) for a,b in zip(*bottom))
    assert mid==(20,39,14) and mass(*mid)==1364
    # Cap polynomial midpoint correction for this actual chart.
    B={i:z[i]**2+q[i+1]**2-q[i]**2-n*n for i in range(-1,2)}
    assert B[-1]-B[0]==B[0]-B[1]==2*1308
    W=(z[0]-z[1])**2+c[1]**2-c[0]**2
    zb=Q(z[0]+z[1],2);qb0=Q(q[0]+q[1],2);qb1=Q(q[1]+q[2],2)
    assert Q(B[0]+B[1],2)+n*n-(zb*zb+qb1*qb1-qb0*qb0)==Q(W,4)>0
    return bottom,mid,W


def algebra_tests():
    rng=random.Random(13720261215)
    for _ in range(50000):
        x,y,c,u,v,d,A=[rng.randint(-200,200) for _ in range(7)]
        P=polar(x,y,c,u,v,d)
        assert 2*x*u*(P-A)==u*u*(mass(x,y,c)-A)+x*x*(mass(u,v,d)-A)+A*(u-x)**2+(u*c-x*d)**2
        assert mass(x+u,y+v,c+d)==mass(x,y,c)+mass(u,v,d)+2*P
    checked=integer_mid=0
    for x,y,c in product(range(1,21),repeat=3):
        if not (c<=x and c<y):
            continue
        K=mass(x,y,c)
        if K<=0:
            continue
        for u,d in product(range(1,31),range(0,21)):
            Kp=mass(u,y-c,d)
            if Kp<=0:
                continue
            A=min(K,Kp);D=abs(K-Kp)
            if D>=x:
                continue
            checked+=1
            assert u>x
            mid=(Q(x+u,2),Q(2*y-c,2),Q(c+d,2))
            P=polar(x,y,c,u,y-c,d)
            assert mass(*mid)>=A+Q(A*(u-x)**2,4*x*u)
            if all(a.denominator==1 for a in mid) and A>D*x*u:
                integer_mid+=1
                assert mass(*mid)>A+D
    assert checked>0 and integer_mid>0
    return checked,integer_mid


def glide_tests():
    rng=random.Random(137)
    checked=0
    for a in range(1,13):
        h=2*a
        g={(i,j):rng.randint(-10000,10000) for i in range(-40,41) for j in range(h)}
        def R(f,i,j): return f(i+a-1-j,h-1-j)
        def G(i,j): return g[i,j]
        def F(i,j): return 2*G(i,j)-R(G,i,j)-R(G,i+1,j)
        for i,j in product(range(-15,16),range(h)):
            assert 2*F(i,j)+R(F,i,j)+R(F,i+1,j)==-(G(i-1,j)-2*G(i,j)+G(i+1,j))
            checked+=1
    # Literal integer potentials fixed by midpoint reflection up to a constant.
    # xi = i-j/2+(h-1)/4 is moved by -1/2 or +1/2 by the two glide cuts.
    for a in range(1,9):
        h=2*a
        for k in (1,2,3,4):
            X=32*k
            def G(i,j): return k*(4*i-2*j+h-1)**2
            def F(i,j): return 2*G(i,j)-R(G,i,j)-R(G,i+1,j)
            for i,j in product(range(-3,4),range(h)):
                assert F(i,j)==-X//4
                assert 2*F(i,j)+R(F,i,j)+R(F,i+1,j)==-X
                assert (G(i+1,j)-G(i,j))%2==F(i,j)%2
                if j==0:
                    c=(G(i+1,0)-G(i,0))-(G(i+1,1)-G(i,1))
                    assert c>0 and c%2==0
                    q=1000+G(i,1)-G(i,0)
                    assert mass(X,q,c)-mass(X,q-c,c)>=16
                checked+=1
    return checked


if __name__=='__main__':
    bottom,mid,W=geometric_witness()
    count,integer_mid=algebra_tests()
    print(f'geometric witness: {bottom}; midpoint {mid}; masses 1308, 1308, 1364; W={W}')
    print(f'PASS: 50000 polynomial identities, {count} bounded-band adjacent pairs, {integer_mid} integer-midpoint exclusions, {glide_tests()} glide identities')
