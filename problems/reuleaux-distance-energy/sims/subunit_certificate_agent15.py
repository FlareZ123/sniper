#!/usr/bin/env python3
"""Rigorous p=5/8 comparison: unit-diameter disk beats Reuleaux triangle.
Run without -O; assumes IEEE binary64 round-to-nearest/subnormals. All
transcendental coordinates use rational enclosures; scipy only proposes
trial weights, and no float power/log/trigonometric call is a premise.
"""
from fractions import Fraction as F
from math import factorial,isqrt
import ctypes
import numpy as np
import scipy.linalg as la
assert np.finfo(np.float64).nmant==52
assert ctypes.CDLL(None).fegetround()==0

def atan_bounds(x,n):
    s=sum(((-1)**k*x**(2*k+1)/F(2*k+1) for k in range(n)),F(0))
    r=(-1)**n*x**(2*n+1)/F(2*n+1)
    return min(s,s+r),max(s,s+r)
a,b=atan_bounds(F(1,5),40); c,d=atan_bounds(F(1,239),20)
PI=(16*a-4*d,16*b-4*c)
assert F('3.141592653589793238462643383279')<PI[0]<PI[1]<F('3.141592653589793238462643383280')
Q=1<<65
S=F(isqrt(3*Q*Q),Q); S1=S+F(1,Q)
assert S*S<=3<=S1*S1
# Represent interval by (midpoint,error), exact rational. All rotations
# of the three arcs are algebraic; independent sin/cos series for angles.
R=(1/S+1/S1)/2; RE=(1/S-1/S1)/2
ERR=F(1,1<<45)

def trig(k):
    # k*pi, |k|<=1/2. Round rational midpoint and include range error.
    a,b=sorted((k*PI[0],k*PI[1])); t=F(round((a+b)*Q/2),Q)
    e=max(abs(t-a),abs(t-b)); assert abs(t)<F(8,5)
    tt=t*t; s=t; c=F(1); u=s; v=c
    for j in range(1,15):
        u*=-tt/F((2*j)*(2*j+1)); v*=-tt/F((2*j-1)*(2*j));s+=u;c+=v
    e+=max(abs(t)**31/F(factorial(31)),abs(t)**30/F(factorial(30)))
    return c,s,e

def checked(x,e):
    v=float(x); assert abs(F(v)-x)+e<=ERR; return v

def arc(n,j=0):
    cs=[]
    for i in range(n):
        c,s,e=trig(F(i,n)/3-F(1,6)); x=c-R;y=s
        xe=e+RE;ye=e
        if j==0: a,b=x,y;ae,be=xe,ye
        else:
            rt=(S+S1)/4*(1 if j==1 else -1); re=(S1-S)/4
            a=-x/2-rt*y;b=rt*x-y/2
            ae=xe/2+abs(rt)*ye+re*(abs(y)+ye)
            be=ye/2+abs(rt)*xe+re*(abs(x)+xe)
        cs.append((checked(a,ae),checked(b,be)))
    return np.array(cs,dtype=np.float64)

INF=np.inf
def dn(x):return np.nextafter(x,-INF)
def up(x):return np.nextafter(x,INF)
def down(x):return np.maximum(0,dn(x))

def sqrt_pair(lo,hi):
    a=down(np.sqrt(lo));b=np.where(hi==0,0.,up(np.sqrt(hi)))
    while True:
        bad=(a>0)&(up(a*a)>lo)
        if not np.any(bad):break
        a=np.where(bad,down(a),a)
    while True:
        bad=(hi>0)&(dn(b*b)<hi)
        if not np.any(bad):break
        b=np.where(bad,up(b),b)
    return a,b

def power58(lo,hi):
    zero=hi==0
    a,b=sqrt_pair(lo,hi); c,d=sqrt_pair(a,b); e,f=sqrt_pair(c,d)
    l=down(a*e); h=up(b*f);l[zero]=0;h[zero]=0
    return l,h

def pair_dist(x,y,exact_same=None):
    # Rounded coordinate differences enclosed by one nextafter in each direction.
    # Exact coordinate-pair perturbation <=2sqrt(2) ERR <3 ERR.
    dx=x[:,0,None]-y[None,:,0];dy=x[:,1,None]-y[None,:,1]
    def sq(z):
        a,b=dn(z),up(z)
        lo=np.where(a>=0,down(a*a),np.where(b<=0,down(b*b),0.))
        hi=up(np.maximum(a*a,b*b));return lo,hi
    a,b=sq(dx);c,d=sq(dy);l=down(a+c);h=up(b+d)
    tiny=(h>0)&(h<np.finfo(np.float64).tiny);l[tiny]=0;h[tiny]=np.finfo(np.float64).tiny
    l,h=sqrt_pair(l,h);err=float(3*ERR); assert F(err)==3*ERR
    l=down(l-err);h=up(h+err)
    if exact_same is not None:l[exact_same]=0.;h[exact_same]=0.
    return l,h

