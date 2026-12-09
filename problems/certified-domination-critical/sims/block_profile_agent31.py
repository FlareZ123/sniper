#!/usr/bin/env python3
"""Exact certified-domination deletion profiles on block graphs.

Algorithm uses a vertex/block incidence forest and fixed-size min-plus
messages; output-sensitive O(n+m) arithmetic operations.
Run without arguments for independent subset-enumeration diagnostics.
"""
from itertools import product, combinations
from math import inf
import random
import networkx as nx

CAP=3
TYPES=list(product(range(CAP+1),repeat=2))

def valid(s,c):
    return (c!=1) if s else (c>=1)

def opposite(s,p,q,missing=0):
    return min(2,(q if s else p)-missing)

def convolve(a,b,cap):
    d={}
    for x,A in a.items():
        for y,B in b.items():
            z=tuple(min(cap,i+j) for i,j in zip(x,y))
            zval=A+B
            if zval<d.get(z,inf): d[z]=zval
    return d

def scans(arr,cap,dim):
    ident={(0,)*dim:0}
    pre=[ident]
    for x in arr: pre.append(convolve(pre[-1],x,cap))
    suf=[None]*(len(arr)+1);suf[-1]=ident
    for i in range(len(arr)-1,-1,-1): suf[i]=convolve(arr[i],suf[i+1],cap)
    return pre,suf

def satadd(z,s):
    return min(CAP,z[0]+s),min(CAP,z[1]+1-s)

def atom(msg,p,q):
    return {xy:w for s,xy in [(0,(0,1)),(1,(1,0))]
            if (w:=msg.get((s,opposite(s,p,q)),inf))<inf}

def one_vertex(incoming):
    """v->B, where incoming excludes B."""
    out={}
    for s in (0,1):
        a={(0,):0}
        for m in incoming:
            a=convolve(a,{(r,):m[s,r] for r in range(3) if (s,r) in m},2)
        for r in range(3):
            x=min((s+w for (c,),w in a.items() if valid(s,min(2,c+r))),default=inf)
            if x<inf: out[s,r]=x
    return out

def one_block(incoming):
    """B->v, where incoming excludes v."""
    out={}
    for p,q in TYPES:
        a={(0,0):0}
        for m in incoming: a=convolve(a,atom(m,p,q),CAP)
        for s in (0,1):
            r=opposite(s,p,q)
            x=min((w for z,w in a.items() if satadd(z,s)==(p,q)),default=inf)
            if x<out.get((s,r),inf):out[s,r]=x
    return out

def all_vertex(incoming):
    """All v->B messages and the optimum of the full component."""
    outs=[{} for _ in incoming];value=inf
    for s in (0,1):
        pre,suf=scans([{(r,):m[s,r] for r in range(3) if (s,r) in m} for m in incoming],2,1)
        value=min(value,min((s+w for (c,),w in pre[-1].items() if valid(s,c)),default=inf))
        for i in range(len(incoming)):
            a=convolve(pre[i],suf[i+1],2)
            for r in range(3):
                x=min((s+w for (c,),w in a.items() if valid(s,min(2,c+r))),default=inf)
                if x<inf:outs[i][s,r]=x
    return outs,value

def all_block(incoming):
    """All B->v messages; cost of B-side after deleting v; internal edge profiles."""
    n=len(incoming);outs=[{} for _ in incoming]
    removed=[inf]*n
    edge={(i,j):inf for i in range(n) for j in range(i+1,n)}
    for p,q in TYPES:
        a=[atom(m,p,q) for m in incoming];pre,suf=scans(a,CAP,2)
        for i in range(n):
            z=convolve(pre[i],suf[i+1],CAP)
            removed[i]=min(removed[i],z.get((p,q),inf))
            for s in (0,1):
                r=opposite(s,p,q)
                x=min((w for z0,w in z.items() if satadd(z0,s)==(p,q)),default=inf)
                if x<outs[i].get((s,r),inf):outs[i][s,r]=x
            middle={(0,0):0}
            left=pre[i]
            for j in range(i+1,n):
                z2=convolve(convolve(left,middle,CAP),suf[j+1],CAP)
                for s,t in product((0,1),repeat=2):
                    cross=int(s!=t)
                    r1=opposite(s,p,q,cross);r2=opposite(t,p,q,cross)
                    if min(r1,r2)<0:continue
                    w1=incoming[i].get((s,r1),inf);w2=incoming[j].get((t,r2),inf)
                    if w1==inf or w2==inf:continue
                    x=min((w+w1+w2 for z0,w in z2.items() if satadd(satadd(z0,s),t)==(p,q)),default=inf)
                    if x<edge[i,j]:edge[i,j]=x
                middle=convolve(middle,a[j],CAP)
    return outs,removed,edge

