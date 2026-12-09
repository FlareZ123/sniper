#!/usr/bin/env python3
"""96-vertex rank-three NE counterexample and exact strategy replay."""
from collections import Counter
from itertools import combinations

def construct():
    k,m=4,24
    C=lambda i,x:i*m+x
    W=lambda i:i*m+5
    M=lambda i,x:i*m+6+x
    L=lambda i,x:i*m+10+x
    cs=[[C(i,x) for x in range(5)] for i in range(k)]
    ws=[[W(i)] for i in range(k)]
    ms=[[M(i,x) for x in range(4)] for i in range(k)]
    ls=[[L(i,x) for x in range(14)] for i in range(k)]
    cyc=[C(i,x) for x in range(5) for i in range(k)]
    out=[set() for _ in range(k*m)];und=[set() for _ in out]
    parent={};rank={}
    def add(u,v):
        assert u//m!=v//m and v not in und[u],(u,v)
        out[u].add(v);und[u].add(v);und[v].add(u)
    def slots(V,j):
        return [v for v in V for _ in range(2-sum(y//m==j for y in und[v]))]
    for u,v in zip(cyc,cyc[1:]+cyc[:1]):add(u,v)
    for j in range(k):
        add(slots(cs[(j-1)%k],j)[-1],W(j))
        parent[W(j)]=slots(cs[(j+1)%k],j)[-1]
        add(W(j),parent[W(j)]);rank[W(j)]=1
    for j in range(k):
        pos=0;ext=ms[j]+ls[j]
        for a in range(1,k):
            i=(j+a)%k
            for u in slots(cs[i],j):add(u,ext[pos]);pos+=1
        assert pos==len(ext)
    for j in range(k):
        pos=0
        for a in range(1,k):
            i=(j+a)%k
            for u in slots(ws[i],j):
                v=ms[j][pos];add(v,u);parent[v]=u;rank[v]=2;pos+=1
        assert pos==4
    for j in range(k):
        pos=0
        for a in range(1,k):
            i=(j+a)%k
            block=slots(ms[i],j)
            assert len(block)<=len(ls[j])
            for u in block:
                v=ls[j][pos%len(ls[j])];add(v,u)
                parent.setdefault(v,u);rank[v]=3;pos+=1
        assert pos==16
    for i,j in combinations(range(k),2):
        A=slots(ls[i],j);B=slots(ls[j],i)
        assert len(A)==len(B)>=3
        mult=Counter(zip(A,B))
        while any(n>1 for n in mult.values()):
            u,v=next(e for e,n in mult.items() if n>1)
            a,b=next(e for e in mult if e[0]!=u and e[1]!=v)
            for e in [(u,v),(a,b)]:
                mult[e]-=1
                if not mult[e]:del mult[e]
            assert (u,b) not in mult and (a,v) not in mult
            mult[u,b]=mult[a,v]=1
        for u,v in mult:add(u,v)
    core=set(cyc);ext=set(range(k*m))-core
    inc=[set() for _ in out]
    for u in range(k*m):
        assert Counter(v//m for v in und[u])=={j:2 for j in range(k) if j!=u//m}
        for v in out[u]:inc[v].add(u)
    for u in ext:
        assert inc[u]&core and parent[u] in out[u]
        assert rank.get(parent[u],0)==rank[u]-1
    assert Counter(rank.values())=={1:4,2:16,3:56}
    return cyc,out,inc,rank,parent

def replay(cyc,out,inc,rank,parent):
    core=set(cyc);ext=set(rank);pos={x:i for i,x in enumerate(cyc)};n=len(cyc)
    configs=checked=0
    for guards in combinations(sorted(ext),3):
        if any(sum(rank[g]<=i for g in guards)<i for i in (1,2,3)):continue
        configs+=1;G=set(guards);start=core|G
        for u in ext-G:
            moves={x:x for x in start}
            if any(parent[g]==u for g in G):moves[min(g for g in G if parent[g]==u)]=u
            else:
                selected={}
                for j in (3,2,1):
                    forced=parent[selected[j+1]] if j+1 in selected else None
                    if forced in G:selected[j]=forced
                    elif j==1 or sum(rank[g]<j for g in G)==j-1:
                        selected[j]=min(g for g in G if rank[g]==j)
                for g in selected.values():moves[g]=parent[g]
                a=parent[selected[1]];q=min(inc[u]&core)
                i=pos[a]
                while cyc[i]!=q:
                    moves[cyc[i]]=cyc[(i+1)%n];i=(i+1)%n
                moves[q]=u
            end=set(moves.values());H=end-core
            assert len(end)==len(start) and core<=end and u in end
            assert all(x==y or y in out[x] for x,y in moves.items())
            assert all(sum(rank[h]<=i for h in H)>=i for i in (1,2,3))
            checked+=1
    return configs,checked
if __name__=='__main__':
    D=construct();print(len(D[1]),len(D[0])+3,24,replay(*D))
