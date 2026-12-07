"""Exact radius/prime layer sieve for concentrated central scalar marginals."""
from math import comb,gcd,prod,isqrt
from functools import reduce
from itertools import combinations_with_replacement
import subprocess,sys

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def layer(t,r):
    h=t//2
    L=tuple(comb(t,k)*(1 if 2*k==t else 2) for k in range(h+1))
    if r<t:
        W=tuple(comb(2*r-t,r-k) if 0<=r-k<=2*r-t else 0 for k in range(h+1))
    else:
        R=r-t+1; W=tuple(prod(R+t-1-i if i<k else R+i for i in range(h)) for k in range(h+1))
    g=reduce(gcd,W)
    return L,tuple(w//g for w in W)

def modular_capacity(L,W,T,p):
    for k,w in enumerate(W):
        if not w:continue
        g=reduce(gcd,(x for j,x in enumerate(W) if j!=k),0)
        if not g:continue
        d=gcd(g,w)
        if T%d:return False
        q=g//d;a=(T//d*pow(w//d,-1,q))%q if q>1 else 0
        if L[k]<p*a or (L[k]-p*a)%q:return False
    return True

def patterns(L,W,T):
    n=len(L);suffix=[0]*(n+1);maxsum=[0]*(n+1)
    for j in range(n-1,-1,-1):
        suffix[j]=gcd(W[j],suffix[j+1]);maxsum[j]=maxsum[j+1]+W[j]*L[j]
    out=[];cur=[0]*n
    def rec(j,z):
        if j==n-1:
            if z%W[j]==0 and 0<=z//W[j]<=L[j]:cur[j]=z//W[j];out.append(tuple(cur))
            return
        w=W[j];g=suffix[j+1];d=gcd(w,g)
        if z%d:return
        q=g//d;a=(z//d*pow(w//d,-1,q))%q if q>1 else 0
        lo=max(0,(z-maxsum[j+1]+w-1)//w);hi=min(L[j],z//w)
        lo+=(a-lo)%q
        for x in range(lo,hi+1,q):
            cur[j]=x;rec(j+1,z-x*w)
    rec(0,T);return out

def sieve(t):
    assert t>=4
    h=t//2;surv={};tot=[0]*4
    for p in range(3,2**(t-1)+1,2):
        if not prime(p):continue
        cap=max(t-1,h-1+h*(t-h)*(2**t//p+1));rs=[];st=[0]*4
        for r in range((t+2)//2,cap+1):
            if p>2*r or comb(2*r,r)%p:continue
            L,W=layer(t,r);N=sum(l*w for l,w in zip(L,W));st[0]+=1
            if N%p:continue
            st[1]+=1;T=N//p
            idx=[k for k,w in enumerate(W) if w];ll=tuple(L[k] for k in idx);ww=tuple(W[k] for k in idx)
            if not modular_capacity(ll,ww,T,p):continue
            st[2]+=1
            pats=patterns(ll,ww,T)
            if not pats or any(l and not any(a[k] for a in pats) for k,l in enumerate(ll)):continue
            if min(map(sum,pats))*p>sum(ll):continue
            st[3]+=1;rs.append(r)
        if rs:surv[p]=rs
        for i,x in enumerate(st):tot[i]+=x
    print('t',t,'stages',tot,'surviving pairs',surv,flush=True)
    return surv

def exact(t,pairs,cxx=None):
    classes=set();choices=0
    for p,rs in pairs.items():
        if p>=19 and cxx is not None:
            out=subprocess.check_output([cxx,str(t),str(p),*map(str,rs)],text=True)
            print(out,end='',flush=True)
            for l in out.splitlines():
                if l.startswith('CHOSEN '):choices+=1
                if l.startswith('CLASS '):
                    v=list(map(int,l.split()[1:]));classes.add((v[0],v[1],tuple(v[2:])))
            continue
        raw=0;good=0
        for tail in combinations_with_replacement(range(1,p),t-1):
            a=(1,)+tail;raw+=1
            if min(tuple(sorted(x*pow(y,-1,p)%p for x in a)) for y in set(a))!=a:continue
            good+=1
            c=[[0]*(t//2+1) for _ in range(p)]
            sums=[0]*(1<<t)
            for s in range(1<<t):
                if s:
                    b=s&-s;sums[s]=(sums[s-b]+a[b.bit_length()-1])%p
                k=s.bit_count();c[sums[s]][min(k,t-k)]+=1
            for r in rs:
                L,W=layer(t,r);f=[sum(x*w for x,w in zip(row,W)) for row in c]
                if f!=[f[0]]*p:continue
                n=[2*r-t]+[a.count(x) for x in range(1,p)];choices+=1
                canon=min(tuple(n[(x-b)*pow(u,-1,p)%p] for x in range(p)) for u in range(1,p) for b in range(p))
                classes.add((p,r,canon))
        assert raw==comb(p+t-3,t-1)
        print('normalizations',p,raw,good,flush=True)
    print('classes',len(classes),'chosen',choices,flush=True)
    for x in sorted(classes):print(x,flush=True)
    return classes

if __name__=='__main__':
    t=int(sys.argv[1]);p=sieve(t)
    if len(sys.argv)>2 and sys.argv[2]=='--sieve-only':sys.exit(0)
    classes=exact(t,p,sys.argv[2] if len(sys.argv)>2 else None)
    if t in (7,8,9):assert len(classes)=={7:8,8:7,9:12}[t]
