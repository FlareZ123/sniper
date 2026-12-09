"""Grouped absolute/relative divisor-sum certificates, arbitrary fixed Omega.

Dependencies: check.py, sweep_support.py, omega_certificate.py, SymPy.
Usage: python suffix_certificate.py {gap|interval} Omega [distinct_count|all]
All decision arithmetic is exact. A bounded interval union is an
underapproximation of actual subset sums; omitted intervals never prove coverage.
"""
from check import F, h, H, intervals, prod, lru_cache, nextprime
from sweep_support import last_true
from omega_certificate import compositions, bound, last_range
from collections import Counter
from math import gcd
import time

def deficiency(m,s,q,e):
    return 2*m*q**e-s*((q**(e+1)-1)//(q-1))

def last_deficiency_below(m,s,e,lo,hi,D):
    # All queried q are in the deficient-prefix interval.
    if deficiency(m,s,lo,e)>=D:return lo-1
    while lo<hi:
        k=(lo+hi+1)//2
        if deficiency(m,s,k,e)<D:lo=k
        else:hi=k-1
    return lo

def transfer_bound(m,t,L,D):
    W=t-2*L+1
    if L==3 and D==2 and t<m and t>=7 and 3*t-2*m>=15:
        return W
    return W//D

def suffix_prunable(m,t,L,D,g,k):
    if g*(t-2*L)>=2*k*D*m:return True
    return L==3 and D==2 and t<m and t>=7 and 3*t-2*m>=15 and g*(t-5)>=2*k*m

@lru_cache(None)
def bounded_profile(P,a,cap=1024,proper=True):
    m=prod(p**e for p,e in zip(P,a))
    div=[1]
    for p,e in zip(P,a):div=[d*p**j for d in div for j in range(e+1)]
    D=sorted(div)[:-1] if proper else sorted(div);t=sum(D)
    I=[(0,0)];s=0;gap=0
    for d in D:
        gap=max(gap,d-s);s+=d
        J=[];i=j=0
        while i<len(I) or j<len(I):
            if j==len(I) or (i<len(I) and I[i][0]<=I[j][0]+d):
                l,r=I[i];i+=1
            else:l,r=I[j];l+=d;r+=d;j+=1
            if J and l<=J[-1][1]+1:J[-1]=(J[-1][0],max(r,J[-1][1]))
            else:J.append((l,r))
        if len(J)>cap:
            idx=sorted(range(len(J)),key=lambda i:(J[i][1]-J[i][0],-min(J[i][0],s-J[i][1])),reverse=True)[:cap//2]
            sel=set(idx)|{len(J)-1-i for i in idx}|{0,len(J)-1}
            J=[J[i] for i in sorted(sel)]
        I=J
    c=next(((l,u) for l,u in I if 2*l<=t<=2*u),None)
    if c is None:return m,t,None,gap
    l,u=c;assert l+u==t
    return m,t,l,gap

def certify_gap(total,only=None,K=None):
 stats=Counter();worst=(0,0);wit=None;start=time.monotonic();maxbound=0;bad=[];maxq=0
 def margin(L,W):
    nonlocal worst,wit
    if L>worst[0]:worst=(L,0);wit=W
 def profile(P,a):return bounded_profile(P,a)
 def last(P,a,lo,b):
    nonlocal maxbound
    R=last_range(P,a,lo,b)
    if R is None:stats['empty_last']+=1;return
    l,b=R;q=int(nextprime(l-1))
    if q>b:stats['empty_last']+=1;return
    stats['last']+=1;maxbound=max(maxbound,b)
    m,t,L,delta=profile(P,a[:-1]);e=a[-1]
    if L is not None and (K is None or L<=K):
        end=min(b,transfer_bound(m,t,L,delta))
        if q<=end:
            stats['last_fast']+=1;margin(L,(P,a,l,end));q=int(nextprime(end))
        if q>b:return
    stats['last_slow']+=1
    while q<=b:
        n=m*q**e;I,_=intervals(P+(q,),a);c=next(((x,y) for x,y in I if 2*x<=n+1<=2*y),None);stats['direct']+=1
        if c is None:bad.append(n);print('BAD',n,P,q,a,flush=True)
        else:margin(max(c[0],n-c[1]),(P+(q,),a,n,c))
        q=int(nextprime(q))
 def go(P,a,core):
    nonlocal maxq
    r=len(P);k=len(a)-r;stats['nodes']+=1
    if stats['nodes']%10000==0:
        h.cache_clear();bounded_profile.cache_clear()
        print('at',stats,'depth',r,'P',P,'a',a,'worst',worst,'seconds',time.monotonic()-start,flush=True)
    lo=P[-1]+2 if P else 3
    b=bound(core,a[r:],lo)
    if b<lo:stats['infeasible']+=1;return
    if k==1:
        if P:last(P,a,lo,b)
        return
    if P and r>=2 and core>=F(3,2):
        m,t,L,D=profile(P,a[:r]);s=m+t;g=gcd(2*m,s)
        if L is not None and (K is None or L<=K) and suffix_prunable(m,t,L,D,g,k):
            stats['gcd_pruned']+=1;stats['gcd_depth_'+str(r)]+=1;margin(L,(P,a,lo,b,g));return
    low=max(lo,last_true(core,a[r],lo,b)+1)
    if low>b:return
    if P and r>=2 and core>=F(3,2):
        m,t,L,D=profile(P,a[:r]);s=m+t;g=gcd(2*m,s)
        if L is not None and (K is None or L<=K) and suffix_prunable(m,t,L,D,g,k-1):
            end=min(b,transfer_bound(m,t,L,D))
            if end>=low:
                stats['one_then_gcd_pruned']+=1;stats['q_integers_pruned']+=end-low+1;margin(L,(P,a,low,end,g));low=end+1
                if low>b:return
    if k>=3 and P and r>=2 and core>=F(3,2):
        m,t,L,D=profile(P,a[:r]);s=m+t;g=gcd(2*m,s);e=a[r]
        if L is not None and (K is None or L<=K) and suffix_prunable(m,t,L,D,g,k-2):
            end=min(b,transfer_bound(m,t,L,D))
            low2=max(low,last_deficiency_below(m,s,e,low,b,5*(k-1)*D)+1)
            while low2<=end and m*low2**e<20*L:low2+=1
            if low2<=end:
                stats['two_then_gcd_pruned']+=1;stats['q_integers_pruned']+=end-low2+1;margin(L,(P,a,low2,end,g))
                for l,u in [(low,low2-1),(end+1,b)]:
                    q=int(nextprime(l-1))
                    while q<=u:
                        go(P+(q,),a,core*h(q,e));q=int(nextprime(q))
                return
    if k==2 and P:
        m,t,L,D=profile(P,a[:r]);s=m+t;e=a[r]
        if L is not None and (K is None or L<=K):
            end=min(b,transfer_bound(m,t,L,D))
            low2=max(low,last_deficiency_below(m,s,e,low,b,4*D)+1)
            while low2<=end and m*low2**e<20*L:low2+=1
            if low2<=end:
                stats['two_pruned']+=1;stats['q_integers_pruned']+=end-low2+1;margin(L,(P,a,low2,end));res=[(low,low2-1),(end+1,b)]
            else:res=[(low,b)]
        else:res=[(low,b)]
        for l,u in res:
            q=int(nextprime(l-1))
            while q<=u:
                stats['two_residual_q']+=1;go(P+(q,),a,core*h(q,e));q=int(nextprime(q))
        return
    q=int(nextprime(low-1));maxq=max(maxq,b)
    while q<=b:
        go(P+(q,),a,core*h(q,a[r]));q=int(nextprime(q))
 for a in compositions(total):
    if only is not None and len(a)!=only:continue
    go((),a,F(1))
 print('DONE',total,only,K,stats,'worst',worst,'witness',wit,'bad',bad,'maxq',maxq,'maxbound',maxbound,'sec',time.monotonic()-start,flush=True)
 assert not bad
 return stats,worst,wit

def certify_interval(total,only=None):
 stats=Counter();worst=F(0);witness=None;bad=[];start=time.monotonic()
 def mark(eps,W):
    nonlocal worst,witness
    if eps>worst:worst=eps;witness=W
 def go(P,a,core):
    r=len(P);k=len(a)-r;stats['nodes']+=1
    if stats['nodes']%10000==0:
        h.cache_clear();bounded_profile.cache_clear()
        print('at',stats,'depth',r,'P',P,'a',a,'worst',worst,'seconds',time.monotonic()-start,flush=True)
    lo=P[-1]+2 if P else 3
    b=bound(core,a[r:],lo)
    if b<lo:stats['infeasible']+=1;return
    prof=None
    if P:
        m,t,L,D=bounded_profile(P,a[:r]);s=m+t;g=gcd(2*m,s)
        if L is not None:
            w=t-2*L
            eps=max(F(2*L*(lo+2*(k-1)+1),s*(lo+2*(k-1))),1-F(2*(t-L),s))
            if eps<=F(1,2) and w>0:prof=(m,t,L,D,w,g,eps)
    if k==1:
        if not P:return
        R=last_range(P,a,lo,b)
        if R is None:stats['empty_last']+=1;return
        l,b=R;q=int(nextprime(l-1))
        if q>b:stats['empty_last']+=1;return
        stats['last']+=1
        if prof:
            m,t,L,D,w,g,eps=prof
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
                            direct(P,a,p);p=int(nextprime(p))
                    return
        while q<=b:
            direct(P,a,q);q=int(nextprime(q))
        return
    low=max(lo,last_true(core,a[r],lo,b)+1)
    if low>b:return
    if prof:
        m,t,L,D,w,g,eps=prof;e=a[r]
        if g*w>=2*k*m:
            stats['gcd_pruned']+=1;stats['gcd_depth_'+str(r)]+=1;mark(eps,(P,a,low,b,'gcd'));return
        if g*w>=2*(k-1)*m:
            end=min(b,w+1)
            if end>=low:
                stats['one_then_gcd_pruned']+=1;stats['q_integers_pruned']+=end-low+1;mark(eps,(P,a,low,end,'one'));low=end+1
                if low>b:return
        if k==2 or g*w>=2*(k-2)*m:
            end=min(b,w+1)
            threshold=(2*(k-1)*m+w-1)//w
            low2=max(low,last_deficiency_below(m,m+t,e,low,b,threshold)+1)
            if low2<=end:
                stats['two_then_gcd_pruned']+=1;stats['q_integers_pruned']+=end-low2+1;mark(eps,(P,a,low2,end,'two'))
                for l,u in [(low,low2-1),(end+1,b)]:
                    q=int(nextprime(l-1))
                    while q<=u:
                        go(P+(q,),a,core*h(q,e));q=int(nextprime(q))
                return
    q=int(nextprime(low-1))
    while q<=b:
        go(P+(q,),a,core*h(q,a[r]));q=int(nextprime(q))
 def direct(P,a,q):
    n=prod(p**e for p,e in zip(P+(q,),a));m,s,L,D=bounded_profile(P+(q,),a,proper=False);stats['direct']+=1
    assert m==n
    if L is not None and 2*L<=n+1:
        mark(F(L,n),(P+(q,),a,n,L,'direct'));return
    I,_=intervals(P+(q,),a);c=next(((x,y) for x,y in I if 2*x<=n+1<=2*y),None)
    if c is None:bad.append(n);print('BAD',n,P,a,q,flush=True)
    else:mark(F(max(c[0],n-c[1]),n),(P+(q,),a,n,c,'direct-exact'))
 for a in compositions(total):
    if only is not None and len(a)!=only:continue
    go((),a,F(1))
 print('DONE',total,only,stats,'worst relative',worst,float(worst),'witness',witness,'bad',bad,'seconds',time.monotonic()-start,flush=True)
 assert not bad
 return stats,worst,witness

if __name__=='__main__':
 import sys
 mode=sys.argv[1];total=int(sys.argv[2])
 only=int(sys.argv[3]) if len(sys.argv)>3 and sys.argv[3]!='all' else None
 if mode=='gap':
    stats,worst,wit=certify_gap(total,only)
    if only is None and total in (8,9):
        assert stats['nodes']=={8:4194,9:197809}[total]
        assert worst[0]=={8:5303811,9:6104687615}[total]
 elif mode=='interval':
    stats,worst,wit=certify_interval(total,only)
    if only is None and total in (8,9):
        assert stats['nodes']=={8:3891,9:22513}[total]
        assert worst==F(17,36)
 else:raise ValueError(mode)
