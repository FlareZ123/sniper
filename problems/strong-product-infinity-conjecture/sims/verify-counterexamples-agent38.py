#!/usr/bin/env python3
"""All-parameter counterexamples to strong-product infinity preservation."""
from collections import deque


def bfs(g,s):
    ds=[-1]*len(g);ds[s]=0;q=deque([s])
    while q:
        u=q.popleft()
        for v in g[u]:
            if ds[v]<0:
                ds[v]=ds[u]+1;q.append(v)
    assert min(ds)>=0
    return ds


def construct(d,p):
    assert d<p<2*d
    Q=p+1;n=2*Q+1;w=2*d+2;t=(d+1)//2
    G=[set() for _ in range(n)]
    def new():
        G.append(set());return len(G)-1
    def edge(u,v):
        if u!=v:
            G[u].add(v);G[v].add(u)
    layer_edges=[];N=1;ends=[]
    for length in (t-1,t-1,d-t):
        a=0
        for _ in range(length):
            b=N;N+=1;layer_edges.append((a,b));a=b
        ends.append(a)
    all_blocks=[];all_witness=[];all_cylinder=[];all_shortcuts=[]
    for e in range(n):
        u,v=e,(e+1)%n
        cyl=[[new() for _ in range(w)] for _ in range(N)]
        for row in cyl:
            for i in range(w): edge(row[i],row[(i+1)%w])
        for a,b in layer_edges:
            for i in range(w):
                for j in (-1,0,1):edge(cyl[a][i],cyl[b][(i+j)%w])
        for hub,a in zip((u,v),ends[:2]):
            for x in cyl[a]:edge(hub,x)
        z=u;short=[]
        for _ in range(d-1):
            y=new();edge(z,y);z=y;short.append(y)
        edge(z,v)
        all_blocks.append([u,v]+[x for row in cyl for x in row]+short)
        all_witness.append(cyl[ends[2]])
        all_cylinder.append(cyl)
        all_shortcuts.append(short)
    S=[(i,(i*Q)%n) for i in range(n)]
    return G,n,S,all_blocks,all_witness,all_cylinder,all_shortcuts


def check(d,p):
    Q=p+1
    G,n,S,blocks,W,cyl,short=construct(d,p)
    dh=[bfs(G,i) for i in range(n)]
    for i in range(n):
        for j in range(n):
            assert dh[i][j]==d*min((i-j)%n,(j-i)%n)
    for e,(block,ws,rows,sh) in enumerate(zip(blocks,W,cyl,short)):
        u,v=e,(e+1)%n
        assert all(dh[u][x]<=d and dh[v][x]<=d for x in block)
        assert all(dh[u][x]==dh[v][x]==d for x in ws)
        Dw=[bfs(G,x) for x in ws]
        union=set();intersection=set(range(len(G)))
        for row in Dw:
            near={i for i,x in enumerate(row) if x<=d}
            union|=near;intersection&=near
        assert intersection=={u,v}
        eligible={u,v}|{x for row in rows for x in row}
        assert union<=eligible
        if d<=3:
            for x in union:
                dx=bfs(G,x)
                assert all(dx[y]<=p for y in union)
    def cd(x,y):return min((x-y)%n,(y-x)%n)
    for i,(u,x) in enumerate(S):
        for v,y in S[i+1:]:assert max(dh[u][v],cd(x,y))>p
    for u in range(len(G)):
        mask=0
        for v,y in S:
            if dh[v][u]<=d:
                for j in range(-d,d+1):mask|=1<<((y+j)%n)
        assert mask==(1<<n)-1,(d,p,u)
    assert n%2==1
    assert n>2*d+1 and n<=2*(2*d+1)
    return len(G),len(G)*n,len(S)


if __name__=='__main__':
    count=V=PV=C=0
    for d in range(2,10):
        for p in range(d+1,2*d):
            v,pv,c=check(d,p)
            count+=1;V+=v;PV+=pv;C+=c
            print('pass',d,p,'factor',v,'product',pv,'centers',c,flush=True)
    print(count,'cases;',V,'factor vertices;',PV,'product vertices;',C,'centers; all passed',flush=True)
