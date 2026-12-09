#!/usr/bin/env python3
"""Independent diagnostic for the Agent27 planar capacity formulas.
Proof is analytic. Exact Fraction checks of polygon cap coefficients and the
triangular two-side eigenvalue reduction; floating random full-hinge checks
of kite capacity (not a completeness certificate).
"""
from fractions import Fraction as F
from math import hypot, sqrt, cos, sin, pi
from random import Random

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mul(s,a): return tuple(s*x for x in a)
def sub(a,b): return add(a,mul(-1,b))
def cross(a,b): return a[0]*b[1]-a[1]*b[0]
def area_moment(poly):
    area=F(0); moment=(F(0),F(0))
    for a,b in zip(poly,poly[1:]+poly[:1]):
        d=cross(a,b); area+=d/2; moment=add(moment,mul(d/6,add(a,b)))
    return area,moment

def cap_coefficient_check():
    # Strictly convex rational polygons, sampled from an integer parabola.
    rng=Random(27); checks=0
    for n in range(3,13):
        for trial in range(8):
            xs=sorted(rng.sample(range(-30,31),n))
            p=[(F(x),F(x*x)) for x in xs]
            for i in range(n):
                for j0 in range(i+1,i+n):
                    # positive arc from outgoing edge i to edge j0
                    j=j0%n; chain=[p[k%n] for k in range(i+1,j0+1)]
                    A,B=chain[0],chain[-1]
                    a=sub(p[i],A); b=sub(p[(j+1)%n],B)
                    u,v=F(rng.randrange(1,20),20),F(rng.randrange(1,20),20)
                    X,Y=add(A,mul(u,a)),add(B,mul(v,b))
                    S0,M0=area_moment(chain)
                    S1=u*cross(sub(B,A),a)/2
                    S2=(v*cross(sub(B,A),b)+u*v*cross(b,a))/2
                    S=S0+S1+S2
                    M=add(M0,add(mul(S1/3,add(add(X,A),B)),mul(S2/3,add(add(X,B),Y))))
                    assert (S,M)==area_moment([X]+chain+[Y])
                    checks+=1
    return checks

def edge_integral(h0,h1):
    if h0>=0 and h1>=0:return (h0+h1)/2
    if h0<=0 and h1<=0:return h0*0
    pos,neg=max(h0,h1),min(h0,h1)
    return pos*pos/(2*(pos-neg))

def triangle_hinge(h):
    # Unit total area; independent integration by clipping normalized triangle.
    p=[(F(0),F(0)),(F(1),F(0)),(F(0),F(1))]
    return 2*clip_hinge(p,h)

def clip_hinge(p,h):
    q=[]
    for a,b,ha,hb in zip(p,p[1:]+p[:1],h,h[1:]+h[:1]):
        if ha>=0:q.append((a,ha))
        if ha*hb<0:q.append((add(a,mul(ha/(ha-hb),sub(b,a))),ha*0))
    if len(q)<3:return h[0]*0
    out=h[0]*0
    for i in range(1,len(q)-1):
        (a,ha),(b,hb),(c,hc)=q[0],q[i],q[i+1]
        out+=cross(sub(b,a),sub(c,a))*(ha+hb+hc)/6
    return out

def two_side_check():
    # Exact sign patterns. Prove the upper bound by comparing the ratio to
    # the larger generalized eigenvalue using an exact squared-radical test.
    checks=0
    for U in range(1,12):
        for V in range(1,12):
            rad=U*U-U*V+V*V
            for i in range(-4,5):
                for j in range(-4,5):
                    for k in range(-4,5):
                        h=list(map(F,(i,j,k)))
                        n=triangle_hinge(h); d=U*edge_integral(h[0],h[1])+V*edge_integral(h[0],h[2])
                        if not d: assert not n;continue
                        # R <= (U+V+sqrt(rad))/(3UV), total area=1.
                        lhs=3*U*V*n/d-U-V
                        assert lhs<=0 or lhs*lhs<=rad
                        checks+=1
            for s in range(1,10):
                for t in range(1,10):
                    u,v=F(s,10),F(t,10)
                    h=[F(-1),u/(1-u),v/(1-v)]
                    A=u*u/(1-u);B=v*v/(1-v)
                    assert triangle_hinge(h)==(A+B+u*v)/3
                    checks+=1
    return checks

def kite_capacity(a,b,c):
    sb,sc=hypot(a,b),hypot(a,c);V=a*(b+c);P=2*(sb+sc)
    mv=(b-c)/3;mp=(b*sb-c*sc)/P
    if abs(mv-mp)<1e-12*max(a,b,c):return V/P,0,0
    sign=1
    if mv<mp:
        b,c=c,b;sb,sc=sc,sb;mv=-mv;mp=-mp;sign=-1
    def vals(t):
        N=V*(mv+c-t)+a*t**3/(3*c)
        D=P*(mp+c-t)+sc*t*t/c
        S=V-a*t*t/c; T=P-2*sc*t/c
        return N,D,S,T,N*T-D*S
    lo,hi=0,c
    assert vals(lo)[-1]>0 and vals(hi)[-1]<0
    for _ in range(80):
        mid=(lo+hi)/2
        if vals(mid)[-1]>0:lo=mid
        else:hi=mid
    t=(lo+hi)/2;N,D,S,T,Q=vals(t)
    L=S/T
    assert abs(L-N/D)<1e-10*max(1,L)
    assert a*t/sc<L+1e-12
    return L,sign,sign*(t-c)

def kite_hinge(p,theta,s):
    h=[cos(theta)*x+sin(theta)*y-s for x,y in p]
    n=clip_hinge(p,h)
    d=sum(hypot(*(sub(b,a)))*edge_integral(ha,hb) for a,b,ha,hb in zip(p,p[1:]+p[:1],h,h[1:]+h[:1]))
    return n/d if d>0 else 0

def kite_check():
    rng=Random(20261206);checks=0;worst=0
    for a,b,c in [(12,9,5),(15,8,20),(1,4,1),(4,1,1),(sqrt(13/3),2,1)]+[(10**rng.uniform(-1,1),10**rng.uniform(-1,1),10**rng.uniform(-1,1)) for _ in range(150)]:
        p=[(-a,0),(0,-c),(a,0),(0,b)] # CCW
        L,sign,s=kite_capacity(a,b,c)
        if sign:
            h=[sign*y-sign*s for x,y in p]
            n=clip_hinge(p,h)
            d=sum(hypot(*sub(y,x))*edge_integral(hx,hy) for x,y,hx,hy in zip(p,p[1:]+p[:1],h,h[1:]+h[:1]))
            assert abs(n/d-L)<=1e-9*max(1,L),(a,b,c,n/d,L)
        for _ in range(4000):
            theta=rng.random()*2*pi
            z=[cos(theta)*x+sin(theta)*y for x,y in p]
            t=rng.uniform(min(z)-max(a,b,c),max(z))
            val=kite_hinge(p,theta,t)
            worst=max(worst,val/L)
            assert val<=L+1e-9*max(1,L),(a,b,c,theta,t,L,val)
            checks+=1
    return checks,worst

if __name__=='__main__':
    print('cap coefficient checks',cap_coefficient_check())
    print('two-side exact checks',two_side_check())
    print('kite full-hinge floating checks, max sampled ratio/cap',kite_check())
    for a,b,c in [(12,9,5),(15,8,20),(1,4,1),(4,1,1),(sqrt(13/3),2,1)]:
        print((a,b,c),kite_capacity(a,b,c))
