"""Connected split-graph lift witnessing gamma(G)/(k gamma(F))=2/(k+1)."""
from itertools import combinations
from math import comb
from collections import deque

def verify(r):
    m=2*r
    sets=list(combinations(range(m),r))
    n=m+len(sets)
    adj=[set() for _ in range(n)]
    G=[set() for _ in range(n*r)]
    def edge(u,v,shift):
        adj[u].add(v); adj[v].add(u)
        for i in range(r):
            a=u*r+i; b=v*r+(i+shift)%r
            G[a].add(b); G[b].add(a)
    for u,v in combinations(range(m),2): edge(u,v,v//2-u//2)
    for j,S in enumerate(sets,m):
        for t,u in enumerate(S): edge(u,j,t)
    D={u*r for u in range(m)}
    assert all(G[v]&D for v in range(len(G)))
    assert all({w//r for w in G[v]}==adj[v//r] and len(G[v])==len(adj[v//r]) for v in range(len(G)))
    seen={0}; Q=deque([0])
    while Q:
        v=Q.popleft()
        for w in G[v]-seen: seen.add(w); Q.append(w)
    assert len(seen)==len(G)
    I=set(range(m*r,n*r)); cap=comb(m-1,r-1)
    assert all(len((G[v]|{v})&I)<=cap for v in range(n*r))
    assert len(I)==m*cap
    assert min(t+(comb(m-t,r) if m-t>=r else 0) for t in range(m+1))==r+1
    print('PASS r=',r,'base order=',n,'cover order=',n*r,'gamma base=',r+1,'gamma cover=',m)

if __name__=='__main__':
    for r in range(2,7): verify(r)
