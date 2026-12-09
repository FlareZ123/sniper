#!/usr/bin/env python3
"""Exact diagnostics: partial-through hub rings, corridor flow, label DP.
Unit adjacency is used for deletion connectivity; heavy spokes affect only cheap cuts.
"""
from itertools import combinations,product
from collections import deque,Counter
import random


def make(n,d,rng,matching=False,positive=False):
    b=2*d+1;N=n*b;E=set();p=[]
    def add(a,z): E.add(tuple(sorted((a,z))))
    for i in range(n):
        u=i*b; v=((i+1)%n)*b
        for j in range(1,b):add(u,u+j)
        add(u,v)
        perm=list(range(d));rng.shuffle(perm)
        for j,k in enumerate(perm):add(u+1+d+j,v+1+k)
        if matching:
            a=list(range(d));c=list(range(d));rng.shuffle(a);rng.shuffle(c)
            k=rng.randrange(int(positive),d+1)
            C=list(zip(a[:k],c[:k]))
        else:
            C=[(j,k) for j in range(d) for k in range(d) if rng.random()<.4]
            if positive and not C:C=[(0,0)]
            for side in (1,d+1):
                for j,k in combinations(range(d),2):
                    if rng.random()<.4:add(u+side+j,u+side+k)
        for j,k in C:add(u+1+j,u+1+d+k)
        p.append(max((len(T) for m in range(d+1) for T in combinations(C,m)
                      if len({a for a,z in T})==len({z for a,z in T})==m),default=0))
    return sorted(E),p


def masks(n):return [M for M in range(1,1<<n) if M.bit_count()%2]


def adjacency(N,E):
    A=[0]*N
    for u,v in E:A[u]|=1<<v;A[v]|=1<<u
    return A


