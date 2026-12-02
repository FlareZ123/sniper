#!/usr/bin/env python3
"""Rigorous rectangular comparison certificates for two-level star ratios.

Proof arithmetic: Python decimal contexts with directed rounding, correctly rounded
ln/exp padded by one representable neighbor. Floats only select feasible witnesses.
No external dependency. Run without -O. See accompanying mathematical note.
"""
from decimal import Decimal as D, Context, ROUND_FLOOR, ROUND_CEILING, ROUND_HALF_EVEN
from functools import lru_cache
import argparse, time

LO=Context(prec=32,rounding=ROUND_FLOOR)
HI=Context(prec=32,rounding=ROUND_CEILING)
NE=Context(prec=32,rounding=ROUND_HALF_EVEN)
Z=D(0); O=D(1); TWO=D(2)

class I:
    __slots__=('l','h')
    def __init__(self,l,h=None):
        self.l=D(l); self.h=self.l if h is None else D(h)
        assert self.l<=self.h
    def __add__(a,b):
        if not isinstance(b,I):b=I(b)
        return I(LO.add(a.l,b.l),HI.add(a.h,b.h))
    __radd__=__add__
    def __neg__(a):return I(a.h.copy_negate(),a.l.copy_negate())
    def __sub__(a,b):return a+-asI(b)
    def __rsub__(a,b):return asI(b)+-a
    def __mul__(a,b):
        b=asI(b)
        pairs=((a.l,b.l),(a.l,b.h),(a.h,b.l),(a.h,b.h))
        return I(min(LO.multiply(x,y) for x,y in pairs),max(HI.multiply(x,y) for x,y in pairs))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=asI(b);assert b.l>0 or b.h<0
        return a*I(LO.divide(O,b.h),HI.divide(O,b.l))
    def __rtruediv__(a,b):return asI(b)/a
    def absmax(a):return max(a.l.copy_abs(),a.h.copy_abs())
    def __repr__(a):return f'[{a.l},{a.h}]'

def asI(x):return x if isinstance(x,I) else I(x)

@lru_cache(maxsize=300000)
def logpoint(t):
    assert t>0
    if t==1:return I(0)
    c=NE.ln(t)
    return I(NE.next_minus(c),NE.next_plus(c))

def log_interval(t):
    assert t.l>0
    return I(logpoint(t.l).l,logpoint(t.h).h)

@lru_cache(maxsize=300000)
def powpoint(t,p):
    assert t>=0 and p>0
    if t==0:return I(0)
    if t==1:return I(1)
    q=logpoint(t)*I(p)
    return I(NE.next_minus(NE.exp(q.l)),NE.next_plus(NE.exp(q.h)))

def power(t,p):
    assert t.l>=0 and p.l>0
    return I(powpoint(t.l,p.h if t.l<1 else p.l).l,
             powpoint(t.h,p.l if t.h<1 else p.h).h)

def power_log(t,p,tp):
    # t^p log t is extended continuously at 0. For 0<=t<=1,
    # -t^p log t <= 1/(ep) < 1/p. The crude bound at zero is enough.
    if t.l==0:
        if t.h==0:return I(0)
        assert t.h<=1
        return I(LO.divide(D(-1),p.l),Z)
    return tp*log_interval(t)

def ratio(u,v,p,x,derivatives=False):
    # u positive leaves, v negative leaves, c=-x, arithmetic mean zero.
    assert u>0 and v>0 and p.l>1 and Z<=x.l<=x.h<=O
    a=(v+x)/u; b=(v+(u+1)*x)/u; y=1-x
    ap=power(a,p);bp=power(b,p);xp=power(x,p);yp=power(y,p)
    N=u*ap+v+xp; Den=u*bp+v*yp
    R=N/Den
    if not derivatives:return R
    e=p-1
    Nx=p*(power(a,e)+power(x,e))
    Dx=p*((u+1)*power(b,e)-v*power(y,e))
    Np=u*power_log(a,p,ap)+power_log(x,p,xp)
    Dp=u*power_log(b,p,bp)+v*power_log(y,p,yp)
    return R,(Np-R*Dp)/Den,(Nx-R*Dx)/Den