def profiles(G):
    """Return gamma_c(G), vertex and edge deletion maps (original vertex labels)."""
    nodes=list(G); idx={v:i for i,v in enumerate(nodes)};n=len(nodes)
    adj=[[] for _ in nodes]
    for B in nx.biconnected_components(G):
        if any(not G.has_edge(u,v) for u,v in combinations(B,2)):raise ValueError('not a block graph')
        b=len(adj);inc=[idx[v] for v in B];adj.append(inc)
        for v in inc:adj[v].append(b)
    messages={};parents={};parts=[]
    for root in range(n):
        if root in parents:continue
        parents[root]=-1;order=[root]
        for x in order:
            for y in adj[x]:
                if y==parents[x]:continue
                if y in parents:raise ValueError('incidence graph not a forest')
                parents[y]=x;order.append(y)
        for x in reversed(order[1:]):
            p=parents[x];inc=[messages[y,x] for y in adj[x] if y!=p]
            messages[x,p]=(one_vertex if x<n else one_block)(inc)
        base=None;vert={};edge={};del_contrib={}
        for x in order:
            inc=[messages[y,x] for y in adj[x]]
            if x<n:
                outs,value=all_vertex(inc)
                if base is None:base=value
                else: assert base==value
            else:
                outs,removed,edges=all_block(inc)
                for i,y in enumerate(adj[x]): del_contrib[x,y]=removed[i]
                for (i,j),val in edges.items():edge[frozenset((nodes[adj[x][i]],nodes[adj[x][j]]))]=val
            for y,msg in zip(adj[x],outs): messages[x,y]=msg
        for x in order:
            if x<n:vert[nodes[x]]=sum(del_contrib[b,x] for b in adj[x])
        assert base<inf and all(x<inf for x in vert.values()) and all(x<inf for x in edge.values())
        parts.append((base,vert,edge))
    base=sum(x[0] for x in parts);verts={};edges={}
    for b,v,e in parts:
        verts.update({x:y+base-b for x,y in v.items()})
        edges.update({x:y+base-b for x,y in e.items()})
    return base,verts,edges

def brute(G):
    n=len(G);nodes=list(G);ind={v:i for i,v in enumerate(nodes)}
    masks=[sum(1<<ind[w] for w in G[v]) for v in nodes];full=(1<<n)-1
    for k in range(n+1):
        for inds in combinations(range(n),k):
            s=sum(1<<i for i in inds);o=full^s
            if all((m&o).bit_count()!=1 if (s>>i)&1 else m&s for i,m in enumerate(masks)):return k
    raise AssertionError

def check(G):
    b,vd,ed=profiles(G);assert b==brute(G),(G.edges,b,brute(G))
    for v,val in vd.items():
        H=G.copy();H.remove_node(v);assert val==brute(H),(G.edges,v,val,brute(H))
    for e,val in ed.items():
        H=G.copy();H.remove_edge(*e);assert val==brute(H),(G.edges,e,val,brute(H))
    return len(vd),len(ed)

def isblock(G):
    return all(all(G.has_edge(u,v) for u,v in combinations(B,2)) for B in nx.biconnected_components(G))

def random_block_graph(rng,n):
    G=nx.Graph();G.add_node(0)
    while len(G)<n:
        k=rng.randint(1,min(5,n-len(G)));vs=list(range(len(G),len(G)+k))
        if rng.random()<.85:vs.append(rng.choice(list(G)))
        G.add_nodes_from(vs);G.add_edges_from(combinations(vs,2))
    return G

def run():
    rng=random.Random(3102);t=nv=ne=0
    for G in [g for g in nx.graph_atlas_g() if isblock(g)]+[random_block_graph(rng,rng.randint(1,13)) for _ in range(240)]:
        a,b=check(G);t+=1;nv+=a;ne+=b
    for n in range(1,26):
        G=nx.complete_graph(n);a,v,e=profiles(G)
        assert a==(2 if n==2 else 1)
        assert set(v.values())=={0 if n==1 else 2 if n==3 else 1}
        assert set(e.values())==({2} if n==2 else {1} if n>=3 else set())
    print(f'PASS: {t} block forests, {nv} vertex deletions, {ne} edge deletions; K1..K25 profiles')
if __name__=='__main__':run()
