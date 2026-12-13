#!/usr/bin/env python3
"""Finite rational certificate for two leading roots on -1/2 <= q <= 0.
NumPy proposes rational centers only. Every accepted disk/torus comparison
is exact Fraction arithmetic, with directed rational modulus bounds.
"""
from fractions import Fraction as Q
from math import isqrt, pi
from functools import lru_cache
import numpy as np
R=Q(2,5); T=Q(9,5); S=10**6

def exp(j): return (j-1)*(j-2)//2
@lru_cache(None)
def c(a):
    cs=[Q(0),Q(0),Q(1)]
    for j in range(3,8):cs.append(cs[-1]*(1-a)**(j-1)/sum((-a)**i for i in range(j)))
    return tuple(cs)

def add(x,y):return (x[0]+y[0],x[1]+y[1])
def sub(x,y):return (x[0]-y[0],x[1]-y[1])
def mul(x,y):return (x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def sc(x,t):return (x[0]*t,x[1]*t)
def conj(x):return (x[0],-x[1])
def powc(x,n):
    r=(Q(1),Q(0))
    for _ in range(n):r=mul(r,x)
    return r

def modulus(x):
    sq=x[0]**2+x[1]**2
    lo=isqrt((sq.numerator*S*S)//sq.denominator)
    return Q(lo,S),Q(lo+1,S)

def arc(k,v):
    z=(R*(1-v*v)/(1+v*v),2*R*v/(1+v*v))
    return z if k==0 else (-z[1],z[0])

def coeff(a,z):return [z,(-1,0),(1,0)]+[sc(powc(z,exp(j)),(-1)**j*c(a)[j]) for j in range(3,8)]

def propose(p):
    roots=np.roots([complex(float(x),float(y)) for x,y in p[::-1]])
    assert len(roots)==7 and np.all(np.isfinite(roots))
    return [(Q(round(u.real*S),S),Q(round(u.imag*S),S)) for u in roots]

def prodpoly(lead,centers):
    p=[lead]
    for a in centers:
        out=[(0,0)]*(len(p)+1)
        for j,x in enumerate(p):
            out[j]=sub(out[j],mul(a,x));out[j+1]=add(out[j+1],x)
        p=out
    return p

def tail(s,u):
    assert s**7*u<1
    return s**21*u**8/(1-s**7*u)

def data(a,b,z,dz,r):
    p=coeff((a+b)/2,z)
    centers=propose(p)
    lead=modulus(p[-1])[0]
    # The leading coefficient may be tiny: use exact |z|^15 c7,
    # since |z| is known (boundary R or real midpoint).
    lead=c((a+b)/2)[7]*r**15
    approx=prodpoly(p[-1],centers)
    err=tuple(modulus(sub(x,y))[1] for x,y in zip(p,approx))
    cl,ch=c(a),c(b)
    def variation(M,rbound):
        # Parameter variation monotone c_j; complex-z variation along chord.
        v=dz+tail(rbound,M)+sum(err[j]*M**j for j in range(8))
        for j in range(3,8):
            e=exp(j)
            v+=((cl[j]-ch[j])*rbound**e+cl[j]*e*rbound**(e-1)*dz)*M**j
        return v
    return centers,lead,variation

def boundary(a,b,k,v,w):
    z=arc(k,(v+w)/2)
    centers,lead,var=data(a,b,z,R*(w-v),R)
    mods=[modulus(u) for u in centers]
    inside=[i for i,(l,h) in enumerate(mods) if h<T]
    if len(inside)!=2:return False
    if not all(h<T or l>T for l,h in mods):return False
    m=lead
    for l,h in mods:m*=max(T-h,l-T)
    if m<=var(T,R):return False
    # Each leading root separately isolated, hence D has no boundary zero.
    d=Q(1,5)
    for i in inside:
        M=mods[i][1]+d
        if M>=T:return False
        m=lead*d
        for j in range(7):
            if i==j:continue
            dist=modulus(sub(centers[i],centers[j]))[0]-d
            if dist<=d:return False
            m*=dist
        if m<=var(M,R):return False
    return True

def cut(a,b,s,t):
    z=(s+t)/2
    centers,lead,var=data(a,b,(z,0),(t-s)/2,z)
    # Find upper inner center, certify it lies in the desired box.
    inside=[i for i,u in enumerate(centers) if modulus(u)[1]<T and u[1]>0]
    if len(inside)!=1:return False
    i=inside[0];u=centers[i];d=Q(1,50);M=modulus(u)[1]+d
    if not (u[0]-d>Q(1,2) and u[0]+d<Q(4,5) and u[1]-d>Q(1,10) and u[1]+d<Q(7,20) and M<Q(17,20)):return False
    m=lead*d
    for j in range(7):
        if i==j:continue
        dist=modulus(sub(u,centers[j]))[0]-d
        if dist<=0:return False
        m*=dist
    return m>var(M,t)

def verify_cells(kind):
    if kind=='boundary':
        stack=[(Q(0),Q(1,2),k,Q(0),Q(1),0) for k in range(2)]
        test=lambda a,b,k,v,w:boundary(a,b,k,v,w)
    else:
        stack=[(Q(0),Q(1,2),0,Q(8,25),Q(33,100),0)]
        test=lambda a,b,k,v,w:cut(a,b,v,w)
    total=leaves=depthmax=0
    while stack:
        a,b,k,v,w,depth=stack.pop();total+=1;depthmax=max(depthmax,depth)
        if test(a,b,k,v,w):leaves+=1
        else:
            assert depth<32,(kind,a,b,k,v,w)
            # Split the larger source of parameter variation.
            if (b-a)*2 > (w-v)*(Q(2) if kind=='boundary' else Q(6)):
                m=(a+b)/2;stack.extend([(a,m,k,v,w,depth+1),(m,b,k,v,w,depth+1)])
            else:
                m=(v+w)/2;stack.extend([(a,b,k,v,m,depth+1),(a,b,k,m,w,depth+1)])
        if total%1000==0:print(kind,'cells',total,'leaves',leaves,'stack',len(stack),'depth',depthmax,flush=True)
    print(kind,'COMPLETE',total,'leaves',leaves,'depth',depthmax,flush=True)

if __name__=='__main__':
    import sys
    for kind in (sys.argv[1:] or ['boundary','cut']):verify_cells(kind)
