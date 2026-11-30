#!/usr/bin/env python3
"""Exact constructor and independent signed-domination checks.
Output graph vertices zero-indexed; optional q argument must be odd.
Only standard library. Graph construction is a chain of small bipartite blocks.
"""
from collections import defaultdict
from functools import lru_cache

class Graph:
    def __init__(self):
        self.adj=[]
    def add(self, neighbors=()):
        i=len(self.adj); self.adj.append(set())
        for j in neighbors:self.link(i,j)
        return i
    def link(self,i,j):
        assert i!=j and j not in self.adj[i]
        self.adj[i].add(j);self.adj[j].add(i)
    def graft(self,n,edges,root_in=None,old=None):
        v=[]
        for i in range(n):v.append(old if i==root_in else self.add())
        for i,j in edges:self.link(v[i],v[j])
        return v
    def edges(self):
        return [(i,j) for i,ns in enumerate(self.adj) for j in sorted(ns) if i<j]

# H_S = C4 with a pendant root.
S_EDGES=[(0,2),(0,3),(0,4),(1,2),(1,3)]
# H_R has input 2 and output 4.
R_EDGES=[(0,3),(0,4),(0,5),(0,6),(1,3),(1,5),(1,6),(2,3),(2,4)]
# H_T = K_{2,3} with a pendant root 2, then a two-edge root path.
T_EDGES=[(0,3),(0,4),(0,5),(1,3),(1,4),(1,5),(2,3),(2,6),(6,7)]

def path(g,r,n):
    for _ in range(n):r=g.add([r])
    return r

def reset(g,r):return path(g,r,4)

def reflect_plus(g,r):
    """(A,B)->(A,2A-B)."""
    v=g.graft(5,S_EDGES);g.link(r,v[4]);return reset(g,r)

def reflect_minus(g,r):
    """(A,B)->(A,-2A-B)."""
    v=g.graft(7,R_EDGES,2,r)
    return reset(g,path(g,v[4],2))

def translate(g,r,sign):
    """(A,B)->(A,B+sign*4A)."""
    if sign==1:return reflect_plus(g,reflect_minus(g,r))
    if sign==-1:return reflect_minus(g,reflect_plus(g,r))
    raise ValueError(sign)

def triple_minus_four(g,r):
    """(A,B)->(A,3B-2A); at A=1, D->3D-4."""
    v=g.graft(8,T_EDGES);g.link(r,v[7]);return reset(g,r)

