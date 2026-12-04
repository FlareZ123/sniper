#!/usr/bin/env python3
"""Exact scalar checks for sharp matching-conflict four-mark theorem.
Uses rational rectangle bounds, not sampling or floating-point solvers."""
from fractions import Fraction as Q
from collections import Counter

ZERO=Q(0); HALF=Q(1,2); RMAX=Q(17,20); ZMIN=Q(3,20)
K=Q(343,1024); DELTA=K-Q(1,3)

def qmin(c,d,lo,hi):
    assert lo<=hi
    y=max(lo,min(hi,c/2))
    return y*y-c*y+d

def inner_box(rl,rh,al,ah):
    if al>rh:
        return 'outside'
    rl=max(rl,al); ah=min(ah,rh)
    ml=max(rl*rl/3-rl**3/24,(2*rl*al-al*al)/3)
    ch=rh*rh/4
    assert 0<=ch<1 and 0<=ml<=ah
    t=ah-ml
    low1=qmin(rh,(1-ch)*ml,ZERO,t)
    low2=qmin(rh-ch,ml-ch*ah,t,ah)
    if min(low1,low2)>=0:
        return 'certified'
    return None

def inner():
    stack=[(HALF,RMAX,HALF,RMAX,0)];stats=Counter();depth=0
    while stack:
        rl,rh,al,ah,d=stack.pop();depth=max(depth,d)
        status=inner_box(rl,rh,al,ah)
        if status:
            stats[status]+=1;continue
        assert d<64,('inner unresolved',rl,rh,al,ah)
        if rh-rl>=ah-al:
            mid=(rl+rh)/2
            stack.extend([(rl,mid,al,ah,d+1),(mid,rh,al,ah,d+1)])
        else:
            mid=(al+ah)/2
            stack.extend([(rl,rh,al,mid,d+1),(rl,rh,mid,ah,d+1)])
        stats['split']+=1
    print('B-only inner exact',dict(stats),'max depth',depth)

def Dlow(sl,sh,tl):
    q=24 if sl>=ZMIN else 27
    return min(K*sl,DELTA+sl**3/3+min((1-sh)*tl*tl/3,(1-sh)**4/q))

def clow(sl,sh,th):
    q=24 if sh>=ZMIN else 27
    return max(ZERO,(sl+sl*sl)/3-DELTA-min(th*th/3,(1-sl)**3/q))

def outer_box(xl,xh,yl,yh):
    if xl>yh or xl+yl>HALF:
        return 'outside'
    yl=max(yl,xl)
    xh=min(xh,yh,HALF-yl)
    yh=min(yh,HALF-xl)
    if xl>xh or yl>yh:
        return 'outside'
    bl=xl+yl;bh=min(HALF,xh+yh)
    dx=Dlow(xl,xh,yl);dy=Dlow(yl,yh,xl)
    h=bh*bh/3-DELTA*(1+bl)-xl*clow(xl,xh,yh)-yl*clow(yl,yh,xh)
    assert dx>=0 and dy>=0
    if h<=0 or h*h<=4*dx*dy:
        return 'certified'
    return None

def outer():
    stack=[(ZERO,Q(1,4),ZERO,HALF,0)];stats=Counter();depth=0
    while stack:
        xl,xh,yl,yh,d=stack.pop();depth=max(depth,d)
        status=outer_box(xl,xh,yl,yh)
        if status:
            stats[status]+=1;continue
        assert d<64,('outer unresolved',xl,xh,yl,yh)
        if xh-xl>=yh-yl:
            mid=(xl+xh)/2
            stack.extend([(xl,mid,yl,yh,d+1),(mid,xh,yl,yh,d+1)])
        else:
            mid=(yl+yh)/2
            stack.extend([(xl,xh,yl,mid,d+1),(xl,xh,mid,yh,d+1)])
        stats['split']+=1
    print('B/B outer exact',dict(stats),'max depth',depth)

if __name__=='__main__':
    inner();outer()
