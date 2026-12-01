#!/usr/bin/env python3
"""Exact majority-C deletion profile DP for finite simple cactus graphs.

For fixed k, returns all attainable majority C-chromatic numbers after exactly
0,...,k edge deletions. Each value carries one witnessing deletion set.
Uses NetworkX only to construct and order the block-incidence forest.
"""
import itertools
import random
import networkx as nx

PAIRS = [(d,t) for d in range(3) for t in range(3-d)]
INDEX = {p:i for i,p in enumerate(PAIRS)}
NEG = None

def plus(*args):
    return None if any(a is None for a in args) else sum(args)

def vmax(args):
    return max((a for a in args if a is not None),default=None)

def add_witness(a,b):
    return a+b

def units(B):
    b0,b1,b2 = B
    assert b0 is not None
    if b1 is not None and b1 > b0:
        assert b1 == b0+1
        return (2 if b2 == b0+2 else 1,0)
    if b2 == b0+1:
        return 0,1
    assert b2 is None or b2 <= b0
    return 0,0

def vertex_messages(degree, children, k):
    # key = h, number of deleted edges incident at v, baseline gain, U, P
    accum = {(0,0,0,0,0):()}
    for child in children:
        nxt={}
        for (h,d,s,u,p),w in accum.items():
            for (h2,d2,B),w2 in child.items():
                if h+h2>k: continue
                U,P=units(B)
                key=(h+h2,d+d2,s+B[0],u+U,p+P)
                nxt.setdefault(key,add_witness(w,w2))
        accum=nxt
    result={}
    for (h,d,s,u,p),w in accum.items():
        profile=[]
        for ext,forced in PAIRS:
            cap=(degree-d-ext)//2-forced
            if cap<0: profile.append(None); continue
            take=min(cap,u)
            profile.append(s+take+min(p,(cap-take)//2))
        result.setdefault((h,tuple(profile)),w)
    return result

def bridge_messages(eid,child,k):
    result={}
    for (h,A),w in child.items():
        for d in range(2):
            if h+d>k:continue
            B=tuple(plus(A[INDEX[d,t]],d+t) if d+t<=1 else None for t in range(3))
            result.setdefault((h+d,d,B),w+((eid,) if d else ()))
    return result

def cycle_messages(edge_ids, children, k):
    # prefix state h, left/right D bits, any D in this cycle, matrix, zero-cut sum
    # matrix entries are row-major in left/right optional F bits.
    e0,e1=edge_ids[:2]
    acc={}
    for (h,A),w in children[0].items():
        for dl,dr in itertools.product(range(2),repeat=2):
            if h+dl+dr>k:continue
            mat=tuple(plus(A[INDEX[dl+dr,a+b]],dl+dr+a+b)
                      if dl+a<=1 and dr+b<=1 else None
                      for a,b in itertools.product(range(2),repeat=2))
            key=(h+dl+dr,dl,dr,bool(dl or dr),mat,A[INDEX[0,0]])
            acc.setdefault(key,w+((e0,) if dl else ())+((e1,) if dr else ()))
    for idx,child in enumerate(children[1:],2):
        eid=edge_ids[idx];nxt={}
        for (h,dl,dr,anyd,mat,z),w in acc.items():
            for (h2,A),w2 in child.items():
                for dn in range(2):
                    if h+h2+dn>k:continue
                    newmat=[]
                    for a,c in itertools.product(range(2),repeat=2):
                        if dl+a>1 or dn+c>1:
                            newmat.append(None);continue
                        vals=[plus(mat[2*a+b],A[INDEX[dr+dn,b+c]],dn+c)
                              for b in range(2) if dr+b<=1]
                        newmat.append(vmax(vals))
                    key=(h+h2+dn,dl,dn,anyd or bool(dn),tuple(newmat),z+A[INDEX[0,0]])
                    nxt.setdefault(key,w+w2+((eid,) if dn else ()))
        acc=nxt
    result={}
    for (h,dl,dr,anyd,mat,z),w in acc.items():
        B=[]
        for t in range(3):
            val=vmax(plus(mat[2*a+b],-1) for a,b in itertools.product(range(2),repeat=2) if a+b==t)
            if t==0 and not anyd: val=vmax((val,z))
            B.append(val)
        result.setdefault((h,dl+dr,tuple(B)),w)
    return result

def deletion_profiles(G,k=2):
    # Distinct internal ids for vertices and blocks, including noninteger labels.
    if G.is_multigraph() or G.is_directed() or nx.number_of_selfloops(G):raise ValueError('simple undirected graphs only')
    labels=list(G); n=len(labels); lookup={v:i for i,v in enumerate(labels)}
    g=nx.relabel_nodes(G,lookup,copy=True)
    E=list(g.edges); eid={frozenset(e):i for i,e in enumerate(E)}
    blocks=[]
    for edges in nx.biconnected_component_edges(g):
        sub={}
        for u,v in edges:
            sub.setdefault(u,[]).append(v);sub.setdefault(v,[]).append(u)
        if len(sub)>2 and any(len(x)!=2 for x in sub.values()):raise ValueError('not a cactus')
        blocks.append(sub)
    adj=[[] for _ in range(n+len(blocks))]
    for j,S in enumerate(blocks,n):
        for v in S:adj[v].append(j);adj[j].append(v)
    parent={}; roots=[]; order=[]
    for root in range(n):
        if root in parent:continue
        roots.append(root);parent[root]=-1;stack=[root]
        while stack:
            v=stack.pop();order.append(v)
            for w in adj[v]:
                if w==parent[v]:continue
                if w in parent:raise ValueError('block incidence not a forest')
                parent[w]=v;stack.append(w)
    messages={}
    for node in reversed(order):
        if node<n:
            messages[node]=vertex_messages(g.degree(node),[messages.pop(b) for b in adj[node] if b!=parent[node]],k)
        else:
            v=parent[node]; S=blocks[node-n]
            if len(S)==2:
                w=next(x for x in S if x!=v);messages[node]=bridge_messages(eid[frozenset((v,w))],messages.pop(w),k)
            else:
                # Block-local adjacency was constructed once from its edges.
                sub=S;seq=[v];prev=v;cur=next(iter(sub[v]))
                while cur!=v:
                    seq.append(cur);prev,cur=cur,next(x for x in sub[cur] if x!=prev)
                es=[eid[frozenset((a,b))] for a,b in zip(seq,seq[1:]+seq[:1])]
                messages[node]=cycle_messages(es,[messages.pop(w) for w in seq[1:]],k)
    allp={(0,0):()}
    for r in roots:
        rootp={}
        for (h,A),w in messages[r].items():rootp.setdefault((h,1+A[INDEX[0,0]]),w)
        new={}
        for (h,m),w in allp.items():
            for (h2,m2),w2 in rootp.items():
                if h+h2<=k:new.setdefault((h+h2,m+m2),w+w2)
        allp=new
    result=[{} for _ in range(k+1)]
    for (h,m),w in allp.items():result[h][m]=tuple((labels[E[i][0]],labels[E[i][1]]) for i in w)
    return result

def brute_M(g):
    # Independent exhaustive enumeration of crossing edge sets.
    E=list(g.edges);vs=list(g);N={v:i for i,v in enumerate(vs)};b=[g.degree(v)//2 for v in vs];d=[0]*len(vs)
    best=0
    def rec(j,F):
        nonlocal best
        if j==len(E):
            p=list(range(len(vs)))
            def find(x):
                while p[x]!=x:x=p[x]
                return x
            c=len(vs)
            for i,(u,v) in enumerate(E):
                if F>>i&1:continue
                a,z=find(N[u]),find(N[v])
                if a!=z:p[a]=z;c-=1
            best=max(best,c);return
        rec(j+1,F);u,v=map(N.get,E[j])
        if d[u]<b[u] and d[v]<b[v]:
            d[u]+=1;d[v]+=1;rec(j+1,F|(1<<j));d[u]-=1;d[v]-=1
    rec(0,0);return best

def check(g,k):
    p=deletion_profiles(g,k)
    for h in range(k+1):
        vals=set()
        for D in itertools.combinations(g.edges,h):
            q=g.copy();q.remove_edges_from(D);vals.add(brute_M(q))
        assert set(p[h])==vals,(list(g.edges),h,p[h],vals)
        for m,D in p[h].items():
            assert len(D)==h and len({frozenset(e) for e in D})==h
            q=g.copy();q.remove_edges_from(D);assert brute_M(q)==m

def bouquet(ls):
    g=nx.Graph();g.add_node(0);n=1
    for l in ls:
        v=[0,*range(n,n+l-1)];g.add_edges_from(zip(v,v[1:]+v[:1]));n+=l-1
    return g

def random_cactus(rng,n):
    g=nx.Graph();g.add_node(0)
    while len(g)<n:
        root=rng.randrange(len(g));a=len(g);s=rng.randint(1,min(5,n-a))
        if s==1:g.add_edge(root,a)
        else:
            vs=[root,*range(a,a+s)];g.add_edges_from(zip(vs,vs[1:]+vs[:1]))
    return g

if __name__=='__main__':
    count=0
    for g in nx.graph_atlas_g():
        if not all(len(S)==2 or g.subgraph(S).number_of_edges()==len(S) for S in nx.biconnected_components(g)):continue
        check(g,3);count+=1
    print('atlas cacti including disconnected:',count,flush=True)
    rng=random.Random(350640)
    for i in range(100):check(random_cactus(rng,rng.randint(3,10)),2)
    print('100 random cacti, exact deletion sets through size 2',flush=True)
    for k in range(1,8):
        for ls in itertools.combinations_with_replacement(range(3,9),k):
            p=deletion_profiles(bouquet(ls),2)
            m=next(iter(p[0]));es3=set(p[1])=={m} and set(p[2])=={m}
            assert es3==(all(l in (3,4) for l in ls) and (ls.count(3)==0 or ls.count(3)>=4 and ls.count(3)%2==0)),(ls,p)
    print('bouquet classification, lengths 3..8, up to 7 cycles: passed',flush=True)