def construct(q):
    if not isinstance(q,int) or q%2!=1:raise ValueError('q must be an odd integer')
    steps=[];z=q
    while abs(z)>1:
        delta=next(d for d in (-4,0,4) if (z-d)%3==0)
        steps.append(delta);z=(z-delta)//3
    g=Graph();r=g.add();r=path(g,r,2) # P3 rooted at a leaf: (1,0)
    if z==-1:r=reflect_minus(g,r)
    for delta in reversed(steps):
        r=triple_minus_four(g,r)
        for _ in range((delta+4)//4):r=translate(g,r,1)
    return g,r

def signed_direct(g,root):
    """Exhaustive dominating-set enumeration for small gadget graphs."""
    n=len(g.adj);full=(1<<n)-1;rb=1<<root
    nb=[(1<<i)|sum(1<<j for j in ns) for i,ns in enumerate(g.adj)]
    out=[0,0,0]
    for s in range(1<<n):
        covered=0
        for i in range(n):
            if s>>i&1:covered|=nb[i]
        if covered|rb!=full:continue
        out[0 if s&rb else (1 if covered&rb else 2)]+=(-1)**s.bit_count()
    return tuple(out)

def signed_leaf_blocks(g,root):
    """Independent exact decomposition by cut vertices, using all three states.

    This is not the constructor's two-state arithmetic: it finds rooted blocks
    using connected components after deleting an articulation, independently
    enumerates their local vertex choices and combines three state vectors.
    The chain has blocks of size <=7, so this is polynomial in its size.
    """
    n=len(g.adj);adj=[frozenset(ns) for ns in g.adj]
    # Tarjan edge-biconnected vertex blocks.
    disc=[-1]*n;low=[0]*n;stack=[];blocks=[];tick=0
    def dfs(u,parent):
        nonlocal tick
        disc[u]=low[u]=tick;tick+=1
        for v in adj[u]:
            if disc[v]<0:
                stack.append((u,v));dfs(v,u);low[u]=min(low[u],low[v])
                if low[v]>=disc[u]:
                    block=set()
                    while True:
                        a,b=stack.pop();block.update((a,b))
                        if (a,b)==(u,v):break
                    blocks.append(tuple(sorted(block)))
            elif v!=parent and disc[v]<disc[u]:
                low[u]=min(low[u],disc[v]);stack.append((u,v))
    dfs(root,-1);assert all(t>=0 for t in disc) and not stack
    at=[[] for _ in range(n)]
    for i,vs in enumerate(blocks):
        for v in vs:at[v].append(i)
    def merge(a,b):
        # Identify two copies of root, correcting weight -1 in selected state.
        A,B,C=a;X,Y,Z=b
        return (-A*X,B*Y+B*Z+C*Y,C*Z)
    def vertex(v,parent):
        t=(-1,0,1)
        for b in at[v]:
            if b!=parent:t=merge(t,block_state(b,v))
        return t
    def block_state(b,r):
        vs=blocks[b];others=[v for v in vs if v!=r]
        w={v:vertex(v,b) for v in others};out=[0,0,0]
        # For each selected subset of block, if a child vertex is unselected,
        # it may be undominated inside its descendants only if a block neighbor
        # is selected. Root state depends only on local block domination.
        for mask in range(1<<len(vs)):
            sel={v for i,v in enumerate(vs) if mask>>i&1};val=-1 if r in sel else 1
            for v in others:
                A,B,C=w[v]
                val*=A if v in sel else B+(C if adj[v]&sel else 0)
            out[0 if r in sel else (1 if adj[r]&sel else 2)]+=val
        return tuple(out)
    return vertex(root,-1),blocks

def check_graph(g,r,q):
    import sys
    sys.setrecursionlimit(max(3000,3*len(g.adj)))
    color={r:0};stack=[r]
    while stack:
        u=stack.pop()
        for v in g.adj[u]:
            if v not in color:color[v]=1-color[u];stack.append(v)
            else:assert color[u]!=color[v]
    assert len(color)==len(g.adj)
    assert max(map(len,g.adj))<=4
    assert len(g.adj[r])==1
    actual,blocks=signed_leaf_blocks(g,r)
    assert actual==(1,q-1,-1),(q,actual)
    assert max(map(len,blocks),default=1)<=7
    # Exact width-2 check of each small block by elimination search.
    def width2(nodes,adj):
        if not nodes:return True
        for u in nodes:
            ns=adj[u]&nodes
            if len(ns)>2:continue
            new={v:set(adj[v]) for v in nodes-{u}}
            if len(ns)==2:
                a,b=ns;new[a].add(b);new[b].add(a)
            if width2(nodes-{u},new):return True
        return False
    assert all(width2(set(vs),{u:set(g.adj[u]) for u in vs}) for vs in blocks)

def gadget_checks():
    g=Graph();v=g.graft(5,S_EDGES);assert signed_direct(g,v[4])==(-2,1,2)
    g=Graph();v=g.graft(7,R_EDGES);assert signed_direct(g,v[4])==(1,-2,-1)
    g.add([v[2]]);assert signed_direct(g,v[4])==(0,-1,0)
    g=Graph();v=g.graft(8,T_EDGES);assert signed_direct(g,v[7])==(2,1,-2)

if __name__=='__main__':
    import sys
    gadget_checks()
    if len(sys.argv)>1:
        q=int(sys.argv[1]);g,r=construct(q);check_graph(g,r,q)
        print(len(g.adj),len(g.edges()),r)
        for u,v in g.edges():print(u,v)
    else:
        cases=list(range(-255,256,2))+[10**30+1,-(10**30+1),3**70,-3**70]
        mx=0
        for q in cases:
            g,r=construct(q);check_graph(g,r,q);mx=max(mx,len(g.adj))
        print(f'{len(cases)} exact block-DP regressions; largest order {mx}; all gadget, degree, bipartition, treewidth checks pass')
