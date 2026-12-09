#!/usr/bin/env python3
"""Polynomial-delay enumeration of minimal ordinary/skew forcing sets.

No dependency for the algorithm. The optional atlas replay uses NetworkX.
The output order is processing order, not discovery order, so the work between
outputs and after the final output is at most one polynomial-size expansion.
"""
from collections import deque, Counter
import argparse


def bits(s):
    while s:
        t=s&-s; yield t.bit_length()-1; s^=t


def closure(adj, S, skew=False, chronology=False):
    n=len(adj); blue=S
    w=[sum(not ((blue>>v)&1) for v in ns) for ns in adj]
    q=deque(u for u in range(n) if w[u]==1 and (skew or (blue>>u)&1))
    seq=[]
    while q:
        u=q.popleft()
        if w[u]!=1 or (not skew and not (blue>>u)&1): continue
        v=next(v for v in adj[u] if not (blue>>v)&1)
        blue |= 1<<v
        if chronology: seq.append((u,v))
        for t in adj[v]:
            w[t]-=1
            if w[t]==1 and (skew or (blue>>t)&1):q.append(t)
        if not skew and w[v]==1:q.append(v)
    return (blue,seq) if chronology else blue


def minimize(adj,S,skew=False):
    full=(1<<len(adj))-1
    assert closure(adj,S,skew)==full
    for v in bits(S):
        T=S^(1<<v)
        if closure(adj,T,skew)==full:S=T
    return S


class BitTrie:
    """Deterministic membership/insert, O(n) per n-bit key."""
    def __init__(self,n): self.n=n;self.children=[[-1,-1]];self.terminal=[False]
    def add(self,S):
        i=0
        for k in range(self.n):
            b=(S>>k)&1;j=self.children[i][b]
            if j<0:
                j=len(self.children);self.children[i][b]=j
                self.children.append([-1,-1]);self.terminal.append(False)
            i=j
        if self.terminal[i]:return False
        self.terminal[i]=True;return True


def masks(adj,skew=False):
    return [sum(1<<v for v in ns) | (0 if skew else 1<<u) for u,ns in enumerate(adj)]


def neighbors(adj,S,rulemasks,skew=False):
    for v in bits(S):
        for u in adj[v]:
            A=rulemasks[u]&~(1<<v)
            yield minimize(adj,(S^(1<<v))|A,skew)


def enumerate_minimal(adj,skew=False):
    n=len(adj);rm=masks(adj,skew);seen=BitTrie(n)
    start=minimize(adj,(1<<n)-1,skew);seen.add(start);q=deque([start])
    while q:
        S=q.popleft()
        yield S
        for T in neighbors(adj,S,rm,skew):
            if seen.add(T):q.append(T)


def slow_closure(adj,S,skew=False):
    # Independent simultaneous set-based propagation for brute-force replay.
    B=set(bits(S));V=set(range(len(adj)))
    while True:
        T=set(B)
        for u in (V if skew else B):
            W=set(adj[u])-B
            if len(W)==1:T.update(W)
        if T==B:return B==V
        B=T


def exhaustive(adj,skew=False):
    full=1<<len(adj)
    ok=[slow_closure(adj,S,skew) for S in range(full)]
    return {S for S in range(full) if ok[S] and not any(ok[S^(1<<v)] for v in bits(S))}


def check_graph(adj,skew=False,all_paths=True):
    n=len(adj);V=(1<<n)-1;expected=exhaustive(adj,skew)
    got=list(enumerate_minimal(adj,skew));assert len(got)==len(set(got))
    assert set(got)==expected
    rm=masks(adj,skew)
    trans={(S,v,u):minimize(adj,(S^(1<<v))|(rm[u]&~(1<<v)),skew)
           for S in got for v in bits(S) for u in adj[v]}
    paths=steps=maxsteps=0
    if all_paths:
        for T in got:
            full,seq=closure(adj,T,skew,True);assert full==V
            rank={v:i+1 for i,(u,v) in enumerate(seq)}
            source={v:u for u,v in seq}
            for S in got:
                U=S;count=0
                while U!=T:
                    assert U&~T
                    v=max(bits(U&~T),key=rank.__getitem__)
                    U2=trans[U,v,source[v]]
                    assert not (U2>>v)&1
                    assert all(rank[w]<rank[v] for w in bits(U2&~T))
                    U=U2;count+=1
                assert count<=n-T.bit_count()
                paths+=1;steps+=count;maxsteps=max(maxsteps,count)
    return Counter(graphs=1,subset_tests=1<<n,solutions=len(got),arcs=len(trans),paths=paths,path_steps=steps),maxsteps


def replay():
    import networkx as nx
    graphs=list(nx.graph_atlas_g())
    for skew in (False,True):
        total=Counter();longest=0
        for G in graphs:
            adj=[tuple(G.neighbors(u)) for u in range(len(G))]
            c,m=check_graph(adj,skew);total.update(c);longest=max(longest,m)
        print(('SKEW' if skew else 'ORDINARY'),dict(total),'max_walk',longest,'PASS',flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--replay',action='store_true');a=p.parse_args()
    if a.replay:replay()
    else:
        G=[(1,3),(0,2),(1,3),(0,2)]
        print([list(bits(S)) for S in enumerate_minimal(G)])
