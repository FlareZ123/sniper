#!/usr/bin/env python3
"""Exact rational cover for the four-bundle path full five-group gate."""
from fractions import Fraction as Q
from match_cert import I
import argparse

def gate(h,i,j,alpha):
    # Gate applies when 2h<1. The union incidence count is at most alpha.
    if h.hi>=Q(1,2):return False
    u=min(alpha,h.hi+i.hi+j.hi)
    lhs=(1-u)**2*(1-2*h.hi)
    # Maximum of (1-h)(alpha-h) over h in [0,alpha] occurs at lower h.
    r=(1-h.lo)*(alpha-h.lo)-i.lo*i.lo-j.lo*j.lo
    rhs=2*h.hi*max(0,r)
    return lhs>=rhs

def certify(alpha=Q(79,100),cap=5000000):
    init=(I(0,alpha),)*4
    stack=[(init,0)];n=0;depth=0;why=[0]*7
    zero=I(0)
    while stack:
        box,dep=stack.pop();n+=1;depth=max(dep,depth)
        if n>cap:raise RuntimeError(('node cap',n,len(stack),depth,box))
        lo=sum(x.lo for x in box)
        if lo>alpha:why[0]+=1;continue
        box=tuple(I(x.lo,min(x.hi,alpha-lo+x.lo)) for x in box)
        h,g,j,l=box
        # Reverse the path if necessary, so h+g<=j+l.
        if h.lo+g.lo>j.hi+l.hi:why[0]+=1;continue
        # Also each half <=alpha/2 for the smaller half.
        if h.lo+g.lo>alpha/2:why[0]+=1;continue
        h=I(h.lo,min(h.hi,alpha/2-g.lo));g=I(g.lo,min(g.hi,alpha/2-h.lo))
        box=(h,g,j,l)
        # Gate with exact actual k<=alpha; this relaxation retains all solutions.
        if gate(h,g,zero,alpha):why[1]+=1;continue
        if gate(g,h,j,alpha):why[2]+=1;continue
        if gate(j,g,l,alpha):why[3]+=1;continue
        if gate(l,j,zero,alpha):why[4]+=1;continue
        # Weighted zero residual and resistance triangle:
        # (h+g)(j+l)+h^2+l^2 < k^2-k/2, in D units.
        # k>=1/2 by the tree cut condition, so k^2-k/2 is increasing.
        khi=min(alpha,h.hi+g.hi+j.hi+l.hi)
        if (h.lo+g.lo)*(j.lo+l.lo)+h.lo*h.lo+l.lo*l.lo >= khi*khi-khi/2:
            why[5]+=1;continue
        axis=max(range(4),key=lambda q:box[q].width());z=box[axis]
        if z.width()==0:raise RuntimeError(('unclosed point',box))
        mid=(z.lo+z.hi)/2;a=list(box);b=list(box);a[axis]=I(z.lo,mid);b[axis]=I(mid,z.hi)
        stack.append((tuple(b),dep+1));stack.append((tuple(a),dep+1));why[6]+=1
        if n%100000==0:print('progress',n,'depth',depth,'pending',len(stack),'gates',why,flush=True)
    print('PASS path',f'alpha={alpha}',f'nodes={n}',f'depth={depth}',f'gates={why}',flush=True)
    return n,depth,why
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--alpha',default='79/100');p.add_argument('--cap',type=int,default=5000000);a=p.parse_args();certify(Q(a.alpha),a.cap)
