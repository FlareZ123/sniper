#!/usr/bin/env python3
"""Exact all-magnitude search for primitive abundant numbers of fixed Omega.
New near-full bridge uses optional core multiples and interval promotions.
Dependencies: Python 3, SymPy nextprime (prime enumeration, no false negatives).
All bounds and pruning tests use integer arithmetic. Run without -O.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction as F
from math import gcd,prod
from sympy import nextprime
import time,sys

@lru_cache(maxsize=400000)
def sigpow(q,e):
    return (q**(e+1)-1)//(q-1)

def prof(P,a,proper=True,cap=1024):
    m=prod(q**e for q,e in zip(P,a))
    div=[1]
    for q,e in zip(P,a):div=[d*q**j for d in div for j in range(e+1)]
    D=sorted(div)
    if proper:D.pop()
    t=sum(D);I=[(0,0)];s=0;gap=0
    for d in D:
        gap=max(gap,d-s);s+=d
        J=[];i=j=0
        while i<len(I) or j<len(I):
            if j==len(I) or (i<len(I) and I[i][0]<=I[j][0]+d):
                l,r=I[i];i+=1
            else:l,r=I[j];l+=d;r+=d;j+=1
            if J and l<=J[-1][1]+1:J[-1]=(J[-1][0],max(r,J[-1][1]))
            else:J.append((l,r))
        if cap and len(J)>cap:
            idx=sorted(range(len(J)),key=lambda i:(J[i][1]-J[i][0],-min(J[i][0],s-J[i][1])),reverse=True)[:cap//2]
            sel=set(idx)|{len(J)-1-i for i in idx}|{0,len(J)-1}
            J=[J[i] for i in sorted(sel)]
        I=J
    c=next(((l,u) for l,u in I if 2*l<=t<=2*u),None)
    if c is None:return m,t,None,gap,I
    l,u=c;assert l+u==t
    return m,t,l,gap,I

@lru_cache(maxsize=100000)
def prof_summary(P,a):
    return prof(P,a)[:4]

def compositions(n):
    if not n:yield ();return
    for i in range(1,n+1):
        for a in compositions(n-i):yield (i,)+a

def bound(m,s,a,lo):
    # Distinct odd primes are at least q,q+2,..., all contributions decrease.
    def ok(q):
        M=2*m;S=s
        for i,e in enumerate(a):
            p=q+2*i;M*=p**e;S*=sigpow(p,e)
        return S>=M
    if not ok(lo):return lo-1
    l=lo;u=2*lo
    while ok(u):l=u;u*=2
    while l+1<u:
        q=(l+u)//2
        if ok(q):l=q
        else:u=q
    return l

def last_true(m,s,e,lo,hi):
    def ok(q):return s*sigpow(q,e)>=2*m*q**e
    if not ok(lo):return lo-1
    while lo<hi:
        q=(lo+hi+1)//2
        if ok(q):lo=q
        else:hi=q-1
    return lo

def last_range(P,a,m,s,lo,hi):
    # For every prime factor, its one-copy deletion must be deficient.
    l=max(lo,last_true(m,s,a[-1]-1,lo,hi)+1)
    for p,e in zip(P,a):
        l=max(l,last_true(m//p,s//sigpow(p,e)*sigpow(p,e-1),a[-1],lo,hi)+1)
    if l<=hi and s*sigpow(hi,a[-1])==2*m*hi**a[-1]:hi-=1
    return (l,hi) if l<=hi else None

def deficiency(m,s,q,e):return 2*m*q**e-s*sigpow(q,e)

def last_deficiency_below(m,s,e,lo,hi,D):
    if deficiency(m,s,lo,e)>=D:return lo-1
    while lo<hi:
        q=(lo+hi+1)//2
        if deficiency(m,s,q,e)<D:lo=q
        else:hi=q-1
    return lo

def suffix_cost(m,w,g,k):
    """Return twice the extra margin per initial coefficient, or None.
    0: ordinary gcd criterion. 1/2: one promoted bridge, <=5 primes.
    1: at most two promoted bridges, <=6 primes.
    """
    if g*w>=2*k*m:return 0
    if k==1 and 4*w>=3*m and g>=2:return -1
    if m>=100 and 100*w>=98*m and g>=6 and k<=6:
        return 1 if k<=5 else 2
    return None

def eps_for(m,s,L,Q,twice_loss):
    return max(F((2*L+twice_loss)*(Q+1),s*Q),1-F(2*(s-m-L)-twice_loss,s))

def certify(total,only=None):
    stats=Counter();worst=F(0);witness=None;bad=[];start=time.monotonic()
    def mark(eps,W):
        nonlocal worst,witness
        assert eps<=F(1,2)
        if eps>worst:worst=eps;witness=W
    def go(P,a,m,s):
        r=len(P);k=len(a)-r;stats['nodes']+=1
        if stats['nodes']%10000==0:
            print('at',stats['nodes'],'depth',r,'P',P,'a',a,'worst',worst,'seconds',round(time.monotonic()-start,1),flush=True)
        assert s<2*m
        lo=P[-1]+2 if P else 3
        b=bound(m,s,a[r:],lo)
        if b<lo:stats['infeasible']+=1;return
        profile=None
        Q=lo+2*(k-1)
        if P:
            mm,t,L,D=prof_summary(P,a[:r]);assert mm==m and m+t==s
            if L is not None:
                w=t-2*L;g=gcd(2*m,s);eps=eps_for(m,s,L,Q,0)
                if eps<=F(1,2) and w>0:profile=(L,w,g,eps)
        if k==1:
            if not P:return
            R=last_range(P,a,m,s,lo,b)
            if R is None:stats['empty_last']+=1;return
            l,b=R;q=int(nextprime(l-1))
            if q>b:stats['empty_last']+=1;return
            stats['last']+=1
            if profile:
                L,w,g,eps=profile;t=s-m
                end=min(b,w+1)
                if q<=end:
                    stats['last_interval']+=1;mark(eps,(P,a,q,end,'interval'));q=int(nextprime(end))
                if q<=b and 2*L<=m-1<=2*(t-L):
                    low=max(q,2*L+1);end=min(b,2*(t-L)-1)
                    if low<=end:
                        stats['last_digits']+=1;mark(F(1,2),(P,a,low,end,'digits'))
                        for p0,p1 in [(q,low-1),(end+1,b)]:
                            p=int(nextprime(p0-1))
                            while p<=p1:
                                direct(P,a,p,m,s);p=int(nextprime(p))
                        return
            while q<=b:
                direct(P,a,q,m,s);q=int(nextprime(q))
            return
        low=max(lo,last_true(m,s,a[r],lo,b)+1)
        if low>b:return
        e=a[r]
        def recurse_range(l,u):
            if l>u:return
            q=int(nextprime(l-1))
            while q<=u:
                go(P+(q,),a,m*q**e,s*sigpow(q,e));q=int(nextprime(q))
        if not profile:
            recurse_range(low,b);return
        L,w,g,eps=profile
        def can_suffix(j,w0=w,extra=0):
            c=suffix_cost(m,w0,g,j)
            if c is None:return None
            if c==-1:return -1
            c+=extra
            return c if eps_for(m,s,L,Q,c)<=F(1,2) else None
        def markcost(c,W):
            if c==-1:stats["half_tail"]+=1;mark(F(1,2),W)
            else:mark(eps_for(m,s,L,Q,c),W)
        def remaining(l,u):
            if l>u:return
            c=can_suffix(k-2,w-1,1)
            if c is not None and w>=4:
                def pair_ok(l0,u0):
                    d=deficiency(m,s,l0,e);assert d>0
                    pb=(2*(k-1)*m*l0**e-1)//d
                    if pb<=l0:return True
                    # New uniform promoted bridge, or original pair criterion.
                    if m>=100 and 100*w>=95*m and u0<=2*m and pb<=3*m:return True
                    J=(u0-w)//2
                    if pb>2*w+1 or u0>2*w+1 or J<0 or J>=w:return False
                    if (w-J)*(u0+pb)<u0*pb:return False
                    if (w-1)*(u0+pb)<u0*pb:return False
                    if (w-1)*l0<pb:return False
                    return True
                def pair_ranges(l0,u0):
                    if l0>u0:return
                    if pair_ok(l0,u0):
                        stats['pair_bridge']+=1;stats['q_integers_pruned']+=u0-l0+1;markcost(c,(P,a,l0,u0,'pair'));return
                    if u0-l0<=8:
                        recurse_range(l0,u0);return
                    mid=(l0+u0)//2
                    pair_ranges(l0,mid);pair_ranges(mid+1,u0)
                l0=max(l,w+2);u0=min(u,max(2*w+1,2*m if m>=100 and 100*w>=95*m else 0))
                if l0<=u0:
                    pair_ranges(l0,u0);recurse_range(l,l0-1);recurse_range(u0+1,u);return
            recurse_range(l,u)
        c=can_suffix(k)
        if c is not None:
            key='gcd_pruned' if c==0 else 'near_full_pruned';stats[key]+=1;stats[key+'_depth_'+str(r)]+=1;markcost(c,(P,a,low,b,key));return
        c=can_suffix(k-1)
        if c is not None:
            end=min(b,w+1)
            if end>=low:
                stats['one_then_pruned']+=1;stats['q_integers_pruned']+=end-low+1;markcost(c,(P,a,low,end,'one'));low=end+1
                if low>b:return
        c=can_suffix(k-2)
        if c is not None:
            end=min(b,w+1)
            threshold=(2*(k-1)*m+w-1)//w
            low2=max(low,last_deficiency_below(m,s,e,low,b,threshold)+1)
            if low2<=end:
                stats['two_then_pruned']+=1;stats['q_integers_pruned']+=end-low2+1;markcost(c,(P,a,low2,end,'two'))
                remaining(low,low2-1);remaining(end+1,b);return
        remaining(low,b)
    def direct(P,a,q,m,s):
        n=m*q**a[-1];S=s*sigpow(q,a[-1]);stats['direct']+=1
        assert S>2*n
        mm,t,L,D,I=prof(P+(q,),a,True);assert mm==n and n+t==S
        z=(n+1)//2
        c=next(((x,y) for x,y in I if x<=z<=y),None)
        if c is None:
            mm,t,L,D,I=prof(P+(q,),a,True,0)
            c=next(((x,y) for x,y in I if x<=z<=y),None)
        if c is None:bad.append(n);print('BAD',n,P,a,q,flush=True)
        else:mark(min(F(1,2),F(max(c[0],n-c[1]),n)),(P+(q,),a,n,c,'direct'))
    for a in compositions(total):
        if only is not None and len(a)!=only:continue
        go((),a,1,1)
    print('DONE',total,only,dict(stats),'worst relative',worst,float(worst),'witness',witness,'bad',bad,'seconds',round(time.monotonic()-start,2),flush=True)
    assert not bad
    return stats,worst,witness

if __name__=='__main__':
    total=int(sys.argv[1]);only=int(sys.argv[2]) if len(sys.argv)>2 and sys.argv[2]!='all' else None
    certify(total,only)
