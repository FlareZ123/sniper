#!/usr/bin/env python3
"""Small residual cases in all-k multipartite star theorem; standard library only."""
from collections import deque
from itertools import combinations_with_replacement
from functools import lru_cache


def partitions(n,b):
    if n==0:
        yield ()
    else:
        for p in range(min(n,b),1-1,-1):
            for rest in partitions(n-p,p):
                yield (p,)+rest


def allowed(d,k):
    return [x for x in range(d+1) if x//k>=x%k]


def orientation(p,scores):
    """Return oriented edges with required scores or None by integral augmenting paths."""
    labels=[i for i,z in enumerate(p) for _ in range(z)]
    n=len(labels)
    edges=[(i,j) for i in range(n) for j in range(i+1,n) if labels[i]!=labels[j]]
    assert len(scores)==n and sum(scores)==len(edges)
    # Match each edge to one endpoint, with endpoint capacities scores.
    owner=[-1]*len(edges)
    owned=[set() for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        prev={u:(-1,i),v:(-1,i)}
        q=deque([u,v]); end=-1
        while q:
            x=q.popleft()
            if len(owned[x])<scores[x]:
                end=x;break
            for j in sorted(owned[x]):
                a,b=edges[j];y=a+b-x
                if y not in prev:
                    prev[y]=(x,j);q.append(y)
        if end<0:return None
        while True:
            x,j=prev[end]
            owned[end].add(j);owner[j]=end
            if x<0:break
            owned[x].remove(j);end=x
    result=[(a,b) if owner[i]==a else (b,a) for i,(a,b) in enumerate(edges)]
    # Independent direct certificate check: each undirected edge once and legal outdegrees.
    assert sorted(tuple(sorted(e)) for e in result)==edges
    out=[0]*n
    for u,v in result:out[u]+=1
    assert out==list(scores)
    return result


def find(p,k):
    n=sum(p); E=(n*n-sum(z*z for z in p))//2
    choices=[]
    for z in p:
        d=n-z
        opts=[]
        for s in combinations_with_replacement(allowed(d,k),z):
            v=sum(s)
            if v<=E:opts.append((sum((2*x-d)**2 for x in s),v,s))
        opts.sort()
        choices.append(opts)
    # DP minimum score error for residual total, then enumerate if necessary.
    @lru_cache(None)
    def cost(i,t):
        if i==len(p):return 0 if t==0 else float('inf')
        return min((c+cost(i+1,t-v) for c,v,_ in choices[i] if v<=t),default=float('inf'))
    assert cost(0,E)<float('inf'),(k,p)
    def search(i,t,scores):
        if i==len(p):
            if t==0:
                o=orientation(p,scores)
                if o is not None:return scores,o
            return None
        opts=[(c+cost(i+1,t-v),v,s) for c,v,s in choices[i] if v<=t and cost(i+1,t-v)<float('inf')]
        opts.sort()
        for _,v,s in opts:
            r=search(i+1,t-v,scores+s)
            if r is not None:return r
        return None
    r=search(0,E,())
    assert r is not None,(k,p)
    s,o=r
    assert all(x in allowed(n-z,k) for z,ss in zip(p,split(s,p)) for x in ss)
    return s,o


def split(s,p):
    j=0
    for z in p:yield s[j:j+z];j+=z


def cases(k):
    # Exceptional k=3, delta=k+1; general construction covers k>=4.
    if k==3:
        d=4
        for P in range(1,k*(k-1)):
            for h in partitions(d,P):
                if P+2*d-h[0]>=k*k:yield (P,)+h
    # Remaining intermediate cases fail the sufficient bound (delta-k)P >= delta(k-1).
    for d in range(k+2,2*k+2):
        U=(d*(k-1)-1)//(d-k)
        for P in range(1,min(U,k*(k-1)-1)+1):
            for h in partitions(d,P):
                if P+2*d-h[0]>=k*k:yield (P,)+h


if __name__=='__main__':
    import hashlib
    for k in (3,4,5):
        count=0;digest=hashlib.sha256()
        for p in cases(k):
            s,o=find(p,k)
            digest.update(repr((p,s,o)).encode()+b'\n');count+=1
        print(k,count,digest.hexdigest(),flush=True)
