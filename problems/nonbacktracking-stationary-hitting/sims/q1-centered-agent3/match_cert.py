#!/usr/bin/env python3
"""Exact rational cover for unequal-degree two-bundle matching cuts.
All interval operations enclose their arguments. Closed boxes are bisected,
never discarded on a floating-point predicate. See proof for normalization.
"""
from fractions import Fraction as Q
from dataclasses import dataclass
import argparse

@dataclass(frozen=True, slots=True)
class I:
    lo: Q
    hi: Q
    def __init__(self, lo, hi=None):
        object.__setattr__(self,'lo',Q(lo)); object.__setattr__(self,'hi',Q(lo if hi is None else hi))
        assert self.lo <= self.hi
    def __add__(a,b):
        b=as_i(b); return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a):return I(-a.hi,-a.lo)
    def __sub__(a,b):return a+-as_i(b)
    def __rsub__(a,b):return as_i(b)+-a
    def __mul__(a,b):
        b=as_i(b); r=(a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi);return I(min(r),max(r))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=as_i(b); assert b.lo>0;return a*I(1/b.hi,1/b.lo)
    def __rtruediv__(a,b):return as_i(b)/a
    def sq(a):
        if a.lo>=0:return I(a.lo*a.lo,a.hi*a.hi)
        if a.hi<=0:return I(a.hi*a.hi,a.lo*a.lo)
        return I(0,max(a.lo*a.lo,a.hi*a.hi))
    def meet(a,lo,hi):
        lo=max(a.lo,lo);hi=min(a.hi,hi);return None if lo>hi else I(lo,hi)
    def width(a):return a.hi-a.lo

def as_i(x):return x if isinstance(x,I) else I(x)

def f_bounds(x,t):
    # F=x-2(1-t)x^2; increasing in t, concave in x.
    f=lambda z,T:z-2*(1-T)*z*z
    low=min(f(x.lo,t.lo),f(x.hi,t.lo))
    z=min(x.hi,max(x.lo,1/(4*(1-t.hi))))
    return I(low,f(z,t.hi))

