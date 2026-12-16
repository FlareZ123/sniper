"""Exact outward-rounded interval certificate for the fractional Zagreb phase.

No floating-point sign is trusted. Floating point is only a seed for verified
root brackets. Every accepted closed exponent box is justified by fixed-point
integer arithmetic, with explicit series tails; analytic bridges in manuscript.
"""
from dataclasses import dataclass
from functools import lru_cache
from fractions import Fraction as F
from math import factorial, log, expm1, exp
import argparse
import time
S = 1 << 80

def ceildiv(n, d): return -((-n) // d)

@dataclass(frozen=True)
class I:
    lo: int
    hi: int
    def __post_init__(self): assert self.lo <= self.hi
    @staticmethod
    def of(x):
        if isinstance(x, I): return x
        f = F(x); return I(f.numerator*S//f.denominator,ceildiv(f.numerator*S,f.denominator))
    def __add__(x,y):
        y=I.of(y);return I(x.lo+y.lo,x.hi+y.hi)
    __radd__=__add__
    def __neg__(x):return I(-x.hi,-x.lo)
    def __sub__(x,y):return x+-I.of(y)
    def __rsub__(x,y):return I.of(y)+-x
    def __mul__(x,y):
        y=I.of(y);v=[a*b for a in (x.lo,x.hi) for b in (y.lo,y.hi)]
        return I(min(v)//S,ceildiv(max(v),S))
    __rmul__=__mul__
    def reciprocal(x):
        if x.hi<0:return -(-x).reciprocal()
        assert x.lo>0,x
        return I(S*S//x.hi,ceildiv(S*S,x.lo))
    def __truediv__(x,y):return x*I.of(y).reciprocal()
    def __rtruediv__(x,y):return I.of(y)*x.reciprocal()
    def approx(x):return (x.lo/S,x.hi/S)
    def mid(x):return (x.lo+x.hi)/(2*S)

def pt(n):return I(n,n)
ZERO=I.of(0);ONE=I.of(1);TWO=I.of(2)
# 2*sum_{k=0}^{31} y^(2k+1)/(2k+1), 0<=y<=1/3.
assert F(2,3**65)*F(9,65*8)<F(1,S)
def log_series(y):
    assert y.lo>=0 and y.hi<=ceildiv(S,3)
    p=y;y2=y*y;t=ZERO
    for k in range(32):t=t+p/(2*k+1);p=p*y2
    t=2*t;return I(t.lo,t.hi+1)
LOG2=log_series(I.of(F(1,3)))
@lru_cache(maxsize=300000)
def log_point(n):
    assert n>0
    d=S;k=0
    while n<d:n*=2;k-=1
    while n>=2*d:d*=2;k+=1
    return log_series(I.of(F(n-d,n+d)))+k*LOG2

def ln(x):
    x=I.of(x);assert x.lo>0,x
    return I(log_point(x.lo).lo,log_point(x.hi).hi)

# exp reduced to [0,1/2]; through degree 26 positive tail < 2^-80.
assert F(2,2**27*factorial(27))<F(1,S)
@lru_cache(maxsize=300000)
def exp_point(n):
    if n<0:return exp_point(-n).reciprocal()
    d=S;k=0
    while 2*n>d:d*=2;k+=1
    y=I.of(F(n,d));p=ONE;t=ONE
    for j in range(1,27):p=p*y/j;t=t+p
    t=I(t.lo,t.hi+1)
    for _ in range(k):t=t*t
    return t

def iexp(x):
    x=I.of(x);return I(exp_point(x.lo).lo,exp_point(x.hi).hi)

def power(t,a):return iexp(I.of(a)*ln(t))

# E(z)=integral_0^1 exp(z*u) du, E'(z)=integral_0^1 u exp(z*u) du.
# Both increasing on R. For |z|<=1/2 their absolute series tails after
# degree 26 are bounded by the exponential tail above.
@lru_cache(maxsize=300000)
def er_point(n,der=False):
    z=pt(n)
    if abs(n)<=S//2:
        p=ONE;t=I.of(F(1,2)) if der else ONE
        for k in range(1,27):
            p=p*z/k
            t=t+p/(k+2 if der else k+1)
        return I(t.lo-1,t.hi+1)
    e=exp_point(n)
    return ((z-1)*e+1)/(z*z) if der else (e-1)/z

def er(z,der=False):
    z=I.of(z);return I(er_point(z.lo,der).lo,er_point(z.hi,der).hi)

# p_a(t)=(t^a-1)/a; at a=0 p=log(t).
# It is increasing in t and in a, for all t>0. Its a derivative is
# nonnegative and increases in (a,t) for t>=1, decreases for t<=1.
@lru_cache(maxsize=400000)
def p_point(an,tn,der=False):
    l=log_point(tn);z=pt(an)*l
    return l*l*er(z,True) if der else l*er(z)

def p(a,t):
    a=I.of(a);t=I.of(t);assert t.lo>0
    return I(p_point(a.lo,t.lo).lo,p_point(a.hi,t.hi).hi)

def pa(a,t):
    a=I.of(a);t=I.of(t);assert t.lo>0
    if t.hi<=S:return I(max(0,p_point(a.hi,t.hi,True).lo),p_point(a.lo,t.lo,True).hi)
    if t.lo>=S:return I(max(0,p_point(a.lo,t.lo,True).lo),p_point(a.hi,t.hi,True).hi)
    return I(0,max(p_point(a.lo,t.lo,True).hi,p_point(a.hi,t.hi,True).hi))

def station(a,q):return (1-1/q)*p(a,q+1)-1

def pf(a,t):return log(t) if a==0. else expm1(a*log(t))/a

def bisect_float(fun,l,h,increasing=True):
    for _ in range(64):
        m=(l+h)/2
        if (fun(m)>0)==increasing:h=m
        else:l=m
    return (l+h)/2

@lru_cache(maxsize=None)
def q_point(a):
    a=F(a);aa=float(a);A=I.of(a)
    seed=bisect_float(lambda q:(1-1/q)*pf(aa,q+1)-1,2.,64.)
    m=int(seed*S);rad=S>>34
    for _ in range(24):
        l=max(2*S,m-rad);h=m+rad
        if (l==2*S or station(A,pt(l)).hi<0) and station(A,pt(h)).lo>0:
            return I(l,h)
        rad*=2
    raise AssertionError(('q bracket',a,seed))

def q_interval(al,ah):return I(q_point(ah).lo,q_point(al).hi)

# Gains above the common 3P(x), normalized by |a| x^(a+1).
def U(a,q,w):return -w*p(a,w)+(q-1+w)*p(a,q+1-w)-q
def Ud(a,q,w):
    Q=q+1-w
    return -(1+a)*p(a,w)-1+p(a,Q)-(q-1+w)*power(Q,a-1)
def W(a,q,v):return -v*p(a,v)+(q-v)*p(a,q-v)-q
def Wd(a,q,v):return -(1+a)*(p(a,v)+p(a,q-v))-2

def root_box(a,q,which):
    aa=a.mid();qq=q.mid()
    if which=='U':
        def fun(w):
            Q=qq+1-w
            return -(1+aa)*pf(aa,w)-1+pf(aa,Q)-(qq-1+w)*Q**(aa-1)
        seed=bisect_float(fun,1e-12,1-1e-12,False);cap=S
        deriv=Ud
    else:
        def fun(v):return -(1+aa)*(pf(aa,v)+pf(aa,qq-v))-2
        seed=bisect_float(fun,1e-15,.2,False);cap=S//4
        deriv=Wd
    m=int(seed*S);rad=S>>30
    for _ in range(31):
        l=max(1,m-rad);h=min(cap-1,m+rad)
        if l>=h:return None
        try:
            dl,dh=deriv(a,q,pt(l)),deriv(a,q,pt(h))
            if dl.lo>0 and dh.hi<0:return I(l,h)
        except AssertionError:pass
        if l==1 or h==cap-1:return None
        rad*=2
    return None

def eta(a):
    # eta = ((1-a)/(1+a))^(1/a) = exp(-2*artanh(a)/a).
    # It decreases in |a|. Evaluate at exact |a| endpoints via the
    # rapidly convergent atanh ratio for |a|<=1/2, otherwise log division.
    a=I.of(a)
    l=0 if a.lo<=0<=a.hi else min(abs(a.lo),abs(a.hi));h=max(abs(a.lo),abs(a.hi))
    assert h<S
    return I(eta_point(h).lo,eta_point(l).hi)
@lru_cache(maxsize=300000)
def eta_point(n):
    a=pt(n)
    if n<=S//2:
        z=a*a;power_z=ONE;t=ONE
        # 48 terms, tail <= (1/4)^48/(97*(1-1/4)) < 2^-80.
        for k in range(1,48):power_z=power_z*z;t=t+power_z/(2*k+1)
        t=I(t.lo,t.hi+1)
        return iexp(-2*t)
    return iexp((ln(1-a)-ln(1+a))/a)
assert F(1,4**48)*F(4,97*3)<F(1,S)

# Envelope derivative in a, along the unique q root and interior optima.
def qprime(a,q):
    return -(1-1/q)*pa(a,q+1)/(p(a,q+1)/(q*q)+(1-1/q)*power(q+1,a-1))
def Uprime(a,q,w,qp):
    Q=q+1-w
    return -w*pa(a,w)+(q-1+w)*pa(a,Q)+qp*(p(a,Q)+(q-1+w)*power(Q,a-1)-1)
def Wprime(a,q,v,qp):
    Q=q-v
    return -v*pa(a,v)+Q*pa(a,Q)+qp*(p(a,Q)+power(Q,a)-1)

def Gmid(a,q):return U(a,q,I.of(F(1,2)))+p(a,I.of(F(1,2)))
def Gmidprime(a,q):
    return Uprime(a,q,I.of(F(1,2)),qprime(a,q))+pa(a,I.of(F(1,2)))

# Direct interval plus centered enclosure for W-U can make proofs much
# cheaper near the crossing. Only used when both interior roots certified.
def boxes(al,ah,needW=True):
    a=I(I.of(al).lo,I.of(ah).hi);q=q_interval(al,ah)
    w=root_box(a,q,'U');v=root_box(a,q,'W') if needW else None
    if w is None or (needW and v is None):return None
    return a,q,w,v

def branch_diff(a,q,w,v):return W(a,q,v)-U(a,q,w)
def diffprime(a,q,w,v):
    qp=qprime(a,q);return Wprime(a,q,v,qp)-Uprime(a,q,w,qp)

# Cover signs on complete closed rational intervals. For each task,
# acceptance means *every* exponent in the box has the asserted sign.
# Split until an exact interval evaluation proves the condition.
def check(al,ah,kind):
    a=I(I.of(al).lo,I.of(ah).hi);q=q_interval(al,ah)
    bal=-p(a,I.of(F(1,2)))
    if kind=='Gmid':return Gmid(a,q)
    if kind=='Gmidprime':return Gmidprime(a,q)
    if kind=='positive_four':
        # For a>=0.1 a crude rigorous wide upper suffices; eta<=0.136.
        # G_s max L=eta^(a+1); G_large increasing => W*<=L+G(y).
        L=power(I.of(F(17,125)),a+1)
        R=q*(p(a,q)-1)
        widehi=max((2*L).hi,(L+R).hi)
        # A fixed feasible high split; no root computation needed.
        lower=U(a,q,I.of(F(3,5)))
        # Also compare balanced, which improves bound near a=1.
        return I(max(lower.lo,bal.lo)-widehi,max(lower.hi,bal.hi)-widehi)
    b=boxes(al,ah)
    if b is None:return None
    a,q,w,v=b
    L=power(eta(a),a+1)
    uw=U(a,q,w);ww=W(a,q,v)
    if kind=='wide_mixed':return ww-2*L
    if kind=='four_mixed':return uw-bal
    if kind=='derivative':return diffprime(a,q,w,v)
    if kind in ('wide_wins','four_wins'):
        direct=ww-uw
        mid=(al+ah)/2
        bm=boxes(mid,mid)
        if bm is not None:
            am,qm,wm,vm=bm
            center=branch_diff(am,qm,wm,vm)+diffprime(a,q,w,v)*(a-am)
            direct=I(max(direct.lo,center.lo),min(direct.hi,center.hi))
        if kind=='wide_wins':
            # wide mixed must beat both four branches
            other=ww-bal
            return I(min(direct.lo,other.lo),min(direct.hi,other.hi))
        # four mixed must beat both wide branches
        other=uw-2*L
        return I(min(-direct.hi,other.lo),min(-direct.lo,other.hi))
    raise ValueError(kind)

def cover(al,ah,kind,sign,depth=0,stats=None,leaves=None):
    if stats is None:stats=[0,0,None,0]
    stats[0]+=1
    v=check(al,ah,kind)
    if v is not None:
        margin=v.lo if sign>0 else -v.hi
        if margin>0:
            stats[1]+=1;stats[2]=margin if stats[2] is None else min(stats[2],margin);stats[3]=max(stats[3],depth)
            if leaves is not None:leaves.append((str(al),str(ah),kind,sign,margin))
            return stats
    assert depth<28,(al,ah,kind,None if v is None else v.approx())
    mid=(al+ah)/2
    cover(al,mid,kind,sign,depth+1,stats,leaves);cover(mid,ah,kind,sign,depth+1,stats,leaves)
    return stats

TASKS=[
    (F(-9,10),F(-1,4),'wide_wins',1),
    (F(-9,10),F(-3,20),'wide_mixed',1),
    (F(-1,4),F(-3,20),'four_mixed',1),
    (F(-1,4),F(-3,20),'derivative',-1),
    (F(-3,20),F(1,10),'four_wins',1),
    (F(1,10),F(1),'positive_four',1),
    (F(-3,20),F(19,20),'Gmid',1),
    (F(19,20),F(1),'Gmidprime',-1),
    (F(-9,10),F(-3,20),'Gmid',1),
]

# At the negative transition the score expansion is
# r^(a+2) F(X) + r^(a+1) G(X,T) + E + r^a H(X,T) + O(r^(a-1)).
# X=k/r, T=s/r or u/r, E=number of tails. Both tails and c=1 (the
# optimal middle/center pattern) are used in the critical comparison.
def critical_terms(a,x,t,family,c):
    y=1-x;m=1+c
    f=lambda z:-power(z,a)
    d=lambda z:-a*power(z,a-1)
    dd=lambda z:-a*(a-1)*power(z,a-2)
    A=-ONE;B=f(x);dx=d(x);d1=-a;ddx=dd(x)
    Fpp=-2*(A-B)-2*(y-x)*dx-x*y*ddx
    # Partial X derivative of G, holding T fixed, for the c pattern.
    Gx=(y-x)*(2*d1-m*dx)-m*x*y*ddx
    H=x*y*(2*dd(ONE)-F(m*m,2)*ddx)
    if family==4:
        Z=1-t;C=f(t);D=f(Z);dt=d(t);dZ=d(Z)
        Gx=Gx+(A-D)+(2-c)*(A-B-x*dx)-(D-B)-y*dx-c*(A-B)-c*y*dx
        H=H+t*(2*d1-2*dt)+(x-t)*(2*d1-2*dZ)+(2-c)*x*(2*d1-2*dx)+y*(2*dZ-m*dx)+c*y*(2*d1-m*dx)
        path=2*D if c==0 else (2*A+2*D-2*B if c==1 else 2*A)
    else:
        Z=y-t;C=f(t);D=f(Z);dt=d(t);dZ=d(Z)
        Gx=Gx+(3-c)*(A-B-x*dx)+t*dx-(D-B)-Z*(dZ+dx)-c*(A-B)-c*y*dx
        H=H+(3-c)*x*(2*d1-2*dx)+t*(m*dx-2*dt)+Z*(2*dZ-m*dx)+c*y*(2*d1-m*dx)
        path=2*D if c==0 else 2*A+2*D-2*B
    H=H+path
    assert Fpp.hi<0
    return Fpp,Gx,H,H-Gx*Gx/(2*Fpp)

def critical_comparison():
    lo=F(-199816,1000000);hi=F(-199815,1000000)
    for a0,sgn in [(lo,1),(hi,-1)]:
        b=boxes(a0,a0);assert b is not None
        val=branch_diff(*b);assert (val.lo>0 if sgn>0 else val.hi<0)
        print('tight transition endpoint',a0,val.approx(),flush=True)
    b=boxes(lo,hi);assert b is not None
    a,q,w,v=b;x=1/(q+1);t4=x*w;t5=x*v
    ff,g4,h4,H4=critical_terms(a,x,t4,4,1)
    _,g5,h5,H5=critical_terms(a,x,t5,5,1)
    # Worst rounding cost for a feasible nearest-integer four candidate.
    # Continuous five upper bound has no rounding loss.
    margin=H4+ff/8-H5
    assert margin.lo>0,margin.approx()
    print('critical third-order', 'Fpp',ff.approx(),'G4x',g4.approx(),'G5x',g5.approx(), 'H4hat',H4.approx(),'H5hat',H5.approx(),'worst-rounding margin',margin.approx(),flush=True)
    # Reusable exact fixed-point boxes for a separate Lean check.
    print('critical-boxes',[(z.lo,z.hi) for z in b],flush=True)
    for a0 in (lo,hi):print('endpoint-box',a0,[(z.lo,z.hi) for z in boxes(a0,a0)],flush=True)

def run(tasks=TASKS):
    for al,ah,kind,sgn in tasks:
        t=time.monotonic();st=cover(al,ah,kind,sgn)
        print(kind,sgn,al,ah,'nodes leaves minmargin maxdepth',st[0],st[1],st[2]/S,st[3], 'seconds',round(time.monotonic()-t,2),flush=True)
    # Numerical bracket for the sole transition is exact sign verified.
    for a in [F(-200000,1000000), F(-199000,1000000)]:
        b=boxes(a,a);assert b is not None
        v=branch_diff(*b)
        print('transition endpoint',a,v.approx(),flush=True)
        assert v.lo>0 if a==F(-1,5) else v.hi<0
    critical_comparison()

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--task',type=int);args=ap.parse_args()
    if args.task is None:run()
    else:
        al,ah,kind,sgn=TASKS[args.task];st=cover(al,ah,kind,sgn);print(kind,sgn,al,ah,st,st[2]/S,flush=True)