def midpoint(a,b):
    # all subdivision endpoints are finite decimals with at most 28
    # significant fractional digits. Check that the computed midpoint is exact.
    s=NE.add(a,b);m=NE.divide(s,TWO)
    assert LO.add(a,b)==HI.add(a,b) and LO.divide(s,TWO)==HI.divide(s,TWO)
    return m

def radius(a,b):return HI.divide(HI.subtract(b,a),TWO)

@lru_cache(maxsize=100000)
def witness(u,v,p):
    # Heuristic only. Actual rational w is always checked by intervals.
    p=float(p)
    def f(x):
        a=(v+x)/u;b=(v+(u+1)*x)/u
        return (u*a**p+v+x**p)/(u*b**p+v*(1-x)**p)
    l=0.;h=1.
    for _ in range(52):
        a=(2*l+h)/3;b=(l+2*h)/3
        if f(a)>f(b):h=b
        else:l=a
    w=D(str(round((l+h)/2,12)))
    assert Z<w<O
    return w

@lru_cache(maxsize=100000)
def winner(u,v,pl,ph):
    p0=midpoint(pl,ph);w=witness(u,v,p0)
    R,Rp,_=ratio(u,v,I(pl,ph),I(w),True)
    R0=ratio(u,v,I(p0),I(w))
    return w,R,Rp,R0

def compare(n,kw,kc,pl,ph,upper=False, max_nodes=100000):
    # Prove at every p in [pl,ph] and every x in [0,1] that a
    # feasible kw-vector strictly beats the competing kc-vector.
    m=n-1
    uw,vw=(m-kw,kw) if upper else (kw,m-kw)
    uc,vc=(m-kc,kc) if upper else (kc,m-kc)
    stack=[(pl,ph,Z,O,0)];nodes=0;depth=0;min_margin=None
    while stack:
        a,b,l,h,d=stack.pop();nodes+=1;depth=max(depth,d)
        assert nodes<=max_nodes and d<=60,(n,kw,kc,a,b,l,h,nodes,d)
        p=I(a,b);x=I(l,h);p0=midpoint(a,b);x0=midpoint(l,h)
        w,Rw,Rwp,Rw0=winner(uw,vw,a,b)
        Rc,Rcp,Rcx=ratio(uc,vc,p,x,True)
        direct=LO.subtract(Rw.l,Rc.h)
        if direct>0:
            margin=direct
        else:
            Rc0=ratio(uc,vc,I(p0),I(x0))
            center=LO.subtract(Rw0.l,Rc0.h)
            if center<=0:
                raise AssertionError(('nonpositive center',n,kw,kc,p0,x0,w,center))
            bp=HI.multiply((Rwp-Rcp).absmax(),radius(a,b))
            bx=HI.multiply(Rcx.absmax(),radius(l,h))
            margin=LO.subtract(LO.subtract(center,bp),bx)
            if margin<=0:
                if a<b and bp>bx:
                    assert a<p0<b
                    stack.append((p0,b,l,h,d+1));stack.append((a,p0,l,h,d+1))
                else:
                    assert l<x0<h
                    stack.append((a,b,x0,h,d+1));stack.append((a,b,l,x0,d+1))
                continue
        min_margin=margin if min_margin is None else min(min_margin,margin)
    return nodes,depth,min_margin

