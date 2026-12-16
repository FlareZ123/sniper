#!/usr/bin/env python3
"""Powered extension of Finch's global extremal theorem, Agent62.

Certifies E_p(S_{e,lambda}) < E_p(T) for 1 <= p <= 17/16.
For p >= 17/16, the analytic triangle threshold and monotonicity on
sets of diameter <= 1 imply the universal bound 2/3.  See manuscript.
The original Agent5 exact coordinate and interval routines are reused.
All numerical optimization is only a proposal; exact dyadic weights,
interval arithmetic, rational comparisons, and continuum interpolation
are authoritative.  Run without -O; IEEE binary64 round-to-nearest.
"""
import os
os.environ.setdefault('OPENBLAS_NUM_THREADS','2')
from fractions import Fraction as F
from math import ceil, sqrt, isqrt
from pathlib import Path
import time, json
import numpy as np
import scipy.linalg as la
from scipy.spatial.distance import cdist
from global_caps_agent5 import (PI, ERR, DEN, sincos, shape, sqrt_bounds,
    sq_bounds, dn, up, psum, DELTA, END)

P0=F(1); P1=F(17,16); M=F(11); LAM=F(3,2)
TOL=1e-10
TARGET=lambda e:e*(F(1,250)+e/F(40))
assert np.finfo(np.float64).nmant==52
# IEEE rounding mode is a stated platform assumption of the interval code.
import ctypes
assert ctypes.CDLL(None).fegetround()==0

