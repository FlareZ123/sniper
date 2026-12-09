#!/usr/bin/env python3
"""Independent integer checks for clustered-spider counterexamples."""
from collections import deque
from itertools import combinations

def build(d,p,c,s):
    assert 6<=p<=d and c>=2 and s>=1
    q=(p-2)//4; t=q+1; h=d-q
    adj=[[]]
    def path(v,length):
        for _ in range(length):
            w=len(adj);adj.append([v]);adj[v].append(w);v=w
        return v
    hubs=[]; leaves=[]
    for _ in range(c):
        hub=path(0,t);hubs.append(hub)
        leaves.append([path(hub,h) for _ in range(s)])
    return adj,hubs,leaves,q

def distances(adj):
    rows=[]
    for v in range(len(adj)):
        dd=[-1]*len(adj);dd[v]=0;todo=deque([v])
        while todo:
            x=todo.popleft()
            for y in adj[x]:
                if dd[y]==-1:dd[y]=dd[x]+1;todo.append(y)
        assert min(dd)>=0;rows.append(dd)
    return rows

def check(d,p,c,s):
    adj,hubs,leaves,q=build(d,p,c,s);D=distances(adj);n=len(adj)
    B=[{v for v in range(n) if D[h][v]<=q} for h in hubs]
    assert n==1+c*(q+1+s*(d-q))
    assert all(not (X&Y) for X,Y in combinations(B,2))
    U=set().union(*B)
    assert all(D[x][y]<=p for x,y in combinations(U,2))
    R=[]
    for i,ls in enumerate(leaves):
        for ell in ls:
            rr={v for v in range(n) if D[v][ell]<=d}-B[i]
            assert rr
            assert not rr&U
            R.append(rr)
    assert all(not (X&Y) for X,Y in combinations(R,2))
    S=[hubs[0]]+[v for ls in leaves[1:] for v in ls]
    assert all(D[x][y]>p for x,y in combinations(S,2))
    assert all(min(D[v][x] for x in S)<=d for v in range(n))
    g=(c-1)*s+1
    assert len(S)==g
    z=n+d+1-d*g
    violates=(z<0 or 4*n>z*z)
    return n,g,violates

if __name__=='__main__':
    assert check(6,6,5,2)==(61,9,True)
    count=0
    for d in range(6,16):
        for p in range(6,d+1):
            for c in range(2,7):
                for s in range(1,4):
                    check(d,p,c,s);count+=1
    print('Checked',count,'explicit clustered spiders, including the 61-vertex counterexample.')
