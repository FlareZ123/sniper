"""Rank-one transition with retained second-Weyr-column information."""
from collections import Counter
from functools import lru_cache as cache
from spectral132 import orth_order,sp_order,lag
from spectral_rankone33 import transition
from spectral_weyr33 import invbound2
from spectral_pair33 import common_num,correction as pair_correction,restrict as pair_restrict
from spectral_budget33 import correction as budget_correction
from spectral_incidence33 import pullback_upper_from_combined

@cache(None)
def transition3(n,a,k,x,y,sigma):
    """Joint law of updated nullities and a certified second-column cap.

    The cap is exact when both binary flags are nonzero and when both
    vanish without a binary nullity increase. Other strata use retained
    pairing and dimension constraints. Return None on inconsistent data.
    """
    old=transition(n,a,k,x,y,sigma)
    if old is None:return None
    b=n-a-k;rho=a-x;T=1<<(2*b);d=(1<<(2*k))-1
    S0full=sigma*(1<<(n-a));S0=sigma*(-1 if (k+y)%2 else 1)*(1<<(b+y))
    S1=sigma*(-1 if k%2 else 1)*(1<<(b+x));S01=sigma*(-1 if k%2 else 1)*(1<<b)
    out=Counter()
    def add(a1,k1,x1,num,den=1):
        if num<0 or num%den:return False
        if not num:return True
        if min(a1,k1,x1)<0 or a1+k1>n:return False
        out[a1,k1,min(x1,a1,n-a1-k1)]+=num//den
        return True
    # Both binary restrictions zero: full joint character law.
    for q in (0,1):
        for r in (0,1):
            Z=T+(-1 if q else 1)*S0+(-1 if r else 1)*S1+(-1 if (q+r)%2 else 1)*S01
            if not add(a+q,k+r,x+q,Z,4):return None
        Z=T*d+(-1 if q else 1)*(S0full-S0)
        if not add(a+q,k-1,x+q,Z,2):return None
    # D: nonzero on radical; L: nonzero, vanishes on radical.
    D=((1<<x)-1)*(1<<rho);L=(1<<rho)-1
    classes=[(a,x,2*D,0),(a,x+1,2*L,1),
             (a-1,x-1,D*D,0),(a-1,x,2*D*L,0)]
    if rho:
        classes.extend(((a-1,x+1,L*((1<<(rho-1))-1),1),
                        (a-1,x,L*(1<<(rho-1)),-1)))
    # Each tuple is (a', Weyr cap, number of restriction pairs, Gauss sign).
    for a1,x1,C,sgn in classes:
        if not C:continue
        if not add(a1,k-1,x1,C*T*d):return None
        for q in (0,1):
            if not add(a1,k+q,x1,C*(T+(-1 if q else 1)*sgn*S1),2):return None
    # Essential marginal check. It uses no realizability assumption.
    marg=Counter()
    for (a1,k1,x1),C in out.items():marg[a1,k1]+=C
    if dict(marg)!=dict(old):return None
    return tuple(sorted(out.items()))

@cache(None)
def laws3(n,a,k,xcap):
    if min(a,k,xcap)<0 or a+k>n:return ()
    b=n-a-k;out=set()
    for x in range(min(a,b,xcap)+1):
        for y in range(min(k,b-x)+1):
            for s in (-1,1):
                d=transition3(n,a,k,x,y,s)
                if d is not None:out.add(d)
    return tuple(out)

@cache(None)
def transfer3(n,a,k,j,p,xcap):
    if min(a,k,xcap)<0 or a+k>n:return 0
    xcap=min(xcap,a,n-a-k)
    if not j:return invbound2(n,a,k,p,xcap)
    return max((sum(C*transfer3(n,a1,k1,j-1,p+1,x1)
                    for (a1,k1,x1),C in law)
                for law in laws3(n,a,k,xcap)),default=0)

@cache(None)
def correction(n,a,k,j,p,xcap=None):
    if min(a,k)<0 or a+k>n:return 0
    xcap=min(a,n-a-k) if xcap is None else min(a,n-a-k,xcap)
    if not j:return invbound2(n,a,k,p,xcap)
    den=1<<(n*j)
    U=min(common_num(n,a,k,j,p,xcap)//den,
          pullback_upper_from_combined(j,budget_correction(n,a,k,j,p)))
    nonalt=min(U//orth_order(j),transfer3(n,a,k,j,p,xcap)//(den*orth_order(j)))
    val=nonalt+(U//sp_order(j) if j%2==0 else 0)
    return min(val,pair_correction(n,a,k,j,p,xcap))

@cache(None)
def restrict(n,a,k,cap,p,xcap=None):
    if min(a,k)<0 or a+k>n:return 0
    if cap>=n:return lag(n)
    if not cap:return correction(n,a,k,0,p,xcap)
    return min(lag(n),pair_restrict(n,a,k,cap,p,xcap),
               restrict(n,a,k,cap-1,p,xcap)+correction(n,a,k,cap,p,xcap))

@cache(None)
def signed_bound(n,d,g,lo,hi,kcap=2,xcap=None):
    c=2*n-d;cap=c+g-1
    if c<0 or cap<0 or lo>hi:return 0
    p=max(1,kcap)
    return max((restrict(n,a,k,cap,p,None if xcap is None else xcap+c)
                for a in range(max(0,lo-c),min(n,max(1,hi))+1)
                for k in range(min(kcap,n-a)+1)),default=0)