def psum(a,upper):
    rnd=up if upper else down
    while a.shape[-1]>1:
        n=a.shape[-1];m=n//2
        b=rnd(a[...,:2*m:2]+a[...,1:2*m:2]);a=np.concatenate([b,a[...,-1:]],axis=-1) if n%2 else b
    return a[...,0]

# Symmetric trial: q_i/3 on each of the 3 copies of node i, with exact
# nonnegative dyadic q_i summing to one. Compute the three sums before /3.
N=256; M=8192; DEN=1<<50
xs=[arc(N,j) for j in range(3)];x=xs[0]
B=sum(np.abs((x[:,0,None]+1j*x[:,1,None])-(y[None,:,0]+1j*y[None,:,1]))**(5/8) for y in xs)
act=np.arange(N)
while True:
    A=B[np.ix_(act,act)];m=len(act)
    z=la.solve(np.block([[A,-np.ones((m,1))],[np.ones((1,m)),np.zeros((1,1))]]),np.r_[np.zeros(m),1.],assume_a='gen')[:-1]
    if z.min()>=-1e-12:break
    act=act[z>=-1e-12];assert len(act)>0
w=np.zeros(N);w[act]=np.maximum(z,0);w/=w.sum()
nums=np.floor(w*DEN).astype(np.int64);nums[np.argmax(w)]+=DEN-int(nums.sum())
assert np.all(nums>=0) and int(nums.sum())==DEN
w=nums.astype(np.float64)/DEN
assert all(F(float(v))==F(int(a),DEN) for v,a in zip(w,nums))

# Lower trial energy: by rotational invariance, the full probability
# energy is 1/3 sum over three arcs of the q_i q_j weighted pair powers.
Ls=[]
for j,y in enumerate(xs):
    l,h=pair_dist(x,y,np.eye(N,dtype=bool) if j==0 else None)
    l,h=power58(l,h);Ls.append(psum(down(l*w[None,:]),False))
Lvec=down(down(Ls[0]+Ls[1])+Ls[2]);L=F(float(psum(down(Lvec*w),False)))/3
assert L>0
# Every query arc point lies at distance <= pi/(6 M) from a grid node,
# including the arc's final endpoint which is the next rotated arc's
# first endpoint (covered by rotational symmetry). Include both endpoints
# explicitly to avoid reliance on nearest-node orientation.
q=arc(M,0)
c,s,e=trig(F(1,6));q=np.vstack([q,[checked(c-R,e+RE),checked(s,e)]])
delta=float(PI[1]/(6*M));delta=float(up(delta));assert F(delta)>=PI[1]/(6*M)
maxU=F(0)
for i in range(0,len(q),64):
    rows=q[i:i+64];sums=[]
    for y in xs:
        l,h=pair_dist(rows,y);h=np.minimum(1.,up(h+delta))
        # Only the upper bound is used; arbitrary zero lower bound allowed.
        _,h=power58(np.zeros_like(h),h);sums.append(psum(up(h*w[None,:]),True))
    Uvec=up(up(sums[0]+sums[1])+sums[2]);maxU=max(maxU,F(float(np.max(Uvec)))/3)
U=2*maxU-L
# Uniform disk boundary potential is integral mean sin(t)^(5/8).
# Left Riemann sum on [0,pi/2] is a rigorous lower bound.
DL=[]
for k in range(M):
    _,s,e=trig(F(k,2*M));v=float(max(F(0),s-e));a=float(down(v));assert F(a)<=max(F(0),s-e)
    DL.append(a)
l=np.array(DL);dlo,_=power58(l,l);D=F(float(psum(dlo,False)))/M
assert U<D,(float(U),float(D))
assert U<F(724,1000)<D,(float(U),float(D))
print('PASS p=5/8', 'N=',N,'M=',M,'triangle_trial_lower=',L,'potential_upper=',maxU,'triangle_energy_upper=',U,'disk_energy_lower=',D,'gap=',D-U)
print('decimal',*[float(z) for z in [L,maxU,U,D,D-U]])