def projections(N,b,A,H):
    rem=((1<<N)-1)^H; P=[]
    while rem:
        f=rem&-rem;rem^=f;z=0
        while f:
            x=f&-f;f^=x;i=x.bit_length()-1;z|=1<<(i//b)
            t=A[i]&rem;rem^=t;f|=t
        P.append(z)
    return P


def literal(n,d,E,Ms,cap):
    b=2*d+1;N=n*b;A=adjacency(N,E)
    Q={M:M.bit_count()//2 for M in Ms};out={};checks=0
    for k in range(cap):
        for H in combinations(range(N),k):
            P=projections(N,b,A,sum(1<<i for i in H));checks+=1
            for M,q in list(Q.items()):
                if all((z&M).bit_count()<=q for z in P):out[M]=k;del Q[M]
            if not Q:return out,checks
    out.update((M,cap) for M in Q)
    return out,checks


def separator(V,E,L,R,locked):
    # Vertex-split maxflow, endpoints deletable except surviving marked hubs.
    if not L or not R:return 0
    V=sorted(V);idx={v:i for i,v in enumerate(V)};n=len(V);s=2*n;t=s+1;inf=n+1
    A=[{} for _ in range(t+1)]
    def add(a,b,c):A[a][b]=A[a].get(b,0)+c;A[b].setdefault(a,0)
    for v in V:
        i=idx[v];add(2*i,2*i+1,inf if v in locked else 1)
        if v in L:add(s,2*i,inf)
        if v in R:add(2*i+1,t,inf)
    for u,v in E:
        if u in idx and v in idx:
            i,j=idx[u],idx[v];add(2*i+1,2*j,inf);add(2*j+1,2*i,inf)
    f=0
    while f<inf:
        parent={s:None};Q=deque([s])
        while Q and t not in parent:
            a=Q.popleft()
            for b,c in A[a].items():
                if c and b not in parent:parent[b]=a;Q.append(b)
        if t not in parent:return f
        c=inf;v=t
        while v!=s:u=parent[v];c=min(c,A[u][v]);v=u
        v=t
        while v!=s:u=parent[v];A[u][v]-=c;A[v][u]+=c;v=u
        f+=c
    return 10**9


def corridor(n,d,E,M):
    b=2*d+1;marks=[i for i in range(n) if M>>i&1];assert len(marks)==3
    best=10**9
    for flag in range(8):
        dead={i*b for j,i in enumerate(marks) if flag>>j&1};cost=len(dead)
        for a,z in zip(marks,marks[1:]+marks[:1]):
            L=set(range(a*b+d+1,a*b+b));R=set(range(z*b+1,z*b+d+1))
            if a*b not in dead:L.add(a*b)
            if z*b not in dead:R.add(z*b)
            V=L|R; i=(a+1)%n
            while i!=z:V.update(range(i*b,i*b+b));i=(i+1)%n
            cost+=separator(V,E,L,R,{a*b,z*b}-dead)
        best=min(best,cost)
    return best


def label_dp(n,d,E,M):
    b=2*d+1;N=n*b;q=M.bit_count()//2
    intervals=set()
    for i in range(n):
        z=0
        for k in range(n-1):
            z|=1<<((i+k)%n)
            if (z&M).bit_count()<=q:intervals.add(z)
    F=[z for z in intervals if not any(z!=y and z&~y==0 for y in intervals)]
    D=[[-1]+[i for i,z in enumerate(F) if z>>j&1] for j in range(n)]
    adj=[[] for _ in range(N)]
    for u,v in E:
        if u%b and v%b:adj[u].append(v);adj[v].append(u)
    assert all(len(a)<=2 for a in adj)
    rem={i for i in range(N) if i%b};paths=[]
    while rem:
        start=next((v for v in rem if len(adj[v])<2),None)
        cyc=start is None
        if cyc:start=next(iter(rem))
        seq=[];v=start
        while v in rem:
            seq.append(v);rem.remove(v);v=next((u for u in adj[v] if u in rem),-1)
        paths.append((seq,cyc))
    def ok(a,b):return a==-1 or b==-1 or a==b
    best=N
    for hubs in product(*D):
        if any(not ok(hubs[i],hubs[(i+1)%n]) for i in range(n)):continue
        cost=hubs.count(-1)
        if cost>=best:continue
        def opts(v):
            i=v//b;h=hubs[i]
            return D[i] if h==-1 else [-1,h]
        for seq,cyc in paths:
            val=N
            for f in opts(seq[0]):
                P={f:int(f==-1)}
                for v in seq[1:]:
                    P={z:min((c+int(z==-1) for a,c in P.items() if ok(a,z)),default=N)
                       for z in opts(v)}
                val=min(val,min((c for a,c in P.items() if not cyc or ok(a,f)),default=N))
            cost+=val
            if cost>=best:break
        best=min(best,cost)
    return best


def main():
    rng=random.Random(2920261203);C=Counter()
    for n,d,trials in [(3,1,16),(4,1,24),(5,1,10),(6,1,6),(3,2,12),(4,2,12)]:
        for j in range(trials):
            match=j%2==0;E,p=make(n,d,rng,match);Ms=masks(n);cap=3*d+2
            lit,k=literal(n,d,E,Ms,cap);C['literal_deletions']+=k
            sn=max(2*d+2,max(lit.values()))
            if n==3:assert sn==cap
            if n==4:assert sn==2*d+2+max(p);C['four_bag_formula']+=1
            if n>=4:
                w=sorted(1+x for x in p)[:4];B=max(sum(w)+d,2*d+1+max(w))
                assert sn<=min(cap,B);C['four_site_bounds']+=1
            for M in Ms:
                if M.bit_count()==3:
                    assert min(cap,corridor(n,d,E,M))==lit[M];C['three_mark_flows']+=1
                if match:
                    assert min(cap,label_dp(n,d,E,M))==lit[M];C['label_dps']+=1
            C['rings']+=1
    for j in range(4):
        n=5;d=2;b=5;E,p=make(n,d,rng,True,True)
        # Force exactly one cross edge per bag, with arbitrary interbag matching.
        for i in range(n):
            cross=[(a,z) for a,z in E if a//b==z//b==i and 1<=a%b<=d and z%b>d]
            for e in cross[1:]:E.remove(e)
        M=31;A=adjacency(n*b,E)
        for H in combinations(range(n*b),7):
            assert any(z.bit_count()>=3 for z in projections(n*b,b,A,sum(1<<i for i in H)))
            C['five_mark_order8_deletions']+=1
        for T in masks(n):
            if T.bit_count()==3:assert corridor(n,d,E,T)<=7;C['five_mark_three_mark_failures']+=1
        C['five_mark_examples']+=1
    print('PASS',dict(C))

if __name__=='__main__':main()
