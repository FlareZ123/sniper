#!/usr/bin/env python3
"""Literal MAK boundary fibers, digit transfer and cyclotomic divisibility.
Standard library, no symbolic packages or floating-point roots.
"""
from collections import Counter, defaultdict
from itertools import permutations, product
from math import factorial
import sys

# S=singleton start/close; O=open; A=append; C=close by appending.
KINDS='SOAC'
def is_start(kind): return kind in 'SO'
def is_close(kind): return kind in 'SC'
def top(h,kind): return h if is_start(kind) else h-1

def allowed(h,kind,x,prefix,suffix):
    start,close=is_start(kind),is_close(kind)
    t=top(h,kind);lo,hi=0,t
    def bottom(): return 0
    if prefix:
        a=prefix[0]
        if len(prefix)==1:
            if x==a:
                if not start:return range(0)
                hi=min(hi,0)
            elif x>a and start:lo=max(lo,1)
        else:
            a,b=prefix
            if a<b:
                if x==a:
                    if kind!='O':return range(0)
                    hi=min(hi,0)
                elif x==b:
                    if start:return range(0)
                    hi=min(hi,0)
                elif x>a and (start or x<b):lo=max(lo,1)
            else:
                if x==a:
                    if kind!='S':return range(0)
                    hi=min(hi,0)
                elif x==b:
                    if not start:return range(0)
                    hi=min(hi,0)
                elif x>b and start:lo=max(lo,1)
    if suffix:
        d=suffix[-1]
        if len(suffix)==1:
            if x==d:
                if not close:return range(0)
                lo=max(lo,t)
            elif x<d and close:hi=min(hi,t-1)
        else:
            c,d=suffix
            if c<d:
                if x==c:
                    if kind not in 'OA':return range(0)
                    lo=max(lo,t)
                elif x==d:
                    if kind!='C':return range(0)
                    lo=max(lo,t)
                elif x<d and (close or c<x):hi=min(hi,t-1)
            else:
                if x==d:
                    if kind!='S':return range(0)
                    lo=max(lo,t)
                elif x==c:
                    if not close:return range(0)
                    lo=max(lo,t)
                elif x<c and close:hi=min(hi,t-1)
    return range(lo,hi+1)

def mak(w):
    return sum(v+sum(v<x<u for x in w[i+2:])
               for i,(u,v) in enumerate(zip(w,w[1:])) if u>v)

def transfer(n,prefix,suffix):
    dp={(0,0):1}
    for x in range(1,n+1):
        nxt=defaultdict(int)
        for (h,s),v in dp.items():
            for k in KINDS:
                h1=h+(k=='O')-(k=='C')
                for j in allowed(h,k,x,prefix,suffix):
                    assert h1>=0
                    nxt[h1,s+j+(x-1)*is_start(k)]+=v
        dp=nxt
    return {s:v for (h,s),v in dp.items() if h==0 and v}

def trim(p):
    p=list(p)
    while p and not p[-1]:p.pop()
    return p

def divrem(p,d):
    p=trim(p);d=trim(d);assert d and d[-1]==1
    q=[0]*max(0,(len(p)-len(d)+1))
    for i in range(len(q)-1,-1,-1):
        a=p[i+len(d)-1];q[i]=a
        for j,b in enumerate(d):p[i+j]-=a*b
    return trim(q),trim(p)

def cyclotomics(n):
    phis={}
    for m in range(1,n+1):
        p=[-1]+[0]*(m-1)+[1]
        for d in range(1,m):
            if m%d==0:
                p,r=divrem(p,phis[d]);assert not r
        phis[m]=p
    return phis

def val(p,d):
    assert p
    i=0
    while True:
        p,r=divrem(p,d)
        if r:return i
        assert p
        i+=1

def fibers(hi):
    phis=cyclotomics(hi);total=0;literal=0
    for n in range(4,hi+1):
        groups={(l,r):defaultdict(Counter) for l,r in product(range(3),repeat=2)}
        for w in permutations(range(1,n+1)):
            m=mak(w);literal+=1
            for (l,r),g in groups.items():g[(w[:l],w[n-r:])][m]+=1
        sharp=Counter();count=0
        for (l,r),g in groups.items():
            assert len(g)==factorial(n)//factorial(n-l-r)
            for (pre,suf),hist in g.items():
                assert transfer(n,pre,suf)==hist
                assert sum(hist.values())==factorial(n-l-r)
                p=[hist.get(i,0) for i in range(max(hist)+1)]
                marks=set(pre+suf)
                for m in range(2,n+1):
                    g_m=sum(not marks.intersection(range(j*m+1,(j+1)*m+1)) for j in range(n//m))
                    v=val(p,phis[m]);assert v>=g_m
                    sharp[l,r,m]+=v==g_m
                count+=1
        total+=count
        print('n',n,'boundary fibers',count,'literal permutations',factorial(n),'sharp cases',sum(sharp.values()),flush=True)
    print('PASS',total,'boundary fibers,',literal,'permutations')

# Exact cyclic coefficient-ring diagnostic of the local root-block lemma.
def root_blocks(hi):
    phis=cyclotomics(hi);cases=0
    for m in range(2,hi+1):
        zero=(0,)*m;one=(1,)+(0,)*(m-1)
        def interval(v,l,u,e=0):
            a=[0]*m
            for k in range(l,l+max(0,u-l+1)%m):
                for i,c in enumerate(v):a[(i+k+e)%m]+=c
            return tuple(a)
        def step(v,e,L,R):
            a=int(L>=1);g=int(L==2);b=int(R>=1);d=int(R==2)
            out=defaultdict(lambda:zero)
            def add(h,y):out[h]=tuple(x+z for x,z in zip(out[h],y))
            for h,x in v.items():
                add(h,interval(x,a,h-b,e));add(h,interval(x,g,h-1-d))
                add(h+1,interval(x,a,h-d,e))
                if h:add(h-1,interval(x,g,h-1-b))
            return out
        for L,R in product(range(3),repeat=2):
            for h in range(3*m+2):
                v={h:one}
                for e in range(m):v=step(v,e,L,R)
                assert all(not divrem(x,phis[m])[1] for x in v.values())
                cases+=1
        print('root block',m,'PASS',flush=True)
    print('PASS',cases,'local root-block cases')

if __name__=='__main__':
    fibers(int(sys.argv[1]) if len(sys.argv)>1 else 8)
    root_blocks(int(sys.argv[2]) if len(sys.argv)>2 else 12)
