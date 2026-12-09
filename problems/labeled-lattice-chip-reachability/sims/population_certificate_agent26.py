#!/usr/bin/env python3
"""Exact reverse certificate DP and unlabelled population diagnostics."""
from collections import defaultdict
from functools import lru_cache
from itertools import product

def qbox(N,target):
    k=len(target);q={}
    for v in product(*(range(a+1) for a in target)):
        q[v]=N//k if not any(v) else sum(q.get(v[:i]+(v[i]-1,)+v[i+1:],0) for i in range(k))//k
    return q

def compositions(n,caps):
    if len(caps)==1:
        if n<=caps[0]:yield (n,)
        return
    for a in range(max(0,n-sum(caps[1:])),min(n,caps[0])+1):
        for b in compositions(n-a,caps[1:]):yield (a,)+b

def minimum(N,target,demand=1):
    """Minimum root threshold for >= demand low arrivals; None if impossible."""
    k=len(target);D=sum(target);q=qbox(N,target)
    layers=[[] for _ in range(D+1)]
    for v in q:layers[sum(v)].append(v)
    @lru_cache(None)
    def visit(d,dem):
        if sum(dem)>N:return N+1
        if d==0:return dem[0]
        cur=layers[d];par=layers[d-1];idx={v:i for i,v in enumerate(par)}
        parents=[[(idx[w],i) if w in idx else None for i in range(k)
                  for w in [v[:i]+(v[i]-1,)+v[i+1:]]] for v in cur]
        opts=[tuple(compositions(n,[q[par[p[0]]] if p is not None else 0 for p in ps])) for n,ps in zip(dem,parents)]
        best=N+1
        for split in product(*opts):
            outs=[[0]*k for _ in par]
            for choice,ps in zip(split,parents):
                for n,p in zip(choice,ps):
                    if p is not None:outs[p[0]][p[1]]=n
            nd=[]
            for ds in outs:
                x=s=0
                for n in reversed(ds):x=max(x,n);s+=x
                nd.append(s)
            if sum(nd)>=best:continue
            best=min(best,visit(d-1,tuple(nd)))
        return best
    ans=visit(D,(demand,))
    return ans if ans<=N else None

def reach_threshold(a,b):
    if a+b==0:return 1
    def pred(n):
        q=qbox(n,(a,b))
        return q.get((a-1,b),0)+q.get((a,b-1),0)>0
    l,h=0,1<<(a+b)
    while h-l>1:
        m=(l+h)//2
        if pred(m):h=m
        else:l=m
    return h

def ideal_low(m,a,b):
    L={}
    for i in range(a+1):
        for j in range(b+1):
            L[i,j]=m if not(i or j) else (L.get((i-1,j),0)+1)//2+L.get((i,j-1),0)//2
    return L

def checks():
    from finite_interval_agent26 import rank_edges
    c=0
    for N in range(1,21):
        R=defaultdict(list)
        for r in range(1,N+1):
            vs,_=rank_edges(N,r)
            for d,a in vs:R[a,d-a].append(r)
        for (a,b),rs in R.items():
            assert minimum(N,(a,b))==rs[0],(N,a,b,rs)
            assert minimum(N,(b,a))==N+1-rs[-1],(N,a,b,rs)
            c+=1
    print('reverse endpoint pairs',c,flush=True)
    c=0
    for m in range(1,101):
        S=1<<m.bit_length();L=ideal_low(m,5,20)
        for a in range(6):
            q=qbox(S<<a,(a,20))
            assert all(q[i,j]>=(L[i,j]+1)//2 for i,j in q),(m,a)
            c+=len(q)
    print('dyadic capacity comparisons',c,flush=True)
    print('diagonal reach:',[(b,reach_threshold(b,b)) for b in (5,10,20,50,100)],flush=True)
    print('PASS')
if __name__=='__main__':checks()
