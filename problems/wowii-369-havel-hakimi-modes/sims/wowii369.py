#!/usr/bin/env python3
"""WOWII 369: exact degree-sequence certificate, extremal constructions, optional core classification."""
from collections import Counter
import sys
INF=10**9
def firstzero(ds):
    ds=sorted(ds,reverse=True);t=0
    while 0 not in ds:
        d,*ds=ds
        for i in range(d):ds[i]-=1
        ds.sort(reverse=True);t+=1
    return t
def modecount(ds):
    c=Counter(ds);m=max(c.values());return sum(x==m for x in c.values())
def parts(n,m):
    if n==0:yield ();return
    for a in range(min(n,m),0,-1):
        for b in parts(n-a,a):yield (a,)+b
def partition_certificate():
    expected={tuple([5]*6+[2]*3+[1]*20),tuple([5]*5+[4,3]+[2]*2+[1]*20),tuple([5]*5+[4]+[2]*4+[1]*19)}
    for n in range(3,30,2):
        cand={};count=0
        for p in parts(n-2,n-2):
            count+=1
            ds=tuple(i+1 for i in p)+(1,)*(n-len(p))
            k,m=firstzero(ds),modecount(ds)
            s=next(j for j in range(2,n) if sum(ds[:j])>=n+j%2)
            if k+m>s:cand[ds]=(k,m,s)
        assert set(cand)==(expected if n==29 else set()),(n,cand)
        assert all(v==(6,1,6) for v in cand.values())
        print(n,count,len(cand),flush=True)
    print("minimum-order certificate PASS")
def total_dom(adj):
    n=len(adj);par=[-2]*n;par[0]=-1;order=[0]
    for v in order:
        for w in adj[v]:
            if w!=par[v]:par[w]=v;order.append(w)
    dp=[None]*n
    for v in reversed(order):
        ch=[w for w in adj[v] if par[w]==v];d=[[0,0],[0,0]]
        for a in range(2):
            pairs=[(dp[w][0][a],dp[w][1][a]) for w in ch]
            base=sum(min(x,y) for x,y in pairs)
            d[a][1]=a+base
            d[a][0]=a+base+min((y-min(x,y) for x,y in pairs),default=INF)
        dp[v]=d
    return min(dp[0][0][0],dp[0][1][0])
def make_family(s,parity):
    if s==2:return [[1],[0,2],[1]] if parity else [[1],[0,2],[1,3],[2]]
    if s==3 and parity==0:return [[1,3,4],[0,2],[1,5],[0],[0],[2]]
    adj=[[] for _ in range(s)]
    def edge(a,b):adj[a].append(b);adj[b].append(a)
    def new():adj.append([]);return len(adj)-1
    groups=[];i=0
    if s%2:groups.append([0,1,2]);edge(0,1);edge(1,2);i=3
    while i<s:groups.append([i,i+1]);edge(i,i+1);i+=2
    for j in range(len(groups)-1):
        u=new();edge(groups[j][-1],u)
        if j==0 and parity!=s%2:v=u
        else:v=new();edge(u,v)
        edge(v,groups[j+1][0])
    for i in range(s):
        while len(adj[i])<s-1:edge(i,new())
    return adj
def kmax(s,p):
    if s==2:return 1
    if s==3:return 1+p
    return s-1+(s-2-s%2-int(p!=s%2))//3
def check_family(N=100):
    for s in range(2,N+1):
        for p in (0,1):
            a=make_family(s,p);ds=[len(x) for x in a]
            assert len(a)%2==p
            assert total_dom(a)==s
            assert firstzero(ds)==kmax(s,p)
    print("all fixed-domination/parity sharp families PASS",N)
def canon(adj):
    def code(v,parent):return '('+''.join(sorted(code(w,v) for w in adj[v] if w!=parent))+')'
    return min(code(v,-1) for v in range(len(adj)))
def minimal_cores():
    from itertools import combinations
    import networkx as nx
    seqs=[([5]*6,[2]*3),([5]*5+[4],[3,2,2]),([5]*5+[4],[2]*4)]
    for (dsD,dsU),wanted in zip(seqs,(2,4,7)):
        m=len(dsD)+len(dsU);codes=set()
        for T in nx.nonisomorphic_trees(m):
            for D in combinations(range(m),6):
                D=set(D);U=set(range(m))-D
                if sorted(T.degree[v] for v in U)!=sorted(dsU):continue
                if not all(sum(w in D for w in T[v])==1 for v in D):continue
                if not all(any(w in D for w in T[v]) for v in U):continue
                for low in (list(D) if 4 in dsD else [None]):
                    ds={v:4 if v==low else 5 for v in D}
                    if any(T.degree[v]>ds[v] for v in D):continue
                    adj=[list(T[v]) for v in range(m)]
                    for v in D:
                        for _ in range(ds[v]-len(adj[v])):
                            adj[v].append(len(adj));adj.append([v])
                    assert len(adj)==29
                    assert total_dom(adj)==6
                    assert firstzero([len(x) for x in adj])==6
                    codes.add(canon(adj))
        assert len(codes)==wanted
        print("minimal degree type",dsD,dsU,"unique",len(codes),flush=True)
if __name__=="__main__":
    partition_certificate();check_family()
    if "--cores" in sys.argv:minimal_cores()
