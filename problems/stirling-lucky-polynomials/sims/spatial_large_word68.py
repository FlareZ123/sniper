#!/usr/bin/env python3
"""Exact combined forest-hook / large-word upper bound diagnostic, pure cores."""
from collections import defaultdict,Counter
from math import factorial as f, comb
from spatial_hook68 import hook_weights
import sys

def allA(js):
    def rec(i,slots,A):
        if i<0:yield tuple(A);return
        j=js[i]
        for a in range(2*i-j+1):
            x,y=slots[j+a:j+a+2];dx=x-j;dy=y-j
            o,e=(dx,dy) if dx%2 else (dy,dx)
            assert o%2==1 and e%2==0 and bool(a)==bool(e)
            yield from rec(i-1,slots[:j+a]+slots[j+a+2:],A+[(j,o,e)])
    yield from rec(len(js)-1,list(range(2*len(js))),[])

def large_orders(A):
    ep={j+d:(j,d) for j,o,e in A for d in (o,e)};left={};den=[1,1];cnt=[0,0]
    for b,(j,d) in sorted(ep.items()):
        left[b]=min([j]+[left[k] for k in range(j,b)])
        if d<2:
            den[d]*=1+sum(ep[k][1]==d for k in range(left[b],b));cnt[d]+=1
    w=min(f(cnt[p])//den[p] for p in (0,1));L=[(j,d) for j,o,e in A for d in (o,e) if d>=2];m=len(L);pred=[0]*m
    for i,(j,d) in enumerate(L):
        for k,(a,b) in enumerate(L):
            if left[j+d]<=a+b<j+d:pred[k]|=1<<i
    partner=[next((k for k,(a,b) in enumerate(L) if a==j and k!=i),-1) for i,(j,d) in enumerate(L)]
    def rec(mask,word):
        if mask==(1<<m)-1:yield word;return
        for i,(j,d) in enumerate(L):
            if mask>>i&1 or pred[i]&~mask:continue
            if any(mask>>k&1 and not(mask>>l&1) and a>j for k,(a,b) in enumerate(L) if (l:=partner[k])>=0):continue
            yield from rec(mask|(1<<i),word+(d,))
    return w,rec(0,())

def states(t,e):
    def rec(u,d,js):
        if u==t and d==t-e:yield tuple(js);return
        if u<t:yield from rec(u+1,d,js+[u+d])
        if d<t-e and d<u:yield from rec(u,d+1,js)
    yield from rec(0,0,[])

def cell(t,e):
    h=t-e//2;target=f(h);ns=na=ng=nh=nl=nfail=0;worst=0;witness=None
    for js in states(t,e):
        ns+=1;G=defaultdict(int)
        for A in allA(js):
            key=tuple(sorted(d for j,o,e in A for d in (o,e)));G[key]+=min(hook_weights(A));na+=1
        ng+=len(G);bad={k:v for k,v in G.items() if v>target};nh+=len(bad)
        if not bad:worst=max(worst,max(G.values(),default=0));continue
        worst=max(worst,max((v for v in G.values() if v<=target),default=0));W=defaultdict(int)
        for A in allA(js):
            key=tuple(sorted(d for j,o,e in A for d in (o,e)))
            if key not in bad:continue
            w,O=large_orders(A)
            for word in O:W[key,word]+=w;nl+=1
        for (key,word),v in W.items():
            z=min(v,bad[key]);worst=max(worst,z)
            if z>target:
                nfail+=1
                if witness is None:witness=(js,key,word,z,bad[key],v)
    p=2*t-e;assert ns==comb(p,t)-comb(p,t+1)
    print('CELL',t,e,'states',ns,'assignments',na,'groups',ng,'hook_fail',nh,'refine_layouts',nl,'refined_fail',nfail,'max',worst,'target',target,'witness',witness,flush=True)
    return nfail
if __name__=='__main__':
    mode=sys.argv[1]
    if mode=='full':
        for t in range(int(sys.argv[2]),int(sys.argv[3])+1):cell(t,t)
    else:
        for t in range(1,int(sys.argv[2])+1):
            for e in range(t+1):cell(t,e)
