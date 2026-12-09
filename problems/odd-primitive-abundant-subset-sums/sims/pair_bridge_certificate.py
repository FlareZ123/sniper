"""Two-prime bridge extension of the exact fixed-Omega interval certificate.

Usage: python pair_bridge_certificate.py 10 [distinct_count|all].
See pair-bridge-agent34.md for the mathematical pruning proof.
"""
from suffix_certificate import bounded_profile, deficiency, last_deficiency_below
from check import F, h, H, intervals, prod, nextprime
from sweep_support import last_true
from omega_certificate import compositions, bound, last_range
from collections import Counter
from math import gcd
import time

def certify(total,only=None):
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
        m,t,L,D,w,g,eps=prof;e=a[r];Q=lo+2*(k-1)
        near=m>=100 and 100*w>=99*m and g>=6
        ep2=max(F((2*L+1)*(Q+1),(m+t)*Q),1-F(2*(t-L)-1,m+t))
        ep3=max(F((2*L+2)*(Q+1),(m+t)*Q),1-F(2*(t-L)-2,m+t))
        near=near and ep2<=F(1,2)
        def can_suffix(j):return g*w>=2*j*m or (near and j<=4)
        def suffix_eps(j):return eps if g*w>=2*j*m else ep2
        def recurse_range(l,u):
            q=int(nextprime(l-1))
            while q<=u:
                go(P+(q,),a,core*h(q,e));q=int(nextprime(q))
        def remaining(l,u):
            if l>u:return
            pair_gcd=g*(w-1)>=2*(k-2)*m
            pair_near=m>=100 and 100*(w-1)>=99*m and g>=6 and k-2<=4
            if w>=4 and (pair_gcd or pair_near) and (ep2 if pair_gcd else ep3)<=F(1,2):
                def pair_ok(l0,u0):
                    d=deficiency(m,m+t,l0,e);assert d>0
                    pb=(2*(k-1)*m*l0**e-1)//d
                    if pb<=l0:return True
                    J=(u0-w)//2
                    if pb>2*w+1 or u0>2*w+1 or J<0 or J>=w:return False
                    if (w-J)*(u0+pb)<u0*pb:return False
                    if (w-1)*(u0+pb)<u0*pb:return False
                    if (w-1)*l0<pb:return False
                    return True
                def pair_ranges(l0,u0):
                    if l0>u0:return
                    if pair_ok(l0,u0):
                        stats['pair_bridge']+=1;stats['q_integers_pruned']+=u0-l0+1;mark(ep2 if pair_gcd else ep3,(P,a,l0,u0,'pair'));return
                    if u0-l0<=8:
                        recurse_range(l0,u0);return
                    mid=(l0+u0)//2
                    pair_ranges(l0,mid);pair_ranges(mid+1,u0)
                l0=max(l,w+2);u0=min(u,2*w+1)
                if l0<=u0:
                    pair_ranges(l0,u0);recurse_range(l,l0-1);recurse_range(u0+1,u);return
            recurse_range(l,u)
        if can_suffix(k):
            key='gcd_pruned' if g*w>=2*k*m else 'near_full_pruned'
            stats[key]+=1;stats[key+'_depth_'+str(r)]+=1;mark(suffix_eps(k),(P,a,low,b,key));return
        if can_suffix(k-1):
            end=min(b,w+1)
            if end>=low:
                stats['one_then_pruned']+=1;stats['q_integers_pruned']+=end-low+1;mark(suffix_eps(k-1),(P,a,low,end,'one'));low=end+1
                if low>b:return
        if k==2 or can_suffix(k-2):
            end=min(b,w+1)
            threshold=(2*(k-1)*m+w-1)//w
            low2=max(low,last_deficiency_below(m,m+t,e,low,b,threshold)+1)
            if low2<=end:
                stats['two_then_pruned']+=1;stats['q_integers_pruned']+=end-low2+1;mark(suffix_eps(k-2),(P,a,low2,end,'two'))
                remaining(low,low2-1);remaining(end+1,b);return
        remaining(low,b);return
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
 total=int(sys.argv[1]);only=int(sys.argv[2]) if len(sys.argv)>2 and sys.argv[2]!='all' else None
 stats,worst,witness=certify(total,only)
 if total==10 and only is None:
    assert stats['nodes']==83135 and stats['near_full_pruned']==18185
    assert stats['pair_bridge']==50 and stats['direct']==0
    assert worst==F(17,36)
