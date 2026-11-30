#!/usr/bin/env python3
"""Exact directed two-terminal regression (NetworkX 3.6.1).
Oracle enumerates cuts and deletion components. Positive weights count edge
occurrences, zero-weight edges retain adjacency. Robust profile table is
finite sampled evidence, not the proof's MSO representative construction.
"""
from collections import Counter, defaultdict
from itertools import combinations
from random import Random
import json, networkx as nx

def maskset(xs): return sum(1<<x for x in xs)

def components(adj,mask):
    while mask:
        todo=mask&-mask; seen=todo
        while todo:
            bit=todo&-todo; todo^=bit
            new=adj[bit.bit_length()-1]&mask&~seen
            seen|=new; todo|=new
        yield seen; mask^=seen

def oracle(n,edges,h,r,protected):
    assert 1<=r<=h and sum(w==0 for _,_,w in edges)<=h-r
    if n<h or len(protected)<h: return False
    full=(1<<n)-1; adj=[0]*n
    for u,v,w in edges: adj[u]|=1<<v;adj[v]|=1<<u
    root=maskset(protected);rows=[]
    for deleted in combinations(range(n),h-1):
        cs=tuple(c for c in components(adj,full^maskset(deleted)) if c&root)
        if not cs:return False
        rows.append(cs)
    opts=[]
    for s in range(1,full,2):
        if sum(w for u,v,w in edges if ((s>>u)^(s>>v))&1)>=r:continue
        choices=[z for z in (s,full^s) if z.bit_count()>=h and z&root]
        if not choices:return False
        opts.append(choices)
    opts.sort(key=lambda xs:(len(xs),min(z.bit_count() for z in xs)))
    def dfs(i,current):
        while i<len(opts) and len(opts[i])==1:
            z=opts[i][0];current=[tuple(c for c in cs if c&z) for cs in current]
            if any(not cs for cs in current):return False
            i+=1
        if i==len(opts):return True
        for z in opts[i]:
            after=[tuple(c for c in cs if c&z) for cs in current]
            if all(after) and dfs(i+1,after):return True
        return False
    return dfs(0,rows)

def graph(n,edges):
    G=nx.Graph();G.add_nodes_from(range(n))
    for u,v,w in edges:
        if G.has_edge(u,v):G[u][v]['w']+=w
        else:G.add_edge(u,v,w=w)
    return G

def norm(G,u,v):
    order=[u,v]+sorted(set(G)-{u,v})
    return nx.relabel_nodes(G,{x:i for i,x in enumerate(order)},copy=True)

def edgegraph(w):return graph(2,[(0,1,w)])
def capacity(G,s):return sum(d['w'] for u,v,d in G.edges(data=True) if (u in s)!=(v in s))
def mincut(G,u,v,r):return min(r,int(nx.minimum_cut_value(G,u,v,capacity='w')))

def attach(parts):
    out=nx.Graph();out.add_node(0);prev=0
    for G in parts:
        mp={0:prev,1:len(out)}
        for x in sorted(set(G)-{0,1}):mp[x]=len(out)+len(mp)-1
        out.add_nodes_from(mp.values())
        out.add_weighted_edges_from(((mp[u],mp[v],d['w']) for u,v,d in G.edges(data=True)),weight='w')
        prev=mp[1]
    return norm(out,0,prev)

def blockchain(G):
    inc=nx.Graph();blocks=list(nx.biconnected_components(G))
    for i,B in enumerate(blocks):inc.add_edges_from(((0,x),(1,i)) for x in B)
    path=nx.shortest_path(inc,(0,0),(0,1))
    return [norm(G.subgraph(blocks[path[i][1]]).copy(),path[i-1][1],path[i+1][1]) for i in range(1,len(path),2)]

def cap_graph(G,r):
    X=G.copy()
    for u,v in X.edges:X[u][v]['w']=min(r,X[u][v]['w'])
    return X

