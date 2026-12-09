#!/usr/bin/env python3
"""Sharp NE witnesses at k=5,6 and every k>=8 (core/gateway strategy)."""
from collections import Counter
from itertools import combinations


def construct(k):
    if k==5:
        m=15;r=[3,3,2,2,2];w=[0,0,3,3,3]
        word=list(range(5))*2+[0,1]
        # For each of the three gateway classes, the pairs of source classes.
        gateway_pairs=[[] for _ in range(k)]
        for j in range(2,5):
            a,b=[i for i in range(2,5) if i!=j]
            gateway_pairs[j]=[(0,1),(0,a),(1,b)]
    elif k==6:
        m=12;r=[2,2,2,1,1,1];w=[0,0,0,3,3,3]
        word=list(range(6))+[0,1,2]
        gateway_pairs=[[] for _ in range(3)]+[[(0,1),(0,2),(1,2)] for _ in range(3)]
    elif k>=8:
        m=9;r=[1]*6+[0]*(k-6);w=[0]*6+[3]*(k-6)
        word=list(range(6))
        gateway_pairs=[[] for _ in range(6)]+[[(0,1),(2,3),(4,5)] for _ in range(k-6)]
    else: raise ValueError(k)
    p=[m-r[i]-w[i] for i in range(k)]
    C=lambda i,x:i*m+x
    W=lambda i,x:i*m+r[i]+x
    O=lambda i,x:i*m+r[i]+w[i]+x
    out=[set() for _ in range(k*m)];und=[set() for _ in out]
    def add(u,v):
        assert u//m!=v//m and v not in und[u],(u,v)
        out[u].add(v);und[u].add(v);und[v].add(u)
    seen=Counter();cyc=[]
    for i in word:cyc.append(C(i,seen[i]));seen[i]+=1
    assert [seen[i] for i in range(k)]==r
    for u,v in zip(cyc,cyc[1:]+cyc[:1]):add(u,v)
    def slots(V,i,j):
        return [v for v in V for _ in range(2-sum(y//m==j for y in und[v]))]
    cs=[list(range(i*m,i*m+r[i])) for i in range(k)]
    ws=[list(range(i*m+r[i],i*m+r[i]+w[i])) for i in range(k)]
    free={(i,j):slots(cs[i],i,j) for i in range(k) for j in range(k) if i!=j}
    for j in range(k):
        assert len(gateway_pairs[j])==w[j]
        for x,(a,b) in enumerate(gateway_pairs[j]):
            assert a!=b and a!=j and b!=j
            add(free[a,j].pop(),W(j,x));add(W(j,x),free[b,j].pop())
    for j in range(k):
        pos=0
        for i in range(k):
            if i==j:continue
            for u in free[i,j]:add(u,O(j,pos));pos+=1
        assert pos==p[j],(k,j,pos,p[j])
    for j in range(k):
        pos=0
        for i in range(k):
            if i==j:continue
            freew=slots(ws[i],i,j)
            assert len(freew)<=p[j]
            for v in freew:add(O(j,pos%p[j]),v);pos+=1
        assert pos>=p[j]
    for i,j in combinations(range(k),2):
        A=slots([O(i,x) for x in range(p[i])],i,j)
        B=slots([O(j,x) for x in range(p[j])],j,i)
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
    core=set(cyc);gate={u for Wj in ws for u in Wj}
    ordinary=set(range(k*m))-core-gate
    inc=[set() for _ in out]
    for u in range(k*m):
        assert Counter(v//m for v in und[u])=={j:2 for j in range(k) if j!=u//m}
        for v in out[u]:inc[v].add(u)
    for u in gate|ordinary:assert inc[u]&core
    for u in gate:assert out[u]&core
    for u in ordinary:assert out[u]&gate
    assert len(cyc)+2<m
    return m,cyc,gate,out,inc


def check(m,cyc,gate,out,inc):
    core=set(cyc);ext=set(range(len(out)))-core
    pos={x:i for i,x in enumerate(cyc)};n=len(cyc);tested=0
    for g,v in combinations(sorted(ext),2):
        if g not in gate and v not in gate:continue
        if g not in gate:g,v=v,g
        start=core|{g,v}
        for u in ext-{g,v}:
            moves={x:x for x in start}
            if v not in gate and u in gate and u in out[v]:moves[v]=u
            else:
                w=v if v in gate else min(out[v]&gate)
                assert w!=u
                r=min(out[g]&core);q=min(inc[u]&core)
                moves[g]=r;moves[v]=w
                i=pos[r]
                while cyc[i]!=q:
                    moves[cyc[i]]=cyc[(i+1)%n];i=(i+1)%n
                moves[q]=u
            end=set(moves.values())
            assert len(end)==len(start) and core<=end and u in end and end&gate
            assert all(x==y or y in out[x] for x,y in moves.items())
            tested+=1
    return tested

if __name__=='__main__':
    for k in (5,6,8,9,10,12,16):
        m,cyc,gate,out,inc=construct(k)
        print(k,len(out),len(cyc),len(gate),len(cyc)+2,m,check(m,cyc,gate,out,inc))
