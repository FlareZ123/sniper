#!/usr/bin/env python3
"""Independent exact finite boundary of Zhang-Li Problem 7.
All graph searches justified in independent-review-agent21.md.
Python 3.10+ standard library only. Run without -O (assertions are certificates).
"""
from functools import lru_cache
from itertools import combinations
from collections import Counter
@lru_cache(None)
def shapes(n):
    if n==1:return ((),)
    opts=[(k,t) for k in range(1,n) for t in shapes(k)]
    ans=[]
    def rec(rem,i,L):
        if rem==0:
            ans.append(tuple(L));return
        for j in range(i,len(opts)):
            k,t=opts[j]
            if k>rem:break
            rec(rem-k,j,L+[t])
    rec(n-1,0,[])
    return tuple(ans)
def tree(t):
    # root index 0, parent indices lower, breadth-first construction
    ts=[t]; par=[-1]; d=[0]
    for i,children in enumerate(ts):
        for c in children:
            ts.append(c);par.append(i);d.append(d[i]+1)
    return par,d

def paths(par):
    n=len(par); pp={}
    for a,b in combinations(range(n),2):
        x,y=a,b;m=0
        while x!=y:
            if x>y:m|=1<<(x-1);x=par[x]
            else:m|=1<<(y-1);y=par[y]
        pp[a,b]=m
    return pp

def gap(adj):
    n=len(adj);ds=[]
    for a in range(n):
        D=[n]*n;D[a]=0;seen=1<<a;todo=[a]
        for u in todo:
            mask=adj[u]&~seen
            while mask:
                bit=mask&-mask;mask-=bit;v=bit.bit_length()-1
                seen|=bit;D[v]=D[u]+1;todo.append(v)
        ds.append(D)
    w=sum(ds[a][b] for a,b in combinations(range(n),2));s=0
    for a,b in combinations(range(n),2):
        if adj[a]>>b&1:
            sa=sum(d[a]<d[b] for d in ds);sb=sum(d[a]>d[b] for d in ds);s+=sa*sb
    return s-w,ds

def two_conn(adj):
    n=len(adj)
    for a in range(n):
        rem=((1<<n)-1)^(1<<a);front=rem&-rem;seen=0
        while front:
            bit=front&-front;front-=bit;u=bit.bit_length()-1;seen|=bit
            front|=adj[u]&rem&~seen
        if seen!=rem:return False
    return True

def root_c(adj,ds):
    n=len(adj); root=ds[0];c=0
    for x,y in combinations(range(n),2):
        if adj[x]>>y&1 and root[x]!=root[y]:
            if root[x]>root[y]:x,y=y,x
            c+=sum(d[x]>d[y] for d in ds)
    return c-sum(root)

def check(n):
    cnt=Counter(); minima={}
    for t in shapes(n):
        par,d=tree(t);p=paths(par)
        ver=[(a,b) for a,b in p if d[b]==d[a]+1 and par[b]!=a]
        hor=[(a,b) for a,b in p if d[a]==d[b] and par[a]!=par[b]]
        sib=[(a,b) for a,b in p if d[a]==d[b] and par[a]==par[b]]
        for v,h in [(0,2),(1,1)] if n==8 else [(0,2)]:
            for V in combinations(ver,v):
                for H in combinations(hor,h):
                    cover=0
                    for e in V+H:cover|=p[e]
                    if cover!=(1<<(n-1))-1:continue
                    cnt['skeleton']+=1
                    # V=0 implies both H endpoint branch lengths 2 for c<=4;
                    # generic filter via root charge after sibling edges
                    base=[0]*n
                    for a,b in [(par[i],i) for i in range(1,n)]+list(V)+list(H):base[a]|=1<<b;base[b]|=1<<a
                    for s in range(1<<len(sib)):
                        cnt['variants']+=1
                        adj=base[:]
                        for i,(a,b) in enumerate(sib):
                            if s>>i&1:adj[a]|=1<<b;adj[b]|=1<<a
                        closed=[adj[i]|1<<i for i in range(n)]
                        if any(a!=b and closed[a]&~closed[b]==0 for a in range(n) for b in range(n)):continue
                        cnt['nonnested']+=1
                        if not two_conn(adj):continue
                        cnt['2conn']+=1
                        eta,ds=gap(adj);c=root_c(adj,ds)
                        if c>4:continue
                        cnt['root4']+=1
                        key=(v,h);minima[key]=min(minima.get(key,10**9),eta)
                        assert eta>2*n, (n,par,V,H,s,adj,eta,c)
    print(n,len(shapes(n)),cnt,minima)

