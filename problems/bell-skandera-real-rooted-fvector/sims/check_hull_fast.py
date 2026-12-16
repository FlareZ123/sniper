"""Exact arithmetic rank exclusion for Bell--Skandera via KK hull and saddlepoint.
Exploratory implementation; all accepted exclusions use only integers/Fractions.
"""
from math import comb,isqrt
from fractions import Fraction as F
from collections import defaultdict
from functools import lru_cache
from bisect import bisect_left
import sys,time

S=1<<40
@lru_cache(maxsize=200000)
def _logmant(q):
    n=(q-S)*S;d=q+S
    tl=n//d;th=(n+d-1)//d
    pl,ph=tl,th;lo=hi=0
    for j in range(8):
        d=2*j+1
        lo+=2*pl//d;hi+=(2*ph+d-1)//d
        pl=pl*tl*tl//(S*S)
        ph=(ph*th*th+S*S-1)//(S*S)
    # tail <= 2*t^17/(17*(1-1/9))
    hi+=(18*ph+136-1)//136
    return lo,hi

L2=_logmant(2*S)

def logbounds(n,d=1):
    assert n>0 and d>0
    if n<d:
        l,h=logbounds(d,n);return -h,-l
    k=n.bit_length()-d.bit_length()
    if n<d<<k:k-=1
    den=d<<k
    q,r=divmod(n*S,den)
    lo=_logmant(q)[0]+k*L2[0]
    hi=_logmant(q+(r!=0))[1]+k*L2[1]
    return lo,hi

def logf(x):return logbounds(x.numerator,x.denominator)

# hull vertices: the increments are independent except for monotone gaps,
# and their slope order automatically gives monotone gaps.
def hull(i,m):
    h=m-i;a=comb(m,i);b=comb(m,i+1)
    yield a,b
    a+=i-1;yield a,b
    inc=defaultdict(int)
    for j in range(1,i):
        for r in range(1,h+1):
            inc[F(r,j)]+=comb(j+r-1,j-1)
    for q,delta in sorted(inc.items()):
        a+=delta;b+=delta*q.numerator//q.denominator
        yield a,b

# exact KK operator

def kk(i,a):
    b=0
    while a and i:
        lo=i;hi=i+1
        while comb(hi,i)<=a:hi*=2
        while hi-lo>1:
            mid=(hi+lo)//2
            if comb(mid,i)<=a:lo=mid
            else:hi=mid
        a-=comb(lo,i);b+=comb(lo,i+1);i-=1
    return b

