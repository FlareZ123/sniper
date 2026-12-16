#!/usr/bin/env python3
"""Exact rational interval certificate for the index-nine hole phase.
All interval endpoints are integers in units 2^-48; every nonlinear operation
is rounded outwards. No floating point arithmetic is used in acceptance.
See the accompanying proof for the model equations and analytic mean-value step.
"""
from dataclasses import dataclass
from math import isqrt
from collections import Counter
from itertools import product,combinations
S=1<<48
@dataclass(frozen=True,slots=True)
class I:
    l:int
    h:int
    def __post_init__(self):assert self.l<=self.h
    def __add__(a,b):
        b=iv(b);return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-iv(b)
    def __rsub__(a,b):return iv(b)+-a
    def __mul__(a,b):
        b=iv(b);p=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h]
        return I(min(p)//S,-((-max(p))//S))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b)
        if b.l<=0:raise ValueError('denominator')
        p=[(x*S,y) for x in (a.l,a.h) for y in (b.l,b.h)]
        return I(min(x//y for x,y in p),max(-((-x)//y) for x,y in p))
    def sq(a):
        p=a.l*a.l;q=a.h*a.h
        return I((0 if a.l<=0<=a.h else min(p,q))//S,-((-max(p,q))//S))
    def sqrt(a):
        if a.l<0:raise ValueError('radicand')
        l=isqrt(a.l*S);h=isqrt(a.h*S)
        return I(l,h+(h*h<a.h*S))
    def maxabs(a):return max(abs(a.l),abs(a.h))

def iv(x):
    if isinstance(x,I):return x
    assert isinstance(x,int)
    return I(x*S,x*S)

ZERO=iv(0);ONE=iv(1)
T=2*iv(2).sqrt()-2
C=iv(1)/25

# Forward interval differentiation: each pair encloses a function and its
# three partial derivatives on the entire current box.
@dataclass(frozen=True,slots=True)
class AD:
    v:I
    g:tuple
    def __add__(a,b):
        b=ad(b);return AD(a.v+b.v,tuple(x+y for x,y in zip(a.g,b.g)))
    __radd__=__add__
    def __neg__(a):return AD(-a.v,tuple(-x for x in a.g))
    def __sub__(a,b):return a+-ad(b)
    def __rsub__(a,b):return ad(b)+-a
    def __mul__(a,b):
        b=ad(b);return AD(a.v*b.v,tuple(x*b.v+a.v*y for x,y in zip(a.g,b.g)))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=ad(b);v=a.v/b.v
        return AD(v,tuple((x-v*y)/b.v for x,y in zip(a.g,b.g)))
    def sq(a):return AD(a.v.sq(),tuple(2*a.v*x for x in a.g))
    def sqrt(a):
        v=a.v.sqrt();return AD(v,tuple(x/(2*v) for x in a.g))

def ad(x):return x if isinstance(x,AD) else AD(iv(x),(ZERO,)*3)
def value(x):return x.v if isinstance(x,AD) else x

# Edge i is opposite vertex i.  Side order is (0,1),(0,2),(1,2),
# (1,0),(2,0),(2,1).  At exact normalized tile area 6, put X_i=6+t_i^2,
# R0=sum(t_i/X_i), Sx=sum X_i, Q=2 X0 X1 X2/Sx.
# Formula for s_ij at R0 uses exact cancellation of constants; see proof.
PAIRS=[(0,1),(0,2),(1,2),(1,0),(2,0),(2,1)]
def flux(t):
    X=[6+x.sq() for x in t]; Sx=sum(X);p=[t[i]/X[i] for i in range(3)]
    R0=sum(p);ss=[]
    for i,j in PAIRS:
        k=3-i-j
        pd=(t[k]-t[i])*(6-t[k]*t[i])/(X[k]*X[i])
        ss.append(X[i]/Sx*(t[k]-t[j]+X[j]*pd+(t[j]-t[k])*(t[j]+t[k])*p[i]))
    uvw=[(ss[i]+ss[i+3])/2 for i in range(3)]
    # The opposite-side differences of a closed six-direction polygon
    # alternate. K=2(uv+vw+wu)-(s0-s3)^2/2 (signed area identity).
    eta=-(t[0]-t[1])*(t[0]-t[2])*(t[1]-t[2])/Sx
    K0=2*sum(uvw[i]*uvw[(i+1)%3] for i in range(3))-eta.sq()/2
    Q=2*X[0]*X[1]*X[2]/Sx
    rad=(6-K0)/Q
    if value(rad).l<=0:raise ValueError('radicand')
    rho=rad.sqrt(); R=R0+rho
    ts=sum(t);r=[(X[i]*R+ts-3*t[i])/Sx for i in range(3)]
    if min(value(x).l for x in r)<=0:raise ValueError('radial')
    H=[2*X[i]*r[(i+1)%3]*r[(i+2)%3] for i in range(3)]
    return [(x-1)/(x+1) for x in H]

def eval_box(t,derivative=False):
    if derivative:t=[AD(x,tuple(iv(int(i==j)) for j in range(3))) for i,x in enumerate(t)]
    f=flux(t);T0=ad(T) if derivative else T;C0=ad(C) if derivative else C
    d=[x-T0 for x in t]
    E=sum(x.sq() for x in d)
    val=sum(d[i]*f[i] for i in range(3))-C0*E
    return val,f

# At the reference point t=(T,T,T) the flux is exactly zero.
# Its Jacobian is symmetric by permutation invariance. Certify the
# eigenvalue lower bound there (diag-off, diag+2 off), then bound the
# entrywise perturbations on a small cube by interval differentiation.
_,ref=eval_box([T]*3,True)
Jdiag=ref[0].g[0];Joff=ref[0].g[1]
assert (Jdiag-Joff).l>=S//4 and (Jdiag+2*Joff).l>=S//4
# A 1/20 entry error gives x^T J x >= (1/4-3/20)||x||² >= 1/25 ||x||².
def central(k):
    rad=(ONE/k).h;box=[I(T.l-rad,T.h+rad)]*3
    try:_,f=eval_box(box,True)
    except ValueError:return False,rad,10*S
    err=max((f[i].g[j]-(Jdiag if i==j else Joff)).maxabs() for i in range(3) for j in range(3))
    return err*20<=S,rad,err

# Exact 729-case classification of clip-closed hole stars.
N=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(n,a):return tuple(n*x for x in a)
def dist(a,b):
    x,y=add(a,mul(-1,b));return max(abs(x),abs(y),abs(x+y))
B=[[add(mul(2,N[i]),N[(i+j)%6]) for j in [-1,0,1]] for i in range(6)]
allowed=[]
for pat in product(range(3),repeat=6):
    H=[B[i][j] for i,j in enumerate(pat)]
    if all(dist(a,b)>=3 for a,b in combinations(H,2)):allowed.append(pat)
assert allowed==[(0,)*6,(1,)*6,(2,)*6]
for i in range(6):
    for j in range(3):
        assert mul(-1,B[i][j])==B[(i+3)%6][j]
# Non-axis clip chains can continue only by the same turn; then three
# holes close a triangle. Axis contacts are reciprocal two-cycles.
for i in range(6):
    for turn in (-1,1):
        h1=B[i][turn+1];i1=(i+turn+3)%6
        for turn2 in (-1,0,1):
            h2=add(h1,B[i1][turn2+1])
            assert (dist(h2,(0,0))>=3)==(turn2==turn)
        h2=add(h1,B[i1][turn+1]);i2=(i1+turn+3)%6
        assert add(h2,B[i2][turn+1])==(0,0)
        assert (i2+turn+3)%6==i

if __name__=='__main__':
    import time
    for k in (20,40,80,160,320,640,1280,2560,5120,10240):
        ok,rad,err=central(k)
        print('central',k,ok,err/S,flush=True)
        if ok:break
    assert ok
    start=time.monotonic();todo=[((I(0,3*S),)*3,0)];ct=Counter();maxdepth=0
    while todo:
        t,depth=todo.pop();maxdepth=max(maxdepth,depth)
        if t[0].l>t[1].h or t[1].l>t[2].h or t[0].l>t[2].h:
            ct['order']+=1;continue
        if all((x-T).maxabs()<=rad for x in t):
            ct['central']+=1;continue
        try:
            val,_=eval_box(t)
            if val.l>=0:
                ct['positive']+=1;continue
        except ValueError:pass
        try:
            val,_=eval_box(t,True)
            center=tuple(I((x.l+x.h)//2,(x.l+x.h)//2) for x in t)
            cv,_=eval_box(center)
            bound=cv+sum((val.g[j]*(t[j]-center[j]) for j in range(3)),ZERO)
            if bound.l>=0:
                ct['mean_value']+=1;continue
        except ValueError:pass
        assert depth<100,(t,ct)
        a=max(range(3),key=lambda j:t[j].h-t[j].l)
        lo,hi=t[a].l,t[a].h;mid=(lo+hi)//2
        assert lo<mid<hi
        for x in [I(lo,mid),I(mid,hi)]:
            q=list(t);q[a]=x;todo.append((tuple(q),depth+1))
        ct['split']+=1
        if ct['split']%10000==0:print(ct,len(todo),maxdepth,time.monotonic()-start,flush=True)
    print('PASS',ct,'maxdepth',maxdepth,'seconds',time.monotonic()-start,flush=True)
