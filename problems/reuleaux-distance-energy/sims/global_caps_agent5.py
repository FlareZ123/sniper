#!/usr/bin/env python3
"""Finite continuum certificate for Finch Conjecture 1.3, Agent5.
Exact rational parameter cover, rigorous trigonometry and outward binary64
pair distances. Floating active-set solutions merely propose dyadic weights.
Run without -O. Requires NumPy/SciPy. Every parameter and arc is covered.
"""
import os
os.environ.setdefault('OPENBLAS_NUM_THREADS','4')
from fractions import Fraction as F
from math import factorial,isqrt,ceil,sqrt
import numpy as np
import scipy.linalg as la
from scipy.spatial.distance import cdist
from pathlib import Path
import time,json

class I:
    def __init__(self,a,b=None):self.a=F(a);self.b=F(a if b is None else b);assert self.a<=self.b
    def __add__(x,y):y=ii(y);return I(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return I(-x.b,-x.a)
    def __sub__(x,y):return x+-ii(y)
    def __rsub__(x,y):return ii(y)+-x
    def __mul__(x,y):
        y=ii(y);p=[x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b];return I(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(x,y):y=ii(y);assert y.a>0;return x*I(1/y.b,1/y.a)
    def __rtruediv__(x,y):return ii(y)/x
    def mid(x):return (x.a+x.b)/2
    def widen(x,e):assert e>=0;return I(x.a-e,x.b+e)
def ii(x):return x if isinstance(x,I) else I(x)

def atani(x,n):
    s=sum(((-1)**k*x**(2*k+1)/F(2*k+1) for k in range(n)),F(0));t=(-1)**n*x**(2*n+1)/F(2*n+1)
    return I(min(s,s+t),max(s,s+t))
# Machin identity, elementary alternating rational series. Pi not a floating input.
PI=16*atani(F(1,5),48)-4*atani(F(1,239),24)
assert F('3.14159265358979323846264338327950288')<PI.a<PI.b<F('3.14159265358979323846264338327950289')
# Round the range-reduced angle to an exact dyadic midpoint, with explicit
# Lipschitz error plus Taylor remainder. All transcendental geometry enclosed.
TRIGDEN=1<<70
FACT=[factorial(k) for k in range(26)]
def sincos(x):
    x=ii(x);k=round(x.mid()/(PI.mid()/2));r=x-k*PI/2
    t=F(round(r.mid()*TRIGDEN),TRIGDEN);e=max(abs(t-r.a),abs(t-r.b));assert abs(t)<F(4,5)
    t2=t*t;sp=t;cp=F(1);ss=sp;cc=cp
    for j in range(1,12):
        sp*=-t2/F((2*j)*(2*j+1));cp*=-t2/F((2*j-1)*(2*j));ss+=sp;cc+=cp
    s=I(ss).widen(e+abs(t)**25/FACT[25]);c=I(cc).widen(e+abs(t)**24/FACT[24]);k%=4
    # Return cosine, sine.
    return [(c,s),(-s,c),(-c,-s),(s,-c)][k]

LOW=F('0.66752770') # certified from a finite trial on T below
DELTA=F(1,4000);END=F(9,20);M=F(10);LAMCONST=F(4,3)
# The target margin is conservative; every node inequality is checked.
target=lambda e:e*(F(1,250)+e/F(40))
ERR=F(1,1<<45);DEN=1<<50
assert np.finfo(np.float64).nmant==52

def mid_checked(x):
    v=float(x.mid());q=F(v);assert max(abs(q-x.a),abs(q-x.b))<=ERR
    return v

def shape(e,lam,n):
    assert 0<=e<=END and sum(lam)==1 and min(lam)>=0 and max(lam)<=F(1,2)
    phi=PI/3-e;R=1/(2*sincos(phi/2)[0]);assert R.a>F(1,2) and R.b<F(578,1000)
    ell=[6*e*v for v in lam];theta=[I(0),2*PI/3+e*(-2+6*lam[0]),4*PI/3+e*(2-6*lam[2])]
    h=phi.b/n;assert h<1
    p=[]
    for j in range(3):
        ct,st=sincos(theta[j]);cx=R*ct;cy=R*st
        for k in range(n):
            c,s=sincos(theta[j]+phi*(F(k,n)-F(1,2)));p.append((mid_checked(c-cx),mid_checked(s-cy)))
        if ell[j]>0:
            no=ceil(ell[j]/h);assert no>=1 and ell[j]/no<=h
            for k in range(no):
                c,s=sincos(theta[j]+phi+F(k,no)*ell[j]);p.append((mid_checked(R*c),mid_checked(R*s)))
    return np.array(p,dtype=np.float64),h

def proposal(p):
    D=cdist(p,p);n=len(p);act=np.arange(n)
    for it in range(100):
        m=len(act);A=np.empty((m+1,m+1));A[:m,:m]=D[np.ix_(act,act)];A[:m,m]=-1;A[m,:m]=1;A[m,m]=0
        z=la.solve(A,np.r_[np.zeros(m),1.],assume_a='gen',check_finite=False)[:-1]
        if z.min()<-1e-12:act=act[z>=-1e-12];continue
        q=np.zeros(n);q[act]=np.maximum(z,0);q/=q.sum();U=D@q;E=q@U;viol=int(np.argmax(U))
        if U[viol]-E<1e-10 or viol in act:break
        act=np.sort(np.r_[act,viol])
    else:raise RuntimeError('proposal active-set did not settle')
    # Any probability proposal is admissible. Exact dyadic weights verified.
    nums=np.floor(q*DEN).astype(np.int64);nums[int(np.argmax(q))]+=DEN-int(nums.sum())
    assert np.all(nums>=0) and int(nums.sum())==DEN
    w=nums.astype(np.float64)/DEN
    assert all(F(float(v))==F(int(a),DEN) for v,a in zip(w,nums))
    return w,E,it

INF=np.inf
def dn(x):return np.nextafter(x,-INF)
def up(x):return np.nextafter(x,INF)
def sq_bounds(a,b):
    aa=a*a;bb=b*b
    lo=np.where(a>=0,aa,np.where(b<=0,bb,0.))
    return np.maximum(0,dn(lo)),up(np.maximum(aa,bb))
def sqrt_bounds(a,b):
    lo=np.maximum(0,dn(np.sqrt(a)));hi=np.where(b==0,0.,up(np.sqrt(b)))
    mask=(lo>0)&(up(lo*lo)>a)
    while np.any(mask):lo=np.where(mask,dn(lo),lo);mask=(lo>0)&(up(lo*lo)>a)
    mask=(b>0)&(dn(hi*hi)<b)
    while np.any(mask):hi=np.where(mask,up(hi),hi);mask=(b>0)&(dn(hi*hi)<b)
    return lo,hi
def psum(a,upper):
    rnd=up if upper else dn
    while a.shape[-1]>1:
        n=a.shape[-1];k=n//2;b=rnd(a[...,:2*k:2]+a[...,1:2*k:2]);a=np.concatenate([b,a[...,-1:]],axis=-1) if n%2 else b
    return a[...,0]

def upper_energy(p,h,w):
    n=len(p);ulo=np.empty(n);uhi=np.empty(n);err=float(3*ERR);assert F(err)==3*ERR
    # Each coordinate error <=ERR; pair-distance perturbation <=2sqrt(2)ERR<3ERR.
    for i in range(0,n,64):
        sl=slice(i,min(i+64,n));dx=p[sl,0,None]-p[None,:,0];dy=p[sl,1,None]-p[None,:,1]
        ax,bx=sq_bounds(dn(dx),up(dx));ay,by=sq_bounds(dn(dy),up(dy))
        aa=np.maximum(0,dn(ax+ay));bb=up(bx+by)
        idx=np.arange(i,min(i+64,n));aa[idx-i,idx]=0;bb[idx-i,idx]=0
        # Any subnormal squared-distance interval is safely enclosed in
        # [0,2^-1022] before sqrt; avoids iterative rounding plateaus.
        tiny=(bb>0)&(bb<np.finfo(np.float64).tiny);aa[tiny]=0;bb[tiny]=np.finfo(np.float64).tiny
        lo,hi=sqrt_bounds(aa,bb);lo=np.maximum(0,dn(lo-err));hi=up(hi+err)
        lo[idx-i,idx]=0;hi[idx-i,idx]=0
        ulo[sl]=psum(dn(lo*w[None,:]),False);uhi[sl]=psum(up(hi*w[None,:]),True)
    m=F(float(np.max(uhi)));energylo=F(float(psum(dn(ulo*w),False)))
    assert m>0 and energylo>0 and h<1
    # On a circular arc in angular coordinate, U''+U/4>=0 distributionally.
    # Comparison with the homogeneous solution gives U<=m/cos(h/4)
    # <=m/(1-h^2/32). CND dual: E(S)<=2 sup U-I(mu).
    return 2*m/(1-h*h/32)-energylo,m,energylo

def grid():
    a=DELTA;out=[a];scale=10**7
    while a<END:
        # 10*(b-a)^2/4 <= target(a)/2, checked exactly.
        z=target(a)/5;step=F(isqrt((z.numerator*scale*scale)//z.denominator),scale);assert step>0
        b=min(END,a+step);assert M*(b-a)**2/4<=target(a)/2
        out.append(b);a=b
    assert target(DELTA)>M*DELTA**2
    return out

def lambda_grid(e):
    m=1
    while LAMCONST*e*e/(m*m)>target(e)/3:m+=1
    # alpha=(i,j,k)/m, lambda=(1-alpha)/2. S3 symmetry permits sorted triples.
    triples=[]
    for i in range(m+1):
        for j in range(i,m+1):
            k=m-i-j
            if k>=j:triples.append((i,j,k))
    assert triples
    return m,triples

def main():
    # Independent lower bound: any trial probability on the actual triangle.
    p,h=shape(F(0),[F(1,3)]*3,500);w,_,_=proposal(p);_,_,tri_lower=upper_energy(p,h,w)
    assert tri_lower>LOW;print('PASS independent triangle trial',len(p),'nodes, exact lower',str(tri_lower),'approx',float(tri_lower),flush=True)
    # All R below R(END) excluded by the exact disk bound 4R/pi.
    R=1/(2*sincos((PI/3-END)/2)[0]);disk=4*R/PI;assert disk.b<LOW
    assert F(1,4)+F(2,3)+4*F(578,1000)+F(25,4)<M # unit arc epsilon second derivative
    assert F(1,4)+1+9*F(578,1000)<M # outer arc epsilon second derivative
    assert F(9,4)*F(578,1000)<LAMCONST
    G=grid();print('PASS parameter cover',len(G),'epsilon nodes, disk upper',float(disk.b),'local start',float(DELTA),flush=True)
    outpath=Path(__file__).with_name('global_caps_agent5_records.jsonl');total=0;worst=F(1);t0=time.monotonic()
    with outpath.open('w') as f:
        for idx,e in enumerate(G):
            m,triples=lambda_grid(e);lamerr=LAMCONST*e*e/(m*m);bound=LOW-target(e)-lamerr;maxub=F(0);maxn=0
            # Angular grid ensures ODE interpolation error far below target.
            n0=max(12,ceil(float((PI/3-e).b)/sqrt(2.5*float(target(e)))))
            for triple in triples:
                lam=[(1-F(i,m))/2 for i in triple];n=n0
                for retry in range(4):
                    p,h=shape(e,lam,n);w,prop,it=proposal(p);U,UM,EL=upper_energy(p,h,w)
                    if U<bound:break
                    print('REFINE',idx,triple,'n',n,'upper',float(U),'target',float(bound),'proposal',prop,flush=True);n*=2
                else:raise AssertionError(('shape bound failed',e,triple,float(U),float(bound)))
                assert U<bound;maxub=max(maxub,U);maxn=max(maxn,len(p));total+=1
                row={'epsilon':str(e),'m':m,'triple':triple,'unit_segments':n,'nodes':len(p),'h':str(h),'M_upper':str(UM),'energy_lower':str(EL),'upper':str(U),'required_upper':str(bound)}
                f.write(json.dumps(row,separators=(',',':'))+'\n');f.flush()
            Uall=maxub+lamerr;assert Uall<LOW-target(e);slack=LOW-target(e)-Uall;worst=min(worst,slack)
            print('PASS eps',idx+1,'/',len(G),float(e),'m',m,'shapes',len(triples),'maxnodes',maxn,'upper',float(Uall),'target margin',float(target(e)),'slack',float(slack),'sec',round(time.monotonic()-t0,2),flush=True)
    print('PASS ALL',total,'shape vertices;',len(G),'epsilon nodes; minimum exact positive slack',float(worst),'; exact local-to-zero interpolation and disk tail; Finch Conjecture 1.3',flush=True)
if __name__=='__main__':main()
