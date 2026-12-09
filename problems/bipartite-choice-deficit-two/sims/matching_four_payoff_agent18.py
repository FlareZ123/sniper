#!/usr/bin/env python3
"""Exact scalar certificates for the four-mark matching-conflict bound.
All interval endpoints and comparisons are rational. No sampling premise."""
from fractions import Fraction as Q
from collections import Counter

ZERO=Q(0); ONE=Q(1); HALF=Q(1,2)
K=Q(193,576); DELTA=K-Q(1,3)

def qmin(c,d,lo,hi):
    """Minimum of y*y-c*y+d on a closed interval."""
    if lo>hi:
        return None
    y=max(lo,min(hi,c/2))
    return y*y-c*y+d

def inner_box(rl,rh,al,ah):
    # 1/2 <= a <= r <= 1; tighten feasible box.
    if al>rh:
        return 'outside'
    rl=max(rl,al); ah=min(ah,rh)
    # M=max(r^2/3-r^3/27,(2*r*a-a^2)/3), nondecreasing
    # in both coordinates on 0<=a<=r. (rl,al) is feasible.
    ml=max(rl*rl/3-rl**3/27,(2*rl*al-al*al)/3)
    ch=rh*rh*(6-rh)/24
    assert 0<=ch<1
    # M-r*y+y^2-c min(M,a-y) increases in M and decreases
    # in r,c,a whenever 0<=y<=a; relax y to [0,ah].
    t=max(ZERO,min(ah,ah-ml))
    lows=[]
    if ah>=ml:
        lows.append(qmin(rh,(1-ch)*ml,ZERO,t))
    lows.append(qmin(rh-ch,ml-ch*ah,t,ah))
    if min(lows)>=0:
        return 'certified'
    return None

def inner():
    stack=[(HALF,ONE,HALF,ONE,0)];stats=Counter();depth=0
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
    print('inner exact',dict(stats),'max depth',depth)

def G(s): return (2+s)**3/27

def Dlow(sl,sh,tl):
    return min(K*sl,DELTA+sl**3/3+min((1-sh)*tl*tl/3,(1-sh)**4/27))

def clow(sl,th):
    return max(ZERO,(sl+sl*sl)/3-DELTA-min(th*th/3,(1-sl)**3/27))

def outer_box(xl,xh,yl,yh):
    if xl>yh or xl+yl>HALF:
        return 'outside'
    yl=max(yl,xl)
    xh=min(xh,yh,HALF-yl)
    yh=min(yh,HALF-xl)
    if xl>xh or yl>yh:
        return 'outside'
    # G/G active: handled analytically by convexity, including equality.
    if ((1-xl)**3<=9*yl*yl and (1-yl)**3<=9*xl*xl and G(xl)>=K and G(yl)>=K):
        return 'analytic'
    bl=xl+yl;bh=min(HALF,xh+yh)
    dx=Dlow(xl,xh,yl);dy=Dlow(yl,yh,xl)
    h=bh*bh/3-DELTA*(1+bl)-xl*clow(xl,yh)-yl*clow(yl,xh)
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
    print('outer exact',dict(stats),'max depth',depth)

if __name__=='__main__':
    inner();outer()
