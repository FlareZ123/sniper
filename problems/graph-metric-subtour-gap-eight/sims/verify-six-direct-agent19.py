#!/usr/bin/env python3
"""Independent exact audit of Agent 11's six-direct-path example.
Uses Fraction arithmetic, Floyd-Warshall, all metric cuts, and all even kernel subsets.
No solver, floating point, networkx, or other third-party dependency.
"""
from fractions import Fraction as F
V=range(10)
TREE=((0,1),(1,4),(1,5),(2,9),(3,4),(3,6),(3,8),(4,7),(6,9))
DIRECT=((2,8),(5,0),(6,5),(8,7),(0,9),(2,7))
KEDGES=TREE+DIRECT
WEIGHTS=(2,)*9+(1,)*6
N=19
INF=10**6

def verify_kernel():
    deg=[sum(v in e for e in KEDGES) for v in V]
    assert deg==[3]*10
    mincut=min(sum(((mask>>u)&1)!=((mask>>v)&1) for u,v in KEDGES)
               for mask in range(1,(1<<10)-1))
    assert mincut==3
    masks=[]
    for omit,(a,b) in enumerate(TREE):
        adj=[[] for _ in V]
        for j,(u,v) in enumerate(TREE):
            if j!=omit: adj[u].append(v);adj[v].append(u)
        side={a};todo=[a]
        while todo:
            x=todo.pop()
            for y in adj[x]:
                if y not in side:side.add(y);todo.append(y)
        masks.append(sum(1<<j for j,(u,v) in enumerate(DIRECT)
                         if ((u in side)!=(v in side))))
    assert masks==[18,20,6,33,60,53,9,40,49]
    minimal=[m for m in masks if not any(n!=m and (n&m)==n for n in masks)]
    assert set(minimal)=={6,9,18,20,33,40}
    tau=min(x.bit_count() for x in range(64) if all(x&m for m in minimal))
    loads=[sum(bool(m>>j&1) for m in minimal) for j in range(6)]
    assert tau==4 and loads==[2]*6
    return mincut,masks,tau,loads

def metric_distances():
    d=[[F(INF) for _ in range(N)] for _ in range(N)]
    for i in range(N):d[i][i]=F(0)
    for j,(u,v) in enumerate(TREE):
        w=10+j;d[u][w]=d[w][u]=F(1);d[w][v]=d[v][w]=F(1)
    for u,v in DIRECT:d[u][v]=d[v][u]=F(1)
    for k in range(N):
        for i in range(N):
            for j in range(N):
                if d[i][j]>d[i][k]+d[k][j]:d[i][j]=d[i][k]+d[k][j]
    assert all(d[i][j]<INF for i in range(N) for j in range(N))
    return d

PRIMAL={
 (0,5):F(1,2),(0,9):F(1,2),(0,10):F(1),(1,10):F(1),
 (1,11):F(1,2),(1,12):F(1,2),(2,7):F(1,2),(2,8):F(1,2),
 (2,13):F(1),(3,14):F(1),(3,15):F(1,2),(3,16):F(1,2),
 (4,11):F(1),(4,14):F(1,2),(4,17):F(1,2),(5,12):F(1),
 (5,18):F(1,2),(6,15):F(1),(6,18):F(1),(7,8):F(1,2),
 (7,17):F(1),(8,16):F(1),(9,13):F(1),(9,18):F(1,2),
 (11,12):F(1,2),(14,17):F(1,2),(15,16):F(1,2)}
ALPHA=list(map(F,["1/4","0","1/4","0","0","1/4","0","1/4","1/4","0",
                  "3/4","3/4","3/4","3/4","1","1","3/4","3/4","1"]))
CUTS=[
 [8,16],[9,18],[7,17],[5,12],
 [2,3,4,6,7,8,9,13,14,15,16,17,18],
 [1,2,3,4,5,6,7,8,9,11,12,13,14,15,16,17,18],
 [2,3,4,6,7,8,9,11,13,14,15,16,17,18],
 [4,14],[2,13],[3,14],[3,15],[6,18]]
BETA=list(map(F,["1/4","0","1/4","1/4","1/4","1/4","1/4","0","1/4","0","0","0"]))

def verify_metric_lp():
    d=metric_distances()
    degree=[F(0)]*N;cost=F(0);nz=[]
    for (i,j),x in PRIMAL.items():
        assert 0<=i<j<N and x>=0
        degree[i]+=x;degree[j]+=x;cost+=x*d[i][j];nz.append((i,j,x))
    assert degree==[F(2)]*N and cost==21
    for mask in range(1,(1<<N)-1):
        cap=sum(x for i,j,x in nz if ((mask>>i)&1)!=((mask>>j)&1))
        assert cap>=2,(mask,cap)
    for i in range(N):
        for j in range(i+1,N):
            lhs=ALPHA[i]+ALPHA[j]
            for S,y in zip(CUTS,BETA):
                if ((i in S)!=(j in S)):lhs+=y
            assert lhs<=d[i][j],(i,j,lhs,d[i][j])
    dual=2*sum(ALPHA)+2*sum(BETA)
    assert dual==21
    return cost,dual

def verify_tour_formula():
    rankK=len(KEDGES)-10+1
    best=10**9;count=0
    for mask in range(1<<15):
        parity=[0]*10;adj=[[] for _ in V];size=0;omitted=0
        for j,(u,v) in enumerate(KEDGES):
            if mask>>j&1:
                parity[u]^=1;parity[v]^=1;adj[u].append(v);adj[v].append(u);size+=1
            else:omitted+=WEIGHTS[j]
        if any(parity):continue
        seen=set();components=0
        for v in V:
            if v not in seen:
                components+=1;seen.add(v);todo=[v]
                while todo:
                    x=todo.pop()
                    for y in adj[x]:
                        if y not in seen:seen.add(y);todo.append(y)
        rankF=size-10+components
        correction=omitted-2*(rankK-rankF)
        if correction<best:best=correction;count=1
        elif correction==best:count+=1
    assert (rankK,best,count)==(6,-2,3)
    cycle=(0,1,5,6,3,4,7,8,2,9,0)
    used={tuple(sorted((u,v))) for u,v in zip(cycle,cycle[1:])}
    all_edges={tuple(sorted(e)) for e in KEDGES}
    assert len(used)==10 and used<=all_edges
    assert sum(e in {tuple(sorted(x)) for x in DIRECT} for e in used)==4
    return sum(WEIGHTS)+best,count

if __name__=="__main__":
    cut,masks,tau,loads=verify_kernel()
    hp,hd=verify_metric_lp()
    tour,count=verify_tour_formula()
    assert (cut,tau,loads,hp,hd,tour)==(3,4,[2]*6,21,21,22)
    print("PASS kernel: cubic, min edge cut 3; tree-cut masks",masks)
    print("PASS direct cover: fractional optimum 3, integer optimum",tau,"dual loads",loads)
    print("PASS metric Held-Karp LP: exact primal=dual=21; all 524286 cuts and all 171 dual edge constraints checked")
    print("PASS kernel tour formula: T=",tour,"; even-subgraph minimizers=",count)
    print("PASS ratio: 22/21 < 16/13")