def robust_profile(G,r):
    W=G.copy()
    if W.has_edge(0,1):W.remove_edge(0,1)
    try:paths=list(nx.node_disjoint_paths(W,0,1,cutoff=2))
    except nx.NetworkXException:return None
    if len(paths)<2 or any(len(P)<3 for P in paths):return None
    D=list(dict.fromkeys(x for P in paths for x in (P[1],P[-2])))
    verts=sorted(set(G)-{0,1}); zlist=[None]+verts;U={};V={}
    for z in zlist:
        H={z} if z is not None else set()
        U[z]=set(nx.node_connected_component(G.subgraph(set(G)-{1}-H),0))
        V[z]=set(nx.node_connected_component(G.subgraph(set(G)-{0}-H),1))
    allcuts=[]
    for m in range(1<<len(verts)):
        s={0}|{x for i,x in enumerate(verts) if m>>i&1};allcuts.append((s,capacity(G,s)))
    def cut(U0,V0):
        if U0&V0:return r
        return min([r]+[c for s,c in allcuts if U0<=s and not V0&s])
    pairs={z:(cut(U[z],{1}),cut({0},V[z])) for z in zlist}
    mat=tuple(cut(U[z],V[w]) for z in D for w in D)
    for z in zlist:
        for w in zlist:
            if z not in D or w not in D:assert U[z]&V[w],(G.edges(),z,w,D,paths)
    return (cut({0},{1}),pairs[None],tuple(pairs[z] for z in D),tuple(sorted({pairs[z] for z in verts if z not in D})),mat)

def triangle():return graph(5,[(0,2,1),(1,3,1),(2,3,1),(2,4,1),(3,4,1)])

def compress_serial(parts,r,stats):
    if not parts:return []
    vals=[mincut(G,0,1,r) for G in parts];m=min(vals);i=vals.index(m);j=len(vals)-1-vals[::-1].index(m)
    left=compress_serial(parts[:i],r,stats);right=compress_serial(parts[j+1:],r,stats)
    if i==j:mid=[parts[i]]
    elif m>=2:
        mid=[parts[i]]
        if i+1<j:mid.append(edgegraph(min(vals[i+1:j])));stats['shielded_middle']+=1
        mid.append(parts[j])
    else:
        assert len(parts[i])==len(parts[j])==2
        if all(x==1 for x in vals[i:j+1]):mid=[edgegraph(1)];stats['unit_path']+=1
        else:mid=[triangle()];stats['unit_triangle']+=1
    return left+mid+right

def reduce(G,r,stats,table):
    stats['recursive_calls']+=1;G=cap_graph(G,r);mu=mincut(G,0,1,r)
    if mu==r:stats['saturated_mincut']+=1;return edgegraph(r)
    out=[]
    for B in blockchain(G):
        b=mincut(B,0,1,r)
        if len(B)==2:R=B
        elif b==r:R=edgegraph(r);stats['saturated_block']+=1
        elif B.has_edge(0,1):
            c=B[0][1]['w'];assert 1<=c<r
            W=B.copy();W.remove_edge(0,1);assert nx.is_connected(W)
            R=reduce(W,r-c,stats,table)
            if R.has_edge(0,1):R[0][1]['w']+=c
            else:R.add_edge(0,1,w=c)
            R=cap_graph(R,r);stats['budget_drop']+=1
        else:
            p=robust_profile(B,r);assert p is not None
            R=table.get((r,p),B).copy()
            if len(R)<len(B):stats['robust_substitution']+=1
        assert mincut(R,0,1,r)==b;out.append(R)
    rep=attach(compress_serial(out,r,stats));assert mincut(rep,0,1,r)==mu
    return rep

def random_connected(n,rng,weights=(1,1,1,2,3)):
    G=nx.Graph();G.add_nodes_from(range(n))
    for v in range(1,n):G.add_edge(v,rng.randrange(v),w=rng.choice(weights))
    p=rng.choice([.08,.18,.35,.55,.8])
    for u,v in combinations(range(n),2):
        if not G.has_edge(u,v) and rng.random()<p:G.add_edge(u,v,w=rng.choice(weights))
    return G

def glue(A,W):
    n,edges=A;mp={0:0,1:1,**{v:n+v-2 for v in W if v>=2}}
    return n+len(W)-2,edges+[(mp[u],mp[v],d['w']) for u,v,d in W.edges(data=True)]

