#!/usr/bin/env python3
"""Exact finite certificates for height-three gating around a pentagon.
Python >=3.10, standard library only. Graph reduction is in the manuscript.
"""
from collections import deque
from itertools import combinations, product


def graph(n, edges):
    g = [set() for _ in range(n)]
    for a,b in edges:
        assert a != b
        g[a].add(b); g[b].add(a)
    return g


def metrics(g):
    n=len(g); ds=[]; cs=[]
    for s in range(n):
        d=[-1]*n; c=[0]*n; d[s]=0; c[s]=1; q=deque([s])
        while q:
            a=q.popleft()
            for b in sorted(g[a]):
                if d[b]<0: d[b]=d[a]+1; q.append(b)
                if d[b]==d[a]+1: c[b]+=c[a]
        assert min(d)>=0
        ds.append(d); cs.append(c)
    return ds,cs


def cycle5(): return [(i,(i+1)%5) for i in range(5)]


def three_arm(h):
    edges=cycle5(); k=6
    for p,L in [(0,h),(1,h),(3,h+1)]:
        for _ in range(L-1): edges.append((p,k)); p=k; k+=1
        edges.append((p,5))
    return graph(k,edges),set(range(5))


def single_d_cycle(h):
    edges=cycle5(); k=5; tops=[]
    for i in range(5):
        p=i
        for _ in range(h): edges.append((p,k)); p=k; k+=1
        tops.append(p)
    edges.extend((tops[i],tops[(i+2)%5]) for i in range(5))
    return graph(k,edges),set(range(5))|set(tops)


def profile_prune(g, pentagon_vertices):
    n=len(g); D,C=metrics(g)
    assert all(c==1 for row in C for c in row)
    P=[i for i in range(n) if len(g[i])==2]
    assert all(len(g[i])==3 for i in range(n) if i not in P)
    diam=max(map(max,D)); m=len(P); d=[D[p] for p in P]; full=(1<<n)-1
    S=[]
    def enum(i,w,active,zero):
        if i==m:
            if not zero:return
            f=[]; p=[]
            for v in range(n):
                t=min(w[j]+d[j][v] for j in active)
                winners=[j for j in active if w[j]+d[j][v]==t]
                if len(winners)!=1:return
                f.append(t); p.append(winners[0])
            S.append((tuple(w),tuple(f),tuple(p)));return
        for t in range(diam):
            if all(abs(t-w[j])<d[i][P[j]] for j in active):
                enum(i+1,w+[t],active+[i],zero or t==0)
        enum(i+1,w+[diam],active,zero)
    enum(0,[],[],False)
    M=[]
    for w,f,p in S:
        moves=[]
        for j,(ww,e,q) in enumerate(S):
            for delta in (-1,0,1):
                dd=[delta+b-a for a,b in zip(f,e)]
                if all(abs(x)<=1 and (x==0 or u==v) for x,u,v in zip(dd,p,q)):
                    moves.append((j,delta,sum(1<<v for v,x in enumerate(dd) if x==-1)))
        M.append(moves)
    def boundary(i):
        w,f,p=S[i]; Z=[j for j,x in enumerate(w) if x==0]
        if len(Z)!=1:return None
        j=Z[0]; a=P[j]
        for k,x in enumerate(w):
            if k==j or x==diam:continue
            b=P[k]; dist=D[a][b]; L=x+2; cyc=L+dist
            if L<=dist or cyc<5 or cyc==6:return None
            if cyc==5 and any(D[a][v]+D[v][b]==dist for v in pentagon_vertices):
                return None
        return sum(1<<v for v,k in enumerate(p) if k==j)
    B=[boundary(i) for i in range(len(S))]
    gates={i for i,(w,f,p) in enumerate(S) if w.count(diam)==m-1}
    live=set(range(len(S))); bd={i for i,x in enumerate(B) if x is not None}
    trace=[(len(live),len(bd))]
    while True:
        keep=set(gates); bk=set(gates)
        for i in live-gates:
            if i in bd:
                ms={s for j,e,s in M[i] if j in live and (e==1 or (e==0 and j in bd))}
                R=full^B[i]
                if any(s&R==s and (R^s) in ms for s in ms):bk.add(i)
            ms={s for j,e,s in M[i] if j in live and not (i==j and e==-1)}
            if any(s&t==0 and (full^(s|t)) in ms for s in ms for t in ms):keep.add(i)
        keep |= bk
        trace.append((len(keep),len(bk)))
        if keep==live and bk==bd:break
        assert keep<=live and bk<=bd
        live=keep; bd=bk
    return len(S),sum(map(len,M)),trace,len(live-gates)


def parent_options(k):
    return [b for b in product(range(2),repeat=k) if b[0]==0 and max(b.count(0),b.count(1))<=2]


def long_cycle(k, masks):
    edges=cycle5()+[(i,i+5) for i in range(5)]+[(i+5,10+2*i+j) for i in range(5) for j in range(2)]
    for a in range(5*k):
        i=2*a%5; c=a//5
        edges.extend([(20+a,10+2*i+masks[i][c]),(20+a,20+(a+1)%(5*k))])
    return graph(20+5*k,edges)


def has6(g):
    def dfs(v,w,seen,length):
        if length==6:return w==v
        return any(dfs(v,u,seen|{u},length+1) for u in g[w] if (u==v and length==5) or u not in seen)
    return any(dfs(v,v,{v},0) for v in range(len(g)))


def long_check(k):
    reject6=reject4=0; survivors=[]
    for masks in product(parent_options(k),repeat=5):
        H=long_cycle(k,masks)
        if has6(H):reject6+=1; continue
        D,C=metrics(H)
        if any(D[a][b]<=4 and C[a][b]>1 for a,b in combinations(range(20,20+5*k),2)):
            reject4+=1;continue
        survivors.append(masks)
    return reject6,reject4,survivors


def ten_demands():
    H=long_cycle(2,((0,1),)*5); D,C=metrics(H)
    ports=[10+2*(2*a%5)+a//5 for a in range(10)]
    demand={frozenset((a,b)) for a,b in combinations(range(10),2) if D[ports[a]][ports[b]]==5 and C[ports[a]][ports[b]]>=2}
    assert demand=={frozenset((a,(a+s)%10)) for a in range(10) for s in (3,4)}
    assert all(len([e for e in demand if a in e])==4 for a in range(10))
    assert all(len({2*b%5 for b in range(10) if frozenset((a,b)) in demand})==4 for a in range(10))
    # D-to-D lateral edges require star labels (cyclic distance two).
    permitted={e for e in demand if ((2*min(e)-2*max(e))%5) in (2,3)}
    assert permitted=={frozenset((a,(a+4)%10)) for a in range(10)}
    # Both available edges are forced, but their two-step pairs are NOT demands.
    assert all(frozenset((a,(a+8)%10)) not in demand for a in range(10))
    return len(demand)


if __name__=='__main__':
    a=profile_prune(*three_arm(3)); b=profile_prune(*single_d_cycle(3))
    print('three-arm',a); print('single D-cycle',b)
    assert a==(516,6042,[(516,49),(286,35),(169,31),(107,27),(70,22),(51,15),(37,14),(22,12),(12,9),(11,9),(10,9),(9,9),(9,9)],0)
    assert b==(438,2818,[(438,40),(101,20),(21,10),(15,10),(10,10),(10,10)],0)
    for k,target in [(2,(21,10,[((0,1),)*5])),(3,(210,33,[])),(4,(211,32,[]))]:
        got=long_check(k); print('long cycle',k,got);assert got==target
    print('ten-cycle demanded pairs',ten_demands());print('PASS')