def certify(pl,ph,N,verbose=True):
    upper=pl>2;assert (ph<2 or upper) and pl<=ph and pl>1
    stats=[0,0,0,None]
    for n in range(4,N+2):
        cases=[(1,k) for k in range(2,(n-1)//2+1)] if n<=N else [(2,1)]
        for kw,kc in cases:
            nodes,depth,margin=compare(n,kw,kc,pl,ph,upper)
            stats[0]+=1;stats[1]+=nodes;stats[2]=max(stats[2],depth)
            stats[3]=margin if stats[3] is None else min(stats[3],margin)
        if verbose:print('n',n,'cumulative',stats,flush=True)
    print('PASS',pl,ph,'N*',N,'comparisons,nodes,maxdepth,minmargin',stats,flush=True)
    return stats


def check_x_sign(u,v,pl,ph,xl,xh,sign,max_nodes=100000):
    """Strict sign of R_x over a closed p,x rectangle."""
    stack=[(pl,ph,xl,xh,0)];nodes=0;depth=0;min_margin=None
    while stack:
        a,b,l,h,d=stack.pop();nodes+=1;depth=max(depth,d)
        assert nodes<=max_nodes and d<=60,(u,v,a,b,l,h,nodes,d)
        dx=ratio(u,v,I(a,b),I(l,h),True)[2]
        margin=dx.l if sign>0 else dx.h.copy_negate()
        if margin>0:
            min_margin=margin if min_margin is None else min(min_margin,margin)
            continue
        p0=midpoint(a,b);x0=midpoint(l,h)
        dp0=ratio(u,v,I(p0),I(x0),True)[2]
        assert (dp0.l if sign>0 else dp0.h.copy_negate())>0,('wrong derivative sign',u,v,p0,x0,dp0)
        if a<b and HI.multiply(D(4),HI.subtract(b,a))>HI.subtract(h,l):
            assert a<p0<b
            stack.extend([(a,p0,l,h,d+1),(p0,b,l,h,d+1)])
        else:
            assert l<x0<h
            stack.extend([(a,b,l,x0,d+1),(a,b,x0,h,d+1)])
    return nodes,depth,min_margin


def monotone_crossing(n,pl,ph,x1,x2,sign,upper=False):
    # For all p in interval, localize every maximizer for k=1,2,
    # and bound difference of partial p derivatives uniformly.
    m=n-1;stats=[]
    uv=[]
    for k,window in [(1,x1),(2,x2)]:
        u,v=(m-k,k) if upper else (k,m-k);uv.append((u,v))
        l,h=window
        assert 0<l<h<1
        stats.append(check_x_sign(u,v,pl,ph,Z,l,+1))
        stats.append(check_x_sign(u,v,pl,ph,h,O,-1))
    d1=ratio(*uv[0],I(pl,ph),I(*x1),True)[1]
    d2=ratio(*uv[1],I(pl,ph),I(*x2),True)[1]
    diff=d2-d1
    assert (diff.l if sign>0 else diff.h.copy_negate())>0,(n,pl,ph,diff)
    print('CROSSING',n,pl,ph,'derivative',diff,'localization',stats,flush=True)
    return stats,diff


def phase():
    pl,ph=D('1.35'),D('1.8')
    stats=[]
    for n in range(4,18):
        for k in range(2,(n-1)//2+1):
            stats.append(compare(n,1,k,pl,ph))
    for k in range(3,9):
        stats.append(compare(18,1,k,pl,ph))
    stats.append(compare(19,2,1,pl,ph))
    print('BASE',len(stats),sum(s[0] for s in stats),max(s[1] for s in stats),min(s[2] for s in stats),flush=True)
    for kw,kc,a,b in [(1,2,'1.35','1.4491'),(2,1,'1.4492','1.75876'),(1,2,'1.75877','1.8')]:
        print('PHASE',a,b,kw,compare(18,kw,kc,D(a),D(b)),flush=True)
    monotone_crossing(18,D('1.4491'),D('1.4492'),(D('.9670'),D('.9672')),(D('.9121'),D('.9124')),1)
    monotone_crossing(18,D('1.75876'),D('1.75877'),(D('.56912'),D('.56916')),(D('.44127'),D('.44132')),-1)
    print('PHASE PASS',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--plateau',nargs=3,metavar=('LOW','HIGH','N'))
    args=ap.parse_args()
    t=time.monotonic()
    if args.plateau:
        a,b,n=args.plateau;certify(D(a),D(b),int(n))
    else:
        phase()
    print('elapsed seconds',time.monotonic()-t)