def context(rng,h,r):
    n=rng.randrange(h,h+2);p=rng.choice([.1,.3,.6,.9]);edges=[]
    for u,v in combinations(range(n),2):
        if rng.random()<p:edges.append((u,v,rng.choice([1,1,2,3,4])))
    q=rng.randrange(h-r+1)
    for i in range(q):
        u,v=rng.sample(range(n),2);edges.append((u,v,0))
    protected=list(range(n)) if rng.random()<.7 else rng.sample(range(n),h)
    return (n,edges),protected

def run():
    rng=Random(141549);stats=Counter();checks=Counter();table={};buckets=defaultdict(list)
    for n in range(4,6):
        es=list(combinations(range(n),2))
        for z in range(1<<len(es)):
            G=graph(n,[(u,v,1) for i,(u,v) in enumerate(es) if z>>i&1])
            if not nx.is_connected(G):continue
            for r in (2,3,4):
                p=robust_profile(G,r)
                if p is None:continue
                key=(r,p)
                if key not in table or len(G)<len(table[key]):table[key]=G
                if len(buckets[key])<5:buckets[key].append(G)
    for i in range(200):
        G=random_connected(rng.randrange(4,8),rng);r=rng.randrange(2,6);p=robust_profile(G,r)
        if p is not None:
            key=(r,p)
            if key not in table or len(G)<len(table[key]):table[key]=G
            if len(buckets[key])<5:buckets[key].append(G)
    def compare(W,R,h,r,A,protected,kind):
        n,e=glue(A,W);nn,ee=glue(A,R)
        ans=oracle(n,e,h,r,protected);ans2=oracle(nn,ee,h,r,protected)
        assert ans==ans2,(kind,h,r,A,protected,list(W.edges(data=True)),list(R.edges(data=True)),ans,ans2)
        checks[kind]+=1;checks['YES' if ans else 'NO']+=1;checks['zero_context']+=sum(w==0 for _,_,w in A[1])>0
        checks['strict_vertex_reduction']+=len(R)<len(W)
        if kind=='profile':checks['profile_strict_reduction']+=len(R)<len(W)
    keys=[key for key,b in buckets.items() if len(b)>1]
    for i in range(150):
        key=rng.choice(keys);r=key[0];W=rng.choice(buckets[key]);R=table[key]
        h=r+rng.randrange(2);A,prot=context(rng,h,r);compare(W,R,h,r,A,prot,'profile')
    for n in range(2,6):
        es=list(combinations(range(n),2))
        for z in range(1<<len(es)):
            W=graph(n,[(u,v,1) for i,(u,v) in enumerate(es) if z>>i&1])
            if not nx.is_connected(W):continue
            for r in (2,3):
                R=reduce(W,r,stats,table);h=r+rng.randrange(2);A,prot=context(rng,h,r)
                compare(W,R,h,r,A,prot,'exhaustive_regions')
    for i in range(300):
        mode=i%4
        if mode==0:W=random_connected(rng.randrange(3,8),rng)
        elif mode==1:W=attach([edgegraph(rng.randrange(1,4)) for _ in range(rng.randrange(2,7))])
        elif mode==2:W=attach([edgegraph(1),random_connected(rng.randrange(3,5),rng),edgegraph(1)])
        else:
            W=edgegraph(rng.randrange(1,4))
            for j in range(rng.randrange(1,5)):W=attach([edgegraph(rng.randrange(1,3)),W]);W.add_edge(0,1,w=1)
        r=rng.randrange(2,5);h=r+rng.randrange(2);R=reduce(W,r,stats,table);A,prot=context(rng,h,r)
        compare(W,R,h,r,A,prot,'weighted_regions')
    sizes={}
    for r in range(2,7):
        W=edgegraph(1)
        for i in range(300):W=attach([edgegraph(1),W]);W.add_edge(0,1,w=1)
        R=reduce(W,r,stats,table);sizes[r]={'original':len(W),'representative':len(R),'cut':mincut(R,0,1,r)}
    print(json.dumps({'profile_table':len(table),'matching_profile_buckets':len(keys),'checks':dict(checks),'reductions':dict(stats),'nested_fans':sizes},indent=2,sort_keys=True))
if __name__=='__main__':run()
