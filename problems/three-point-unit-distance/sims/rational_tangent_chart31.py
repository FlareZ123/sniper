#!/usr/bin/env python3
"""Exact rational Möbius and reduced Gaussian covector checks."""
from fractions import Fraction as F
from itertools import product
from math import gcd
from rational_parameter_lattice31 import ga_mul,ga_conj,ga_gcd,norm,gp_div

def q(c):
    u,v,w,t=c
    return u*u+v*v-w*t

def eval_circle(p,c):
    x,y=p;u,v,w,t=c
    return t*(x*x+y*y)-2*(u*x+v*y)+w

def translate(c,p0):
    u,v,w,t=c;x,y=p0
    return (u-t*x,v-t*y,w-2*(u*x+v*y)+t*(x*x+y*y),t)

def invert(c):
    u,v,w,t=c
    return (u,v,t,w)

def invp(p):
    d=norm(p)
    assert d
    return (p[0]/d,p[1]/d)

def tangent_checks():
    checks=0; incidences=0
    for p0 in ((F(1,2),F(-2,3)),(F(0),F(0)),(F(3,5),F(1,7))):
        x,y=p0
        z0=(x,y,norm(p0),F(1))
        assert invert(translate(z0,p0))==(0,0,1,0)
        for u,v,w in product(range(-3,4),repeat=3):
            c=(F(u),F(v),F(w),F(1))
            if q(c)<=0:continue
            c1=translate(c,p0);c2=invert(c1)
            assert q(c)==q(c1)==q(c2)
            assert c2[3]==eval_circle(p0,c)
            if not c2[3]:continue
            for a,b in product(range(-3,4),repeat=2):
                p=(F(a,2),F(b,2))
                if p==p0:continue
                pp=(p[0]-x,p[1]-y)
                p2=invp(pp)
                assert invp(p2)==pp
                assert eval_circle(p,c)==eval_circle(pp,c1)
                assert eval_circle(p2,c2)*norm(pp)==eval_circle(p,c)
                # Clear denominators by a homothety.
                cc=tuple(z/c2[3] for z in c2)
                s=cc[0].denominator*cc[1].denominator*cc[2].denominator
                c3=(s*cc[0],s*cc[1],s*s*cc[2],F(1))
                p3=(s*p2[0],s*p2[1])
                assert all(z.denominator==1 for z in c3)
                assert eval_circle(p3,c3)==s*s*eval_circle(p2,cc)
                checks+=1
                incidences+=eval_circle(p,c)==0
    assert incidences
    print("rational tangent chart identities",checks,"preserved incidences",incidences)

def gaussian_checks():
    checked=0; maxg=1
    for a,b,c,d in product(range(-7,8),repeat=4):
        nu=(a,b);z=(c,d)
        if not norm(z) or norm(ga_gcd(nu,z))!=1:continue
        X,Y=ga_mul(nu,ga_conj(z))
        cov=(2*X,2*Y,-norm(z),-norm(nu))
        g=gcd(*cov)
        assert 1<=g<=2
        maxg=max(maxg,g)
        h=tuple(t//g for t in cov)
        assert h[0]*h[0]+h[1]*h[1]==4*h[2]*h[3]
        p=gp_div(nu,z)
        assert (F(-h[0],2*h[2]),F(-h[1],2*h[2]))==p
        assert F(max(norm(nu),norm(z)),2)<=max(map(abs,h))<=2*max(norm(nu),norm(z))
        checked+=1
    print("primitive Gaussian incidence covectors",checked,"max common gcd",maxg)

if __name__=="__main__":
    tangent_checks()
    gaussian_checks()
    print("PASS exact tangent rational chart and primitive normal identities")