# Lower bound from c^min(i,k), exact ceiling sqrt of 5^r /4^r times B_i.
def a_lower(d,i,B,T):
    r=min(i,d-i)
    N=B*B*5**r;D=4**r
    lo=isqrt(N//D)
    if lo*lo*D<N:lo+=1
    # Trace interpolation: A_i >= (T/d)^(k/(d-1)).
    # Use weaker A_i>=1; discriminant dominates for most ranks. We can optionally
    # add exact A_i>=T/d for d>=5 (A76's cited unit case). This follows from
    # A48 degree-18: if N>=2, A1 and A_d >=T/d; if N=1 reciprocal trace.
    return max(lo,(B*T+d-1)//d) if d>=5 else lo

# Necessary bounds on any violating pair, with integer/rational a and b lower bound.
# Returns bit mask: 1 Newton, 2 trace, 4 saddlepoint.  Use log intervals to prove
# a strict inequality. If no proof, preserve candidate.
def exclusions(d,i,B,T,a,b,*,A_upper=None,R_upper=None):
    k=d-i
    r=F((i+1)*b,k*a)
    al,ah=logf(F(a,B));rl,rh=logf(r)
    tl,th=logbounds(T,d)
    mask=0
    if i*rl>ah:mask|=1
    if (i-1)*rl>ah-tl:mask|=2
    if i>d//2:
        # saddlepoint with fixed upper R, upper A.  ln(1+1/R) >= 1/(R+1)
        R=F(a,b) if R_upper is None else R_upper
        A=F(a,B) if A_upper is None else A_upper
        ahi=logf(A)[1]
        zhi=logbounds(d+1,i+1)[1]
        rhs=F(11*d,8)+F(3*d,4)/(R+1)-F(3*d,2)*(F(ahi,S*i)+F(zhi,S))
        if k*(R+1)<rhs:mask|=4
    return mask

# bug check: penalty 3*d/2 * (log A/i + log(1+z)); yes.

# Calculate the slope-minimizing hull vertex for t >= 0.  Every lower digit
# has gap floor(t*j) capped at h.  Ties taken on the right.  Group by gap
# when h<i; hockey-stick sums replace a long list of individual digits.
def hull_vertex(i,m,t):
    h=m-i;n,d=t.numerator,t.denominator
    a=comb(m,i);b=comb(m,i+1)
    nextt=None
    if n==0:return a+i-1,b,F(1,i-1)
    if i<=h+1:
        for j in range(1,i):
            g=min(h,n*j//d)
            a+=comb(j+g,g);b+=comb(j+g,g-1) if g else 0
            if g<h:
                z=F(g+1,j)
                if nextt is None or z<nextt:nextt=z
    else:
        for g in range(h+1):
            l=max(1,(g*d+n-1)//n)
            r=i-1 if g==h else min(i-1,((g+1)*d+n-1)//n-1)
            if l>r:continue
            a+=comb(r+g+1,g+1)-comb(l+g,g+1)
            if g:b+=comb(r+g+1,g)-comb(l+g,g)
            if g<h:
                z=F(g+1,r)
                if nextt is None or z<nextt:nextt=z
    return a,b,nextt

def supporting_line(i,m,x):
    L=comb(m,i);K=comb(m,i+1)
    if x<=L+i-1:return L,K,F(0)
    # Slopes r/j are separated by >= 1/(i-1)^2. Binary search for
    # the last slope with right vertex < x, then use its next slope.
    low=F(0);high=F(m-i)
    al,bl,nxt=hull_vertex(i,m,low)
    while True:
        assert nxt is not None
        an,bn,nn=hull_vertex(i,m,nxt)
        if an>=x:return al,bl,nxt
        # Advance by a binary step; high has right vertex >= x.
        mid=(low+high)/2
        if mid<=nxt:
            low=nxt;al,bl,nxt=an,bn,nn
        else:
            am,bm,nm=hull_vertex(i,m,mid)
            if am<x:low=mid;al,bl,nxt=am,bm,nm
            else:high=mid

# Adaptive supporting lines on integer intervals. Each line is a global
# lower bound on KK within this leading-digit interval; no vertex enumeration.
def exclude_range(d,i,m,B,T,lo,hi):
    stack=[(lo,hi)];count=0
    while stack:
        l,r=stack.pop();count+=1
        mid=(l+r)//2
        a0,b0,slope=supporting_line(i,m,mid)
        bl=b0+slope*(l-a0)+1;br=b0+slope*(r-a0)+1
        # A supporting line can be below zero far to the left; don't use
        # a nonpositive bound. Leading binomial value is also a lower bound.
        # For an affine proof use the larger CONSTANT lower bound if needed.
        K=comb(m,i+1)+1
        if bl<=0 or br<=0:bl=br=F(K)
        maskl=exclusions(d,i,B,T,l,bl);maskr=exclusions(d,i,B,T,r,br)
        if maskl&maskr&3:continue
        if i>d//2:
            R=max(F(l,bl),F(r,br));A=F(r,B)
            if exclusions(d,i,B,T,r,br,A_upper=A,R_upper=R)&4:continue
        if l==r:
            exact=kk(i,l)+1
            if exclusions(d,i,B,T,l,exact):continue
            return (l,exact,count),count
        stack.append((mid+1,r));stack.append((l,mid))
    return None,count

# Coarse leading digit exclusion, exact.  A76 sufficient e(1-q)>=2.
# q <= k/i * log(d/k), or exact sum for smaller i.  We use log upper.
def e_cap(d,i):return (4*d-1)//(i+1) # e < 4d/(i+1)

def scan(d,*,low=True,high=True,stop_first=True):
    T=17719*d//10000+1 if d>=5 else d
    bad=[]; stats=[0,0,0,0]
    for i in range(2,d):
        k=d-i
        if i<=d//2:
            if not low or i>66:continue
        else:
            if not high:continue
            # Exact A76 high region bound c^k < (d+7)^7.
            if 5**k >= (d+7)**14 * 4**k:continue
        B=comb(d,i); amin=a_lower(d,i,B,T)
        # A76 q exact for low i, upper via ln for high i.
        if i<=66:q=F(k,i)*sum((F(1,k+j) for j in range(1,i+1)),F(0))
        else:q=F(k*logbounds(d,k)[1],i*S)
        if q>=1:q=F(1)-F(i+1,2*d) # also A76's universal bound
        # sharper cap from q if possible: e < 2/(1-q).
        ep=min(e_cap(d,i), (2*(1-q).denominator-1)//(1-q).numerator)
        for e in range(1,ep+1):
            m=d+e-1;h=m-i;top=comb(m+1,i)-1
            if top<amin:continue
            stats[0]+=1
            # uniform KK gap h-1; use a maximum and lower required ratio.
            if h>1:
                R=F(i+1,h-1)
                r=F(h-1,k)
                rl=logf(r)[0]; ah=logbounds(top,B)[1];tl=logbounds(T,d)[0]
                if i*rl>ah or (i-1)*rl>ah-tl:continue
                if i>d//2:
                    rhs=F(11*d,8)+F(3*d,4)/(R+1)-F(3*d,2)*(F(ah,S*i)+F(logbounds(d+1,i+1)[1],S))
                    if k*(R+1)<rhs:continue
            # k=1: if a>=N*d then KK as in A76; try pointwise aux with N upper.
            if k==1 and h==1:
                # N <= A_i^(d/i), so use log upper.  direct mean beta >= 11/8 - 1.5 logN/d.
                ah=logbounds(top,B)[1]
                if F(11,8)-F(3*ah,2*S*i)>=1:continue
            # Fast exact affine lower bound at slope lambda=h-1/2.
            # If it yields (i+1)KK >= lambda*a, use improved uniform gap.
            lam=F(2*h-1,2)
            av,bv,_=hull_vertex(i,m,lam/(i+1))
            if lam*av<=(i+1)*bv:
                R=F(i+1,1)/lam;r=lam/k
                rl=logf(r)[0];ah=logbounds(top,B)[1];tl=logbounds(T,d)[0]
                if i*rl>ah or (i-1)*rl>ah-tl:continue
                if i>d//2:
                    rhs=F(11*d,8)+F(3*d,4)/(R+1)-F(3*d,2)*(F(ah,S*i)+F(logbounds(d+1,i+1)[1],S))
                    if k*(R+1)<rhs:continue
            stats[1]+=1
            res,ct=exclude_range(d,i,m,B,T,max(amin,comb(m,i)),top)
            stats[2]+=ct
            if res:
                bad.append((d,i,m,res));stats[3]+=1
                if stop_first:return bad,stats

    return bad,stats

if __name__=='__main__':
    start=int(sys.argv[1]);end=int(sys.argv[2]) if len(sys.argv)>2 else start
    t=time.monotonic();sumst=[0]*4
    for d in range(start,end+1):
        bad,st=scan(d);sumst=[x+y for x,y in zip(sumst,st)]
        if bad:print('BAD',bad,st,flush=True)
        if d%10==0 or d==end:print(d,st,sumst,round(time.monotonic()-t,2),flush=True)