def grids():
    out=[DELTA]; scale=10**7
    while out[-1]<END:
        a=out[-1]; z=2*TARGET(a)/M
        step=F(isqrt(z.numerator*scale*scale//z.denominator),scale)
        assert step>0
        b=min(END,a+step); assert M*(b-a)**2/4<=TARGET(a)/2
        out.append(b)
    assert TARGET(DELTA)>M*DELTA**2
    return out

def lambdas(e):
    m=1
    while LAM*e*e/(m*m)>TARGET(e)/3:m+=1
    # alpha=(i,j,k)/m; sorted S3-orbit representatives.
    triples=[(i,j,m-i-j) for i in range(m+1) for j in range(i,m+1) if m-i-j>=j]
    assert triples
    return m,triples

def distance_bounds(x,y=None,same=None):
    """Outward pair distances between exact coordinates enclosed by ERR.
    same[i,j] iff row/column are the identical indexed point (exact zero).
    """
    if y is None:y=x
    dx=x[:,0,None]-y[None,:,0];dy=x[:,1,None]-y[None,:,1]
    ax,bx=sq_bounds(dn(dx),up(dx));ay,by=sq_bounds(dn(dy),up(dy))
    a=np.maximum(0,dn(ax+ay));b=up(bx+by)
    if same is not None:a[same]=0;b[same]=0
    tiny=(b>0)&(b<np.finfo(np.float64).tiny);a[tiny]=0;b[tiny]=np.finfo(np.float64).tiny
    lo,hi=sqrt_bounds(a,b);err=float(3*ERR);assert F(err)==3*ERR
    lo=np.maximum(0,dn(lo-err));hi=up(hi+err)
    if same is not None:lo[same]=0;hi[same]=0
    return lo,hi

def power_bounds(lo,hi,p):
    """Monotonic dyadic powers: exact exponent bits, checked sqrt bounds.
    No libm log/exp/pow precision assumption. Nonnegative inputs.
    """
    q=p-1;assert 0<=q<=F(1,16)
    d=q.denominator;assert d&(d-1)==0
    if not q:return lo,hi
    n=q.numerator;m=d.bit_length()-1
    a,b=lo,hi;A,B=lo.copy(),hi.copy();zero=(hi==0)
    for i in range(1,m+1):
        a,b=sqrt_bounds(a,b)
        if n&(1<<(m-i)):
            A=np.maximum(0,dn(A*a));B=up(B*b)
    A[zero]=0;B[zero]=0
    return A,B

def proposal(D,p,start=None):
    """Numerical active-set proposal only. Robust feasible corrections.
    The returned exact dyadic vector is independently checked.
    """
    Dp=D**float(p);n=len(Dp)
    act=np.arange(n) if start is None else np.flatnonzero(start>0)
    if len(act)==0:act=np.array([0],dtype=int)
    w=np.zeros(n);w[act]=1/len(act)
    prune=True
    for it in range(max(500,3*n)):
        m=len(act);A=np.empty((m+1,m+1));A[:m,:m]=Dp[np.ix_(act,act)];A[:m,m]=-1;A[m,:m]=1;A[m,m]=0
        z=la.solve(A,np.r_[np.zeros(m),1.],assume_a='gen',check_finite=False)[:-1]
        if z.min()<-1e-12:
            if prune:
                keep=z>=-1e-12;act=act[keep];assert len(act)>0
                w[:]=0;w[act]=1/len(act);continue
            v=w[act];bad=z<0;ratio=np.full(m,np.inf);ratio[bad]=v[bad]/(v[bad]-z[bad]);j=int(np.argmin(ratio));a=ratio[j]
            assert -1e-12<=a<=1+1e-12
            v=np.maximum(0,v+a*(z-v));v[j]=0;keep=v>1e-15
            act=act[keep];w[:]=0;w[act]=v[keep]/v[keep].sum();continue
        prune=False
        w[:]=0;w[act]=np.maximum(z,0);w/=w.sum();U=Dp@w;E=float(w@U);j=int(np.argmax(U))
        if U[j]-E<TOL or j in act:break
        act=np.sort(np.r_[act,j])
    else:
        # A feasible proposal remains a valid certificate candidate even if
        # the optimization did not settle. The strict bounds decide success.
        pass
    nums=np.floor(w*DEN).astype(np.int64);nums[int(np.argmax(w))]+=DEN-int(nums.sum())
    assert np.all(nums>=0) and int(nums.sum())==DEN
    w=nums.astype(np.float64)/DEN
    assert all(F(float(v))==F(int(a),DEN) for v,a in zip(w,nums))
    return w

class Shape:
    def __init__(self,e,lam,n):
        self.coords,self.h=shape(e,lam,n);self.n=len(self.coords)
        self.D=cdist(self.coords,self.coords);self.w={};self.U={}
        # Cache exact pair distances once; p nodes reuse geometry.
        self.lo=np.empty_like(self.D);self.hi=np.empty_like(self.D)
        ids=np.arange(self.n)
        for i in range(0,self.n,64):
            sl=slice(i,min(i+64,self.n));a,b=distance_bounds(self.coords[sl],self.coords,ids[sl,None]==ids[None,:]);self.lo[sl]=a;self.hi[sl]=b
    def propose(self,p):
        if p not in self.w:
            start=None if not self.w else self.w[min(self.w,key=lambda q:abs(q-p))]
            self.w[p]=proposal(self.D,p,start)
        return self.w[p]
    def energy_bounds(self,p,w,need_upper=True):
        ix=np.flatnonzero(w);ww=w[ix]
        rows=np.arange(self.n) if need_upper else ix
        ulo=np.empty(len(rows));uhi=np.empty(len(rows)) if need_upper else None
        for i in range(0,len(rows),64):
            sl=slice(i,min(i+64,len(rows)));rr=rows[sl]
            lo,hi=power_bounds(self.lo[np.ix_(rr,ix)],self.hi[np.ix_(rr,ix)],p)
            ulo[sl]=psum(dn(lo*ww[None,:]),False)
            if need_upper:uhi[sl]=psum(up(hi*ww[None,:]),True)
        el=F(float(psum(dn(ulo*(w if need_upper else ww)),False)))
        assert el>0
        if not need_upper:return el
        m=F(float(np.max(uhi)));assert m>0 and self.h<1
        return 2*m/(1-p*self.h*self.h/32)-el,m,el
    def upper(self,p):
        if p not in self.U:self.U[p]=self.energy_bounds(p,self.propose(p),True)
        return self.U[p][0]

# Triangle trial: exact lower values at both endpoints of any p-cell,
# using the SAME probability, chosen at its midpoint.  Vertex pairs have
# exact distance zero or one, hence zero second derivative in p.  For all
# other pairs 0<=r<=1, r^p log(r)^2 <=4/exp(2)<4/7 for p>=1.
TN=160
TRI=Shape(F(0),[F(1,3)]*3,TN)
TCACHE={}
def triangle_cell(a,b):
    key=(a,b)
    if key not in TCACHE:
        p=(a+b)/2;w=TRI.propose(p)
        vm=sum((F(float(w[i])) for i in [0,TN,2*TN]),F(0));assert 0<=vm<=1
        C=F(4,7)*(1-vm*vm)
        L0=TRI.energy_bounds(a,w,False);L1=TRI.energy_bounds(b,w,False)
        TCACHE[key]=(L0,L1,C)
    return TCACHE[key]

# All p in a cell: E_p(cap) <= linear interpolation of endpoint upper
# bounds by convexity in exponent. For fixed T trial, energy is >= its
# chord minus C*(p-a)*(b-p)/2 >= chord-C*(b-a)^2/8.
def pcover(S,e,m,triple,out,depth_cap=12):
    margin=TARGET(e)+LAM*e*e/(m*m)
    todo=[(P0,P1,0)];leaves=0;worst=None;maxdepth=0
    while todo:
        a,b,d=todo.pop();U0=S.upper(a);U1=S.upper(b)
        # Uniform equilateral vertex trial has exactly 2/3 for every p.
        s0=min(F(2,3)-U0,F(2,3)-U1)-margin
        if s0>0:
            L0=L1=F(2,3);C=F(0);slack=s0
        else:
            L0,L1,C=triangle_cell(a,b)
            slack=min(L0-U0,L1-U1)-C*(b-a)**2/8-margin
        if slack<=0:
            if d>=depth_cap:raise AssertionError(('p-cell failed',e,triple,a,b,float(slack),float(L0-U0),float(L1-U1),float(margin)))
            mid=(a+b)/2;todo.append((mid,b,d+1));todo.append((a,mid,d+1));continue
        leaves+=1;maxdepth=max(maxdepth,d);worst=slack if worst is None else min(worst,slack)
        row=dict(epsilon=str(e),m=m,triple=triple,nodes=S.n,p_lo=str(a),p_hi=str(b),h=str(S.h),upper_lo=str(U0),upper_hi=str(U1),lower_lo=str(L0),lower_hi=str(L1),C=str(C),slack=str(slack))
        out.write(json.dumps(row,separators=(',',':'))+'\n')
    return leaves,worst,maxdepth,len(S.U)

def main():
    # Position interpolation Lipschitz bound: r<=2R<=1.156,
    # p r^(p-1) <=17/16*(1+0.156/16)<11/10 by concavity.
    assert F(17,16)*(1+F(156,1000)/16)<F(11,10)
    assert F(10)*F(11,10)==M and F(4,3)*F(11,10)<LAM
    # Original position second derivative and lambda variance constants.
    assert F(1,4)+F(2,3)+4*F(578,1000)+F(25,4)<10
    assert F(1,4)+1+9*F(578,1000)<10
    assert F(9,4)*F(578,1000)<F(4,3)
    # Disk tail: E_p<=E_1^(2-p) E_2^(p-1)<=E_1 for R<=1/sqrt(3),
    # since E_2=2R^2 <=4R/pi.  E_p(T)>=2/3, all p>=1.
    R=1/(2*sincos((PI/3-END)/2)[0]);disk=4*R/PI
    assert disk.b<F(2,3) and PI.b*F(578,1000)<2
    G=grids();print('POWER GRID',len(G),'radius nodes; disk tail',float(disk.b),'local slope',float(TARGET(DELTA)/DELTA-M*DELTA),flush=True)
    t0=time.monotonic();total=leaves=evals=0;worst=None;maxdepth=0
    path=Path(__file__).with_name('powered_global_agent62_records.jsonl')
    import argparse
    ap=argparse.ArgumentParser();ap.add_argument('--start',type=int,default=0);ap.add_argument('--stop',type=int,default=len(G));args=ap.parse_args()
    assert 0<=args.start<args.stop<=len(G)
    if args.start or args.stop!=len(G):path=path.with_name(f'powered_global_agent62_records_{args.start}_{args.stop}.jsonl')
    with path.open('w') as f:
        for j,e in enumerate(G):
            if not args.start<=j<args.stop:continue
            m,ts=lambdas(e);n0=max(12,ceil(float((PI/3-e).b)/sqrt(2.5*float(TARGET(e)))))
            locleaf=loceval=0;locworst=None;locdepth=0
            for tr in ts:
                lam=[(1-F(i,m))/2 for i in tr]
                S=Shape(e,lam,n0)
                nl,w,d,ne=pcover(S,e,m,tr,f);f.flush();total+=1;leaves+=nl;evals+=ne;locleaf+=nl;loceval+=ne;locdepth=max(locdepth,d);maxdepth=max(maxdepth,d);locworst=w if locworst is None else min(locworst,w);worst=w if worst is None else min(worst,w)
            print('PASS radius',j+1,'/',len(G),float(e),'m',m,'shapes',len(ts),'p-cells',locleaf,'p-node evals',loceval,'maxdepth',locdepth,'minslack',float(locworst),'sec',round(time.monotonic()-t0,2),flush=True)
    print('PASS', 'ALL' if args.start==0 and args.stop==len(G) else 'PARTIAL', total,'shape vertices',leaves,'p-cells',evals,'p-node evals; maxdepth',maxdepth,'minimum exact positive slack',float(worst),'sec',round(time.monotonic()-t0,2),flush=True)

if __name__=='__main__':main()
