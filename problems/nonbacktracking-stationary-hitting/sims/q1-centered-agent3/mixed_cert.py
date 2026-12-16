#!/usr/bin/env python3
"""Exact rational cover for a two-bundle star plus an isolated bundle.
Uses five-group resistance gates, cut residual geometry in the common-degree
case, and Rayleigh shorting bounds. No floating-point predicates.
"""
from fractions import Fraction as Q
from match_cert import I
import argparse

def leaf(v,i,x,a,alpha,eta):
    # Strict necessary: (a-2v)(a-x)^2 < 2(v+eta(a-1)) B,
    # where B=(k-v)(a-v)-i^2, relaxed k<=alpha.
    left=(a-2*v)*(a-x).sq()
    right=2*(v+eta*(a-1))*((alpha-v)*(a-v)-i.sq())
    return left.lo>=right.hi

def iso(g,x,b,eta):
    # Exact cancellation for an isolated bundle; k-g=x.
    return ((b-g)*(b-2*g)).lo >= (2*(g+eta*(b-1))*x).hi

def certify(alpha=Q(79,100),D0=40,same=False,cap=5000000):
    e=Q(1,D0);eta=Q(1,D0-2);r0=1-2*e
    # g>D/4 by the isolated-bundle gate, x=h+j<=alpha-g,
    # h<=x/2. Upper degree bounds from the weak five-group energy.
    init=(I(0,alpha-Q(1,4)), I(0,(alpha-Q(1,4))/2), I(Q(1,4),alpha),
          I(1,2*alpha if same else 8*alpha/r0))
    if not same:init+= (I(1,2*alpha/r0),)
    widths=[v.width() for v in init]
    stack=[(init,0)];n=0;depth=0;why=[0]*8
    while stack:
        box,dep=stack.pop();n+=1;depth=max(dep,depth)
        if n>cap:raise RuntimeError(('node cap',n,len(stack),depth,box,why))
        x,h,g,a=box[:4];b=a if same else box[4]
        if x.lo+g.lo>alpha or 2*h.lo>x.hi:why[0]+=1;continue
        x=x.meet(max(x.lo,2*h.lo),alpha-g.lo)
        if x is None:why[0]+=1;continue
        g=g.meet(g.lo,alpha-x.lo);h=h.meet(h.lo,x.hi/2)
        assert g is not None and h is not None
        j=x-h;j=I(max(j.lo,h.lo,0),min(j.hi,x.hi-h.lo))
        a=a.meet(max(Q(1),2*x.lo,2*g.lo if same else Q(1)),a.hi)
        if a is None:why[0]+=1;continue
        b=a if same else b.meet(max(Q(1),2*g.lo),b.hi)
        if b is None:why[0]+=1;continue
        if (2*x/a+2*g/b).hi<=1:why[0]+=1;continue
        # First use degree-independent refined gate (d>=D).
        if leaf(h,j,x,I(1),alpha,Q(0)):why[1]+=1;continue
        if leaf(h,j,x,a,alpha,eta):why[2]+=1;continue
        if leaf(j,h,x,a,alpha,eta):why[3]+=1;continue
        if iso(g,x,b,eta):why[4]+=1;continue
        if x.hi==0:why[0]+=1;continue
        # a-x,b-g>0, even with interval dependency, by port degree.
        A=a-x;A=I(max(A.lo,a.lo/2),A.hi)
        B=b-g;B=I(max(B.lo,b.lo/2),B.hi)
        C=2*a-x;C=I(max(C.lo,3*a.lo/2),C.hi)
        # Cross multiplication avoids denominators x and b-2g near zero.
        if same:
            if x.hi<=g.lo:why[5]+=1;continue
            x=x.meet(g.lo,x.hi)
            if x is None:why[5]+=1;continue
            g=g.meet(g.lo,x.hi)
            assert g is not None
            rho=1-e*(a-1)/(a-2*e)
            rho=I(max(rho.lo,1-e),min(rho.hi,Q(1)))
            # Necessary hj*r_d/R < (1-a/(2k))*(x^2-g^2).
            if (h*j*rho).lo>=((1-a/(2*alpha))*(x.sq()-g.sq())).hi:
                why[5]+=1;continue
            # After deleting the isolated bundle, common-degree shore bounds.
            if ((b-2*g)*(rho*x*(1/A+1/B)+1)).lo >= (2*x).hi:
                why[6]+=1;continue
        else:
            # Unequal degrees: at most one direct edge u-w, at most two
            # direct edges from z to the shorted pair of star leaves.
            Sa=1/(e+A*B/(A+B));Sb=1/(2*e+B*C/(B+C))
            if ((b-2*g)*(x*(Sa+Sb)+1)).lo >= (2*x*(1+2*eta*(1-1/b))).hi:
                why[6]+=1;continue
        box=(x,h,g,a) if same else (x,h,g,a,b)
        axis=max(range(len(box)),key=lambda i:box[i].width()/widths[i]);z=box[axis]
        if z.width()==0:raise RuntimeError(('unclosed point',box))
        mid=(z.lo+z.hi)/2;u=list(box);v=list(box);u[axis]=I(z.lo,mid);v[axis]=I(mid,z.hi)
        stack.append((tuple(v),dep+1));stack.append((tuple(u),dep+1));why[7]+=1
        if n%100000==0:print('progress',n,'depth',depth,'pending',len(stack),'gates',why,flush=True)
    print('PASS mixed',f'alpha={alpha}',f'D0={D0}',f'same={same}',f'nodes={n}',f'depth={depth}',f'gates={why}',flush=True)
    return n,depth,why
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--alpha',default='79/100');p.add_argument('--D0',type=int,default=40);p.add_argument('--same',action='store_true');p.add_argument('--cap',type=int,default=5000000);a=p.parse_args();certify(Q(a.alpha),a.D0,a.same,a.cap)
