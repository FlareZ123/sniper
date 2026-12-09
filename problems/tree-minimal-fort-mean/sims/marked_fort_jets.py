#!/usr/bin/env python3
"""Exact joint moment replay; optional numerical critical constants (not certified)."""
from collections import Counter, defaultdict
from math import comb
import itertools
Z=(0,)*6; I=(1,0,0,0,0,0); U=(1,1,0,1,0,0); V=(1,0,1,0,0,1)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def scale(a,k):return tuple(x*k for x in a)
def mul(a,b):
    x,t,s,tt,ts,ss=a;y,T,S,TT,TS,SS=b
    return (x*y,t*y+x*T,s*y+x*S,tt*y+2*t*T+x*TT,ts*y+t*S+s*T+x*TS,ss*y+2*s*S+x*SS)
def powj(a,k):
    v=I
    for _ in range(k):v=mul(v,a)
    return v
def states(N):
    forest=[Counter() for _ in range(N)];forest[0][(I,Z,Z,Z,Z)]=1;by=[None]
    for n in range(1,N+1):
        cur=Counter()
        for (b,s,c,p,d),m in forest[n-1].items():cur[mul(U,add(b,mul(V,s))),mul(U,b),c,add(d,p)]+=m
        by.append(cur);print('n',n,'types',sum(cur.values()),'marked groups',len(cur),flush=True)
        if n>=N:break
        for (a,b,c,d),m in cur.items():
            for i in range(N-1,n-1,-1):
                dest=forest[i]
                for k in range(1,i//n+1):
                    mult=comb(m+k-1,k);cp=powj(c,k);sp=scale(mul(b,powj(c,k-1)),k);ca=scale(a,k);pairs=scale(mul(a,a),comb(k,2));ds=scale(d,k)
                    for (bb,ss,cc,pp,dd),mult0 in forest[i-k*n].items():dest[mul(bb,cp),add(mul(ss,cp),mul(bb,sp)),add(cc,ca),add(add(pp,pairs),mul(cc,ca)),add(dd,ds)]+=mult*mult0
    return by

def sumj(xs):
    ans=Z
    for x in xs:ans=add(ans,x)
    return ans

def unrooted(by):
    nmax=len(by)-1;R=[0]+[sum(cur.values()) for cur in by[1:]]
    A,B,C,D=([Z]+[sumj(scale(s[j],m) for s,m in cur.items()) for cur in by[1:]] for j in range(4));out=[Z]*(nmax+1)
    for n in range(1,nmax+1):
        rd=sumj(scale(D[n-i],R[i]) for i in range(1,n));bb=mul(V,sumj(mul(B[i],B[n-i]) for i in range(1,n)));ac=sumj(mul(A[i],C[n-i]) for i in range(1,n));diag=Z
        if n%2==0:diag=sumj(scale(add(add(scale(d,2),mul(V,mul(b,b))),scale(mul(a,c),2)),m) for (a,b,c,d),m in by[n//2].items())
        val=sumj([scale(add(A[n],D[n]),2),scale(rd,-2),scale(bb,-1),scale(ac,-2),diag]);assert all(x%2==0 and x>=0 for x in val);out[n]=tuple(x//2 for x in val)
    print('unrooted marked jets n=1..N',out[1:],flush=True);return out

def literal_small(out):
    import heapq
    def build(seq,n):
        deg=[1]*n;adj=[set() for _ in range(n)]
        for x in seq:deg[x]+=1
        heap=[i for i in range(n) if deg[i]==1];heapq.heapify(heap)
        for x in seq:
            u=heapq.heappop(heap);adj[u].add(x);adj[x].add(u);deg[x]-=1
            if deg[x]==1:heapq.heappush(heap,x)
        if n>1:u,v=heap;adj[u].add(v);adj[v].add(u)
        return adj
    def key(adj):
        def root(i,p):return '('+''.join(sorted(root(j,i) for j in adj[i] if j!=p))+')'
        return min(root(i,-1) for i in range(len(adj)))
    def fort(adj):
        n=len(adj);nb=[sum(1<<j for j in a) for a in adj];mins=[];ans=Z
        for m in sorted(range(1,1<<n),key=int.bit_count):
            if any(m&k==k for k in mins):continue
            if all(m>>i&1 or (m&nb[i]).bit_count()!=1 for i in range(n)):
                mins.append(m);k=m.bit_count();e=sum((m&nb[i]).bit_count() for i in range(n) if m>>i&1)//2;ans=add(ans,(1,k,e,k*k,k*e,e*e))
        return ans
    for n in range(1,8):
        seen={}
        for seq in itertools.product(range(n),repeat=max(0,n-2)):
            adj=build(seq,n);k=key(adj)
            if k not in seen:seen[k]=fort(adj)
        assert sumj(seen.values())==out[n],(n,sumj(seen.values()),out[n])
    print('PASS literal marked Prüfer/canonical-tree moments through n=7',flush=True)

if __name__=='__main__':
    by=states(16);out=unrooted(by);literal_small(out)
