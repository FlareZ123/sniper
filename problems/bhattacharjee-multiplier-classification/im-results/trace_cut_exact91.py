"""Rigorous trace interval cutoff for Bhattacharjee Conjecture 9.1.
All final bounds use Fraction; floating point only proposes a starting cutoff.
D=2*h, E=aq, P=p^(bq), u=min(r,D-r).
"""
from fractions import Fraction as F
from math import gcd,isqrt,log,sqrt,ceil,floor
from functools import lru_cache

@lru_cache(maxsize=16384)
def log_bounds(n):
    """Return exact rational lower and upper bounds on ln(integer n>=1).
    Scale n to [1,2], use 12 terms of atanh series and geometric tail.
    Round to millionths, outward. Error <= 1e-6 plus exact tail.
    """
    assert isinstance(n,int) and n>=1
    def series(t):
        s=F(0);w=t
        for k in range(12):
            s+=2*w/(2*k+1);w*=t*t
        return s,s+2*w/(25*(1-t*t))
    k=n.bit_length()-1
    a,b=series(F(n-2**k,n+2**k));c,d=series(F(1,3))
    a+=k*c;b+=k*d
    scale=10**6
    return F(floor(a*scale),scale),F(ceil(b*scale),scale)


def sqrt_up(x):
    S=10**6
    return F(isqrt(ceil(x*S*S))+1,S)


def contains_residue(lo,hi,res,P):
    return ceil((lo-res)/P)<=floor((hi-res)/P)


def p_upper(D):
    """If reducible, P<returned power of 2. L>=4 even."""
    assert D>=4 and D%2==0
    k=2
    while 8*2**k<=3*D*D*k+2*D:k+=1
    return 2**k


def initial_possible(D,u,P):
    """First trace bound and reduced congruence, independent of E."""
    g=gcd(D,u);v,w=D//g,u//g
    res=w*pow(v,-1,P)%P
    ell=log_bounds(P)[1]
    bound=F(3*u,2)*ell/log_bounds(2)[0]
    return min(res,P-res)<=bound


def exact_interval(D,u,P,E):
    """For EVERY E' >= E return enclosing rational interval for integer D_B.
    None if proof's preliminary inequalities not yet met.
    """
    ell=log_bounds(P)[1]
    L2,U2=log_bounds(2)
    sig=sqrt_up((log_bounds(u*E+1)[1]+F(1,2)+2*u*ell)/(u*E-1))
    v=D*ell+log_bounds(2*D*E)[1]
    if sig>=F(1,2) or v>=F(D*E+1,4):return None
    a=(1-sig)*L2/2-sig/2-D*ell*sig-D*ell/(u*E)-ell*log_bounds(E+1)[1]/E-2*ell*v/E
    b=(1+sig)*U2+D*ell*sig+D*ell/(u*E)+2*ell*v/E
    cmin=F(u*E,D*E+1);cmax=F(u*E+1,D*E+1)
    return 2*(cmin if a>=0 else cmax)*a,2*cmax*b


def exact_excluded(D,u,P,E):
    x=exact_interval(D,u,P,E)
    if x is None:return False
    g=gcd(D,u);v,w=D//g,u//g
    return not contains_residue(*x,w*pow(v,-1,P)%P,P)


def float_excluded(D,u,P,E):
    ell=log(P);sig=sqrt((log(u*E+1)+.5+2*u*ell)/(u*E-1))
    v=D*ell+log(2*D*E)
    if sig>=.5 or v>=(D*E+1)/4:return False
    a=.5*((1-sig)*log(2)-sig)-D*ell*sig-D*ell/(u*E)-ell*log(E+1)/E-2*ell*v/E
    b=(1+sig)*log(2)+D*ell*sig+D*ell/(u*E)+2*ell*v/E
    cmin=u*E/(D*E+1);cmax=(u*E+1)/(D*E+1)
    g=gcd(D,u);v,w=D//g,u//g
    return not contains_residue(2*(cmin if a>=0 else cmax)*a,2*cmax*b,w*pow(v,-1,P)%P,P)


def cutoff(D,u,P):
    """A proved bound E<cutoff. Float heuristic only proposes smaller E.
    Exact exclusion checked before return; use doubling if rounding too close.
    """
    if not initial_possible(D,u,P):return 2
    lo=2;hi=2
    while not float_excluded(D,u,P,hi):hi*=2
    while hi-lo>1:
        m=(hi+lo)//2
        if float_excluded(D,u,P,m):hi=m
        else:lo=m
    hi+=max(1,hi//1000)
    while not exact_excluded(D,u,P,hi):hi+=max(1,hi//100)
    return hi


def primes3(n):
    for p in range(3,n,4):
        if all(p%d for d in range(3,isqrt(p)+1,2)):yield p


def all_ranges(D):
    for p in primes3(p_upper(D)):
        if D%p==0:continue
        P=p;W=1
        while P<p_upper(D):
            cuts={u:cutoff(D,u,P) for u in range(2,D//2+1,2)}
            # smallest E with P<=2^E (P is odd)
            Emin=max(2,P.bit_length())
            cuts={u:c for u,c in cuts.items() if c>Emin}
            if cuts:yield p,W,Emin,cuts
            P*=p;W+=1

if __name__=='__main__':
 import sys,time,json
 hmax=int(sys.argv[1]) if len(sys.argv)>1 else 12
 start=time.time();out={}
 for h in range(2,hmax+1):
    ranges=list(all_ranges(2*h));out[h]=ranges
    print('h',h,'Pbound',p_upper(2*h),'prime-powers',len(ranges),'Emax',max((max(c.values()) for _,_,_,c in ranges),default=0),'E count',sum(max(c.values())-e for _,_,e,c in ranges),'max row',max(ranges,key=lambda row:max(row[3].values()),default=None),'sec',round(time.time()-start,2),flush=True)
 if len(sys.argv)>2:json.dump(out,open(sys.argv[2],'w'))