def certify(alpha=Q(5,6),D0=30,max_nodes=5000000):
    r0=1-Q(2,D0)
    gamma=2*r0*(1-Q(2,D0)/(2-alpha))
    # h>D/4, a<2k imply x=h/a>1/(8alpha).
    xmin=1/(8*alpha)
    init=(I(xmin,alpha/2),I(0,alpha-2*xmin),I(0,1-1/(2*alpha)),I(0,Q(2,D0)))
    eps=2*alpha/D0
    widths=[z.width() for z in init]
    stack=[(init,0)]; n=0; depth=0; why=[0]*6
    while stack:
        box,dep=stack.pop();n+=1;depth=max(depth,dep)
        if n>max_nodes:raise RuntimeError(('node cap',n,len(stack),depth,box))
        x,delta,t,e=box
        # Domain 2x+delta<=alpha; contract by exact interval bounds.
        if 2*x.lo+delta.lo>alpha:why[0]+=1;continue
        x=x.meet(x.lo,(alpha-delta.lo)/2);delta=delta.meet(delta.lo,alpha-2*x.lo)
        y=x+delta
        sm=2*x+delta
        if (sm*(1-t)).hi<=Q(1,2):why[1]+=1;continue
        F=f_bounds(x,t)
        if F.lo<=0:raise RuntimeError('unexpected F sign')
        den=2*y.sq()*(1-e)-e*F
        # On domain y>=x>=xmin and F<=x, den>=x*(2*x*(1-e.hi)-e.hi)>0.
        dlo=x.lo*(2*x.lo*(1-e.hi)-e.hi)
        assert dlo>0
        den=I(max(den.lo,dlo),den.hi)
        q=1-(1-e)*delta*(2*(1-t)*sm-1)/den
        q=q.meet(Q(0),Q(1))
        if q is None or q.hi==0:why[2]+=1;continue
        yq=y*q
        if yq.lo>Q(1,2):why[2]+=1;continue
        yq=I(yq.lo,min(yq.hi,Q(1,2)))
        if (x*(1-t)+y*(q-t)).hi<=Q(1,2):why[1]+=1;continue
        w=(1-e)/F;u=(1-e)/x;v=(1-e*q)/y
        S=w-u-v
        L=gamma*(1/(1-x)+q/(1-yq))
        if S.hi<L.lo:why[3]+=1;continue
        # Each intrinsic shore resistance is at least L/2 and their sum S.
        shi=min(S.hi-L.lo/2,w.hi/2)
        if shi<=0:why[3]+=1;continue
        rmax=shi*(1-shi/w.hi)
        # q-e*q^2/2 increasing in q in [0,1]; min boundary functional
        # >= min boundary phi - r/4. Compare to separator upper bound.
        lower=q.lo-e.hi*q.lo*q.lo/2-rmax/4
        if lower>eps+4*t.hi:why[4]+=1;continue
        # Need actual a>=D0, e=2/a; a/D^2<=2alpha/D0 already used.
        # Exact bisect widest normalized axis.
        box=(x,delta,t,e)
        axis=max(range(4),key=lambda j:box[j].width()/widths[j])
        z=box[axis];mid=(z.lo+z.hi)/2
        if z.width()==0:raise RuntimeError(('unclosed point',box,lower,eps+4*t.hi))
        a=list(box);b=list(box);a[axis]=I(z.lo,mid);b[axis]=I(mid,z.hi)
        stack.append((tuple(b),dep+1));stack.append((tuple(a),dep+1));why[5]+=1
        if n%100000==0:print('progress',n,'depth',depth,'pending',len(stack),'gates',why,flush=True)
    print('PASS',f'alpha={alpha}',f'D0={D0}',f'nodes={n}',f'depth={depth}',f'gates={why}',flush=True)
    return n,depth,why

def certify_common(alpha=Q(17,20),D0=100,max_nodes=5000000):
    init=(I(Q(3,8),alpha/2),I(0,1-Q(3,4)/alpha))
    eps=4*alpha/(3*D0)
    widths=[z.width() for z in init]
    stack=[(init,0)];n=0;depth=0;why=[0]*3
    while stack:
        box,dep=stack.pop();n+=1;depth=max(dep,depth)
        if n>max_nodes:raise RuntimeError(('node cap',n,len(stack),depth,box))
        x,t=box
        # All shore segments >= R/h, so w>=4. w increases in x,
        # decreases in t. Upper bound gives an upper resistance cap.
        w=1/(1-2*x.hi*(1-t.lo))
        if w<4:why[0]+=1;continue
        shi=min(w-3,w/2)
        rmax=shi*(1-shi/w)/x.lo
        # normalized F = 1-e/2-(1-e)*r/4, e=2/d in [0,2/D0].
        lower=1-rmax/4+min(Q(0),Q(2,D0)*(rmax/4-Q(1,2)))
        if lower>eps+4*t.hi:why[1]+=1;continue
        axis=max(range(2),key=lambda j:box[j].width()/widths[j])
        z=box[axis];mid=(z.lo+z.hi)/2
        if z.width()==0:raise RuntimeError(('unclosed point',box))
        a=list(box);b=list(box);a[axis]=I(z.lo,mid);b[axis]=I(mid,z.hi)
        stack.append((tuple(b),dep+1));stack.append((tuple(a),dep+1));why[2]+=1
    print('PASS common',f'alpha={alpha}',f'D0={D0}',f'nodes={n}',f'depth={depth}',f'gates={why}',flush=True)
    return n,depth,why

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--alpha',default='5/6');p.add_argument('--D0',type=int,default=30);p.add_argument('--cap',type=int,default=5000000);p.add_argument('--common',action='store_true');a=p.parse_args();(certify_common if a.common else certify)(Q(a.alpha),a.D0,a.cap)