from itertools import product

def extend(g,S):
    n=len(g)
    return tuple([x|(((S>>i)&1)<<n) for i,x in enumerate(g)]+[S])

def canonical(g):
    n=len(g); classes={}
    for i,x in enumerate(g): classes.setdefault(x.bit_count(),[]).append(i)
    def orders(C):
        if len(C)<=1:yield tuple(C);return
        # Interchanging twins is an automorphism, so keep their relative order.
        def rec(left):
            if not left:yield ();return
            for i,v in enumerate(left):
                if any((g[v]^g[w])&~((1<<v)|(1<<w))==0 for w in left[:i]):continue
                for tail in rec(left[:i]+left[i+1:]):yield (v,)+tail
        yield from rec(C)
    best=None
    for blocks in product(*(orders(classes[d]) for d in sorted(classes))):
        p=sum(blocks,());key=0
        for i,j in combinations(range(n),2):key=2*key+((g[p[i]]>>p[j])&1)
        if best is None or key<best:best=key
    return best

def dominated(g,S):
    return S.bit_count()>=2 and any((S&~(g[v]|(1<<v)))==0 for v in range(len(g)) if (S>>v)&1)

def graph(n,edges):
    a=[0]*n
    for i,j in edges:a[i]|=1<<j;a[j]|=1<<i
    return tuple(a)

def clique_cycle(r,s):
    edges=[(0,1),(1,2),(2,3),(3,0)]
    for X in [[0,1]+list(range(4,4+r)),[1,2]+list(range(4+r,4+r+s))]:edges+=list(combinations(X,2))
    return graph(4+r+s,edges)

def join_chain(sizes):
    E=[];v=1;last=0
    for k in sizes:
        C=list(range(v,v+k-1))+[last];last=C[0];v+=k-1;E+=list(combinations(C,2))
    E += [(v,i) for i in range(v)]
    return graph(v+1,E)

CHAINS=[(2,2,2,2,2,2,2,2),(3,2,2,2,2,3),(2,2,2,2,2,2,3),(4,2,2,4),(3,2,2,2,4),(2,2,2,2,2,4),(3,2,2,5),(2,2,2,2,5),(2,2,2,6),(2,2,7)]

def exceptionals(n):
    return {canonical(graph(n,list(combinations(range(n-1),2))+[(n-1,i) for i in range(t)])) for t in (2,n-2,n-1)}

def main():
    old={0:(0,)}
    for n in range(2,11):
        new={};tested=0;good=0
        for g in old.values():
            for S in range(1,1<<(n-1)):
                if n>=8 and not dominated(g,S):continue
                h=extend(g,S);tested+=1
                if n>=7:
                    if not two_conn(h):continue
                    eta,_=gap(h)
                    if eta>2*n:continue
                good+=1
                k=canonical(h)
                new.setdefault(k,h)
        old=new
        counts=Counter(gap(g)[0] for g in old.values()) if n>=7 else None
        print(n,tested,good,len(old),counts,flush=True)
    bad=exceptionals(10)
    got={k for k,g in old.items() if k not in bad and gap(g)[0]==20}
    target={canonical(clique_cycle(r,6-r)) for r in range(4)}|{canonical(join_chain(s)) for s in CHAINS}
    assert len(target)==14 and got==target, (got-target,target-got)
    assert all(gap(g)[0]>=20 for k,g in old.items() if k not in bad)
    print('PASS 14 classes',sorted(got))
if __name__=='__main__':
    check(8);check(9);main()
