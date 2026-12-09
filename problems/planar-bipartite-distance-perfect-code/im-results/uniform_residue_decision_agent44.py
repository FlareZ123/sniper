#!/usr/bin/env python3
"""Exact finite certificate for the uniform-residue perfect-code reduction.
A=0 (internally covered, not selected), B=1 (uncovered), C=2 (selected).
All internal stubs ordered by appearance in the edge list; exterior stub last.
No external solver is needed for local and macro signatures.
--literal independently enumerates exact covers on expanded graphs.
"""
from collections import Counter
from itertools import product
import argparse

A,B,C=0,1,2
MATE=(A,C,B)
def sig(*words): return Counter({tuple('ABC'.index(x) for x in w):1 for w in words})
def fmt(s): return {''.join('ABC'[i] for i in t):c for t,c in sorted(s.items())}
Q=sig('CCC','BAA','ABA','AAB')
CUBE=[(1,2),(1,5),(2,3),(2,6),(3,7),(4,5),(4,7),(5,6),(6,7)]
CP=[1,4,3]
PRISM=[(1,2),(1,7),(2,3),(2,8),(3,4),(3,9),(4,5),(4,10),(5,11),(6,7),(6,11),(7,8),(8,9),(9,10),(10,11)]
PP=[1,6,5]

def adjacency(V,E,P):
    adj={a:[] for a in V}
    for a,b in E: adj[a].append(b);adj[b].append(a)
    for a in P: adj[a].append(None)
    assert all(len(adj[a])==3 for a in V)
    return adj

def calc(V,E,P,S,boundary=None):
    adj=adjacency(V,E,P)
    if boundary is not None:
        S=S.copy()
        for a,z in zip(P,boundary):S[a]=Counter({t:w for t,w in S[a].items() if t[-1]==z})
    order=[];done=set();x={};out=Counter()
    while len(order)<len(V):
        a=max((a for a in V if a not in done),key=lambda a:(sum(b in done for b in adj[a]),-len(S[a])))
        order.append(a);done.add(a)
    def dfs(i,w):
        if i==len(V):out[tuple(x[a][-1] for a in P)]+=w;return
        a=order[i]
        for s,m in S[a].items():
            if all(s[j]==MATE[x[b][adj[b].index(a)]] for j,b in enumerate(adj[a]) if b in x):
                x[a]=s;dfs(i+1,w*m);del x[a]
    dfs(0,1)
    return out

def perm(s,p):return Counter({tuple(t[i] for i in p):w for t,w in s.items()})
def cap(E,P,rnodes,R):
    V=list(range(1,max(max(e) for e in E)+1))
    return calc(V,E,P,{a:R if a in rnodes else Q for a in V})
R=cap(CUBE,CP,(),Q)
RECIPES={
    'F':({4,5,7,8,10},(0,1,2),sig('CCC','BAA','ABA')),
    'U':({2,4,5,7,8},(0,1,2),sig('BAA','ABA','AAB')),
    'W':({1,2,4,5,6,8},(0,1,2),sig('CAA','ACA','AAC')),
    'T':({1,2,5,6,7},(0,1,2),sig('CCC','BAA')),
    'Z':({8,11},(0,1,2),sig('BBB','CAA')),
}
SIG={'Q':Q,'R':R}; assert R==sig('BBB','CAA','ACA','AAC')
for name,(rn,p,expected) in RECIPES.items():
    SIG[name]=perm(cap(PRISM,PP,rn,R),p)
    assert SIG[name]==expected,(name,fmt(SIG[name]))
    print(name,fmt(SIG[name]))
