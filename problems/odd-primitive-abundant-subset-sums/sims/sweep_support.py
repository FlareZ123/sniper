"""Exact prime-frontier sweep. Python 3 + SymPy. See accompanying proof."""
from check import *
from bisect import bisect_left,bisect_right
from math import isqrt
import time

def prime_table(N):
    s=bytearray(b'\x01')*(N+1)
    s[:2]=b'\x00\x00'
    for p in range(2,isqrt(N)+1):
        if s[p]:s[p*p::p]=b'\x00'*((N-p*p)//p+1)
    return [p for p in range(3,N+1,2) if s[p]]

def prefixes(r):
    record=[];nodes=[0]*r
    def go(P):
        nodes[len(P)]+=1
        U,M=boxes(P,(None,)*len(P))
        k=r-len(P)
        assert U<2
        if k==1:
            x=F(2)/(2-U)
            b=(x.numerator-1)//x.denominator
            if b>P[-1]:record.append((P,b))
            return
        p=int(nextprime(P[-1] if P else 2))
        while U*F(p,p-1)**k>2:
            go(P+(p,));p=int(nextprime(p))
    go(())
    return record,nodes

def last_true(core,e,lo,hi):
    if core>=2:return hi
    if e==0 or core*h(lo,e)<2:return lo-1
    while lo<hi:
        m=(lo+hi+1)//2
        if core*h(m,e)>=2:lo=m
        else:hi=m-1
    return lo

@lru_cache(None)
def core_profile(P,a):
    m=prod(p**e for p,e in zip(P,a))
    div=[1]
    for p,e in zip(P,a):div=[d*p**j for d in div for j in range(e+1)]
    D=sorted(div)[:-1];t=sum(D)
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
        I=J
    c=next(((l,u) for l,u in I if 2*l<=t<=2*u),None)
    if c is None:return m,t,None,gap
    l,u=c;assert l+u==t
    return m,t,l,gap

def find_minimal_lower(P,lo,caps):
    u=H(P,caps)
    if u<2 or (u==2 and None in caps):return None
    t=0
    while True:
        a=[min(l+t,c) if c is not None else l+t for l,c in zip(lo,caps)]
        if H(P,a)>=2:break
        t=1 if t==0 else 2*t
    for i in range(len(P)):
        l,h0=lo[i],a[i]
        while l<h0:
            mid=(l+h0)//2;b=a.copy();b[i]=mid
            if H(P,b)>=2:h0=mid
            else:l=mid+1
        a[i]=l
    return tuple(a)

def minima_lower(P,lo):
    found=set();visited=set()
    def go(caps):
        if caps in visited:return
        visited.add(caps)
        a=find_minimal_lower(P,lo,caps)
        if a is None:return
        found.add(a)
        for i,e in enumerate(a):
            if e==lo[i]:continue
            c=list(caps);c[i]=e-1;go(tuple(c))
    go((None,)*len(P))
    return found

def dominates(a,b):return all(x>=y for x,y in zip(a,b))

def sweep_ranges_dynamic(P,b,primes):
    i=bisect_right(primes,P[-1]);end=bisect_right(primes,b)
    if i>=end:return
    p=primes[i];Q=P+(p,)
    M=minima_lower(Q,(1,)*len(Q))
    frontier={a:(H(P,a[:-1]),last_true(H(P,a[:-1]),a[-1],p,b)) for a in M}
    while i<end and frontier:
        last=min(v[1] for v in frontier.values());j=bisect_right(primes,last,i,end);assert j>i
        yield None,i,j,False
        for a,(core,expiry) in frontier.items():
            if core>=2:continue
            lower=p
            for k,e in enumerate(a):
                if e!=1 or k==len(P):continue
                aa=list(a[:-1]);aa[k]=0
                lower=max(lower,last_true(H(P,aa),a[-1],p,last)+1)
            if lower>last:continue
            k0=bisect_left(primes,lower,i,j)
            if k0==j:continue
            perfect=core*h(primes[j-1],a[-1])==2
            yield a,k0,j,perfect
        i=j
        if i>=end:break
        p=primes[i];Q=P+(p,)
        expired=[a for a,v in frontier.items() if v[1]<p]
        for a in expired:del frontier[a]
        new=set()
        for a in expired:
            new.update(minima_lower(Q,a))
        for a in sorted(new,key=lambda a:(sum(a),a)):
            if any(dominates(a,b) for b in frontier):continue
            core=H(P,a[:-1]);frontier[a]=(core,last_true(core,a[-1],p,b))

def run(r,begin=0,finish=None):
    start=time.monotonic();pref,nodes=prefixes(r);N=max(b for P,b in pref);primes=prime_table(N)
    print('prefixes',len(pref),'nodes',nodes,'prime bound',N,'primes',len(primes),flush=True)
    if finish is None:finish=len(pref)
    assert 0<=begin<=finish<=len(pref)
    steps=0;bad=[];worst=(0,0);peak=0;count=0;fast=0;slow=0;maxn=0;pf=[];groups=0;max_prime=0;witnesses={};maxf=0
    for ix,(P,b) in enumerate(pref[begin:finish],begin):
        for a,i,j,perfect in sweep_ranges_dynamic(P,b,primes):
            if a is None:steps+=1;continue
            groups+=1
            m,t,L,delta=core_profile(P,a[:-1]);e=a[-1]
            if perfect:pf.append(m*primes[j-1]**e);j-=1
            if i>=j:continue
            count+=j-i;maxn=max(maxn,m*primes[j-1]**e);max_prime=max(max_prime,primes[j-1]);maxf=max(maxf,delta)
            if L is not None and L<=23:
                k=bisect_right(primes,(t-2*L+1)//delta,i,j)
            else:k=i
            if k>i:
                fast+=k-i;gap=L;n=m*primes[k-1]**e
                worst=max(worst,(gap,n));witnesses.setdefault(gap,(m*primes[i]**e,P+(primes[i],),a))
            for p in primes[k:j]:
                slow+=1;Q=P+(p,);n=m*p**e
                I,ip=intervals(Q,a);peak=max(peak,ip)
                hhalf=(n+1)//2;central=next(((l,u) for l,u in I if l<=hhalf<=u),None)
                if central is None:bad.append(n);continue
                l,u=central;gap=max(l,n-u);worst=max(worst,(gap,n));witnesses.setdefault(gap,(n,Q,a))
        if ix%20==0:print('at',ix,'count',count,'steps',steps,'groups',groups,'fast',fast,'slow',slow,'worst',worst,'sec',time.monotonic()-start,flush=True)
    print('DONE',r,begin,finish,'count',count,'perfect',pf,'steps',steps,'groups',groups,'maxn',maxn,'maxprime',max_prime,'maxcoregap',maxf,'bad',bad,'peak slow',peak,'worst',worst,'fast',fast,'slow',slow,'seconds',time.monotonic()-start,flush=True)
    assert count==fast+slow
    if witnesses:
        n,P,a=witnesses[max(witnesses)];I,ip=intervals(P,a);l,u=next((l,u) for l,u in I if l<=(n+1)//2<=u)
        print('max bound witness',n,P,a,'actual central',l,u, 'actual margin',max(l,n-u),flush=True)
    if r==5 and begin==0 and finish==len(pref):
        assert len(pref)==404 and nodes==[1,3,5,16,413]
        assert N==36550417 and len(primes)==2235925
        assert count==3913172 and not pf and not bad
        assert steps==16275 and groups==72020 and fast==3912325 and slow==847
        assert maxn==7904422429893290219813370120387816492908203125
        assert max_prime==36550379 and maxf==5 and worst[0]==27
        P=(3,5,19,29,31);a=(3,1,2,1,1);n=prod(p**e for p,e in zip(P,a))
        assert n==43812765 and H(P,a)>2
        assert all(H(P,tuple(e-(j==i) for j,e in enumerate(a)))<2 for i in range(5))
        I,_=intervals(P,a)
        assert not any(l<=26<=u for l,u in I)
        assert any(l<=27 and u>=n-27 for l,u in I)
    return count,pf,steps,groups,maxn,max_prime,maxf,fast,slow,worst

if __name__=='__main__':
    import sys
    r=int(sys.argv[1]); begin=int(sys.argv[2]) if len(sys.argv)>2 else 0
    finish=int(sys.argv[3]) if len(sys.argv)>3 else None
    run(r,begin,finish)