P0=(0,1,2);P1=(1,0,2);P2=(0,2,1);P3=(2,0,1)
CLAUSE=[('R',P0),('F',P0),('F',P0),('F',P2),('Z',P1),('T',P0),('U',P0),('F',P3),('R',P0),('F',P0),('F',P0),('F',P0),('R',P0),('R',P0),('W',P0),('R',P0),('R',P0),('R',P0)]
CE=[(i,(i+1)%12) for i in range(12)]+[(12+i,12+(i+1)%6) for i in range(6)]
CPORT=[0,1,4,5,8,9]
CE+=list(zip([i for i in range(12) if i not in CPORT],range(12,18)))
VARIABLE=[('T',P0),('Z',P0),('T',P1),('Z',P0),('T',P1),('Z',P0)]
VE=[(i,(i+1)%6) for i in range(6)];VPORT=list(range(6))
def signatures(spec):return {i:perm(SIG[n],p) for i,(n,p) in enumerate(spec)}
def clause_boundary(mask):return tuple((B if j%2==0 else C) if mask>>(j//2)&1 else A for j in range(6))
for mask in range(8):
    b=clause_boundary(mask)
    c=calc(list(range(18)),CE,CPORT,signatures(CLAUSE),b)[b]
    assert c==int(mask.bit_count()==1),(mask,c)
    print('clause',mask,c)
var=calc(list(range(6)),VE,VPORT,signatures(VARIABLE))
assert var==sig('AAAAAA','CBCBCB');print('variable',fmt(var))

# Expand a macrovertex by a concrete patch. Each return is (vertex count,
# edge list, ordered boundary vertices); every substitution uses disjoint copies.
# For a one-vertex Q, all three boundary stubs occur at the same vertex.
PATCH={'Q':(1,[],[0,0,0]),'R':(7,[(a-1,b-1) for a,b in CUBE],[a-1 for a in CP])}
def expand(V,E,P,patches):
    adj=adjacency(V,E,P);shift=0;ep={};out=[]
    for a in V:
        n,ee,pp=patches[a];out.extend((u+shift,v+shift) for u,v in ee)
        ep[a]=[v+shift for v in pp];shift+=n
    for a,b in E:out.append((ep[a][adj[a].index(b)],ep[b][adj[b].index(a)]))
    return shift,out,[ep[a][-1] for a in P]
def orient(patch,p):
    n,e,pp=patch;return n,e,[pp[i] for i in p]
for name,(rn,p,_) in RECIPES.items():
    PATCH[name]=orient(expand(list(range(1,12)),PRISM,PP,{i:PATCH['R' if i in rn else 'Q'] for i in range(1,12)}),p)
def expand_spec(E,P,spec):return expand(list(range(len(spec))),E,P,{i:orient(PATCH[n],p) for i,(n,p) in enumerate(spec)})
VPATCH=expand_spec(VE,VPORT,VARIABLE);CPATCH=expand_spec(CE,CPORT,CLAUSE)
assert VPATCH[0]==192 and CPATCH[0]==488
print('expanded variable/clauses',VPATCH[0],CPATCH[0])

# Literal exact-cover enumeration, independent of signed-port contraction.
def exact_count(patch,boundary,cap=None):
    n,E,P=patch;assert len(set(P))==len(P)
    neigh=[1<<i for i in range(n)]
    for u,v in E:neigh[u]|=1<<v;neigh[v]|=1<<u
    target=(1<<n)-1;forbidden=0;required=0
    for p,z in zip(P,boundary):
        if z==B:target^=1<<p
        if z!=C:forbidden|=1<<p
        else:required|=1<<p
    allowed=0
    for i,nb in enumerate(neigh):
        if not (forbidden>>i&1) and nb&~target==0:allowed|=1<<i
    if required&~allowed:return 0
    def select(i,target,allowed):
        nb=neigh[i]
        if nb&~target:return None
        # Any center overlapping nb becomes unavailable.
        kill=0;t=nb
        while t:
            b=t&-t;t-=b;kill|=neigh[b.bit_length()-1]
        return target^nb,allowed&~kill
    t=required
    while t:
        b=t&-t;t-=b;i=b.bit_length()-1
        if not (allowed>>i&1):return 0
        z=select(i,target,allowed)
        if z is None:return 0
        target,allowed=z
    def rec(target,allowed):
        if target==0:return 1
        best=None;t=target
        while t:
            b=t&-t;t-=b;opt=neigh[b.bit_length()-1]&allowed
            if not opt:return 0
            if best is None or opt.bit_count()<best.bit_count():best=opt
            if opt.bit_count()==1:break
        count=0
        while best:
            b=best&-best;best-=b;i=b.bit_length()-1
            z=select(i,target,allowed)
            if z is not None:count+=rec(*z)
            if cap is not None and count>=cap:return count
        return count
    return rec(target,allowed)

def whole_macro(H):
    # H is a connected cubic bipartite plane graph; its sides are variables/clauses.
    import networkx as nx
    ok,emb=nx.check_planarity(H);assert ok
    col=nx.bipartite.color(H);V=[];E=[];spec={};port={};shift=0
    for a in H:
        var=col[a]==0
        e,p,s=(VE,VPORT,VARIABLE) if var else (CE,CPORT,CLAUSE)
        V.extend(range(shift,shift+len(s)));E.extend((u+shift,v+shift) for u,v in e)
        spec.update({shift+i:orient(PATCH[name],perm_) for i,(name,perm_) in enumerate(s)})
        nbr=list(emb.neighbors_cw_order(a));pairs=[0,1,2] if var else [0,2,1]
        for b,j in zip(nbr,pairs):port[a,b]=(shift+p[2*j],shift+p[2*j+1])
        shift+=len(s)
    # Every external stub was last in each gadget; append the incidence edges last.
    for a,b in H.edges():E.extend(zip(port[a,b],port[b,a]))
    return V,E,spec,col

def literal_tests(full=False):
    for name in ['R','F','U','W','T','Z']:
        actual=Counter({t:exact_count(PATCH[name],t) for t in product(range(3),repeat=3)})
        actual=+actual;assert actual==SIG[name],(name,fmt(actual))
        print('literal patch',name,PATCH[name][0],fmt(actual),flush=True)
    for b in [(A,)*6,(C,B)*3]:assert exact_count(VPATCH,b)==1
    for mask in range(8):assert exact_count(CPATCH,clause_boundary(mask))==int(mask.bit_count()==1)
    print('literal expanded variable and eight clause cases PASS',flush=True)
    if full:
        import networkx as nx
        import sys
        sys.setrecursionlimit(10000)
        for m in [4,6,8]:
            H=nx.circular_ladder_graph(m);V,E,spec,col=whole_macro(H)
            G=nx.Graph();G.add_nodes_from(V);G.add_edges_from(E)
            assert all(d==3 for _,d in G.degree()) and nx.is_bipartite(G) and nx.check_planarity(G)[0] and nx.edge_connectivity(G)==3
            n,ee,pp=expand(V,E,[],spec)
            G2=nx.Graph();G2.add_nodes_from(range(n));G2.add_edges_from(ee)
            assert len(ee)==len(G2.edges()) and all(d==3 for _,d in G2.degree()) and nx.is_bipartite(G2) and nx.check_planarity(G2)[0] and nx.edge_connectivity(G2)==3
            vs=[v for v in H if col[v]==0];cs=[v for v in H if col[v]==1]
            expect=sum(all(sum(v in I for v in H[c])==1 for c in cs) for I in ({vs[i] for i in range(len(vs)) if msk>>i&1} for msk in range(1<<len(vs))))
            actual=exact_count((n,ee,[]),[])
            assert actual==expect,(m,actual,expect)
            print('literal full',m,n,actual,flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--literal',action='store_true');parser.add_argument('--full',action='store_true');args=parser.parse_args()
    if args.literal or args.full:literal_tests(args.full)
