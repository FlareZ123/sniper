#!/usr/bin/env python3
"""Literal edge-distance checker for the simultaneous bipartite reduction.
Imports the frozen subcubic vertex graph builder. Extra witness hairs preserve
bipartiteness and turn an integer core-shadow collision into an edge collision.
Finite diagnostics, not a proof.
"""
from itertools import product, combinations
import argparse
from subcubic_metric27 import make, prodcodes


def make_edge(codes, edges, pattern=None):
    inst=make(codes,edges,pattern);G=inst['G'];W=inst['W'];before=len(G.adj)
    def add_hair(root):
        assert root not in inst['hair_roots'] and len(G.adj[root])==2
        leaf=G.node(G.h[root]+1,('edge-witness',root));G.edge(root,leaf)
        inst['hair_roots'][root]=1;inst['hairverts'][root]=[root,leaf]
    for g,(typ,i,j,bad) in enumerate(inst['specs']):
        if typ=='sign':
            p,q=inst['g_arcs'][g]
            for u in range(1,W):add_hair(p[inst['Hs']+u])
        else:
            P,Q,pa,pb,qa,qb=inst['g_arcs'][g]
            for w in ([W] if j==0 else codes[j-1]):add_hair(Q[inst['T']+w])
    assert max(map(len,G.adj))<=3
    assert sum(map(len,G.adj))//2-len(G.adj)+1==inst['c']
    assert list(G.bfs(0))==G.h
    inst['edges_list']=[(u,v) for u,adj in enumerate(G.adj) for v in adj if u<v]
    inst['added']=len(G.adj)-before
    return inst


def fixed_groups(inst,pre):
    # Partition by the complete fixed-mark codes, then refine only nonsingletons.
    # This is exactly full distance-vector injectivity, without rescanning singleton classes.
    groups={}
    for u,v in inst['edges_list']:
        key=tuple(min(d[u],d[v]) for d in pre);groups.setdefault(key,[]).append((u,v))
    eg=[g for g in groups.values() if len(g)>1];groups={}
    for v in range(len(inst['G'].adj)):
        key=tuple(d[v] for d in pre);groups.setdefault(key,[]).append(v)
    vg=[g for g in groups.values() if len(g)>1]
    return eg,vg


def check_edge(inst,zs,copies,pre=None,also_vertex=True,groups=None,cache=None):
    G=inst['G'];k=inst['k'];W=inst['W'];codes=inst['codes'];edges=inst['edges']
    if pre is None:pre=[G.bfs(v) for v in inst['forced']]
    if groups is None:groups=fixed_groups(inst,pre)
    extra=[]
    for i in range(1,k+1):
        mark=inst['selectors'][i][copies[i-1]][zs[i-1]]
        if cache is not None:
            if mark not in cache:cache[mark]=G.bfs(mark)
            extra.append(cache[mark])
        else:extra.append(G.bfs(mark))
    ds=pre+extra
    ws=[W-z for z in zs];w=[W]+ws
    expected=all(x in codes[i] for i,x in enumerate(ws)) and all((ws[i-1],ws[j-1]) in edges for i,j in inst['pattern'])
    def tie(e,f):
        assert e!=f and all(min(d[e[0]],d[e[1]])==min(d[f[0]],d[f[1]]) for d in ds),('bad witness',ws,e,f,tuple(G.names[x] for x in e+f))
        assert not expected
    def he(root,depth):
        p=inst['hairverts'][root];return p[depth],p[depth+1]
    for g,(typ,i,j,bad) in enumerate(inst['specs']):
        if typ=='sign' and w[i]<=0:
            p,q=inst['g_arcs'][g];a=inst['a'];Hs=inst['Hs']
            if w[i]==0:tie((p[a],p[a+1]),(q[a],q[a+1]))
            else:tie(he(q[Hs],-w[i]),he(p[Hs-w[i]],0))
        if typ=='pair' and w[i]>0 and w[j]>0 and w[j]-w[i] in bad and (j==0 or w[j] in codes[j-1]):
            P,Q,pa,pb,qa,qb=inst['g_arcs'][g];T=inst['T']
            tie(he(pa[T+w[j]-w[i]],w[i]),he(Q[T+w[j]],0))
    resolved=True;pair=None
    for group in groups[0]:
        seen={}
        for u,v in group:
            key=tuple(min(d[u],d[v]) for d in extra)
            if key in seen:resolved=False;pair=(seen[key],(u,v));break
            seen[key]=(u,v)
        if not resolved:break
    assert resolved==expected,('literal edge failure',ws,copies,resolved,expected,tuple(tuple(G.names[x] for x in e) for e in pair) if not resolved else '')
    if also_vertex:
        assert min(sum(codes,()))>=2
        vresolved=True
        for group in groups[1]:
            keys={tuple(d[v] for d in extra) for v in group}
            if len(keys)<len(group):vresolved=False;break
        assert vresolved==expected,('literal vertex failure',ws,copies,vresolved,expected)
    return expected


def cases(full=False):
    checks=yes=vertices=edges_count=both=0
    def run(codes,edges,choices=None,pattern=None):
        nonlocal checks,yes,vertices,edges_count,both
        inst=make_edge(codes,edges,pattern);G=inst['G'];W=inst['W'];k=inst['k'];pre=[G.bfs(v) for v in inst['forced']]
        if choices is None:choices=product(product(range(1,2*W),repeat=k),product(range(2),repeat=k))
        simultaneous=min(sum(codes,()))>=2;local=0;groups=fixed_groups(inst,pre);cache={} if len(G.adj)<5000 else None
        for zs,cs in choices:
            yes+=check_edge(inst,zs,cs,pre,simultaneous,groups,cache);checks+=1;local+=1;vertices+=len(G.adj);edges_count+=len(inst['edges_list']);both+=simultaneous
        print('instance',codes,'allowed',len(edges),'pattern',inst['pattern'],'n',len(G.adj),'c',inst['c'],'extra hairs',inst['added'],'choices',local,'both',simultaneous,flush=True)
    # Tiny codes exercise boundary w=1 for edge-only and w>=2 for simultaneous.
    for c in (((1,),(2,)),((2,),(3,))):
        for edges in (set(),{(c[0][0],c[1][0])}):run(c,edges)
    for c in (((1,2),(4,)),((2,3),(5,))):
        es=[(u,v) for u in c[0] for v in c[1]]
        for mask in range(4):run(c,{p for i,p in enumerate(es) if mask>>i&1})
    c=((2,),(3,),(5,));es=list(combinations((2,3,5),2));W=6
    for mask in range(8):
        edges={p for i,p in enumerate(es) if mask>>i&1};valid=tuple(W-x[0] for x in c);bad=(W,valid[1],valid[2]);neg=(W+1,valid[1],valid[2]);wrong=(1,valid[1],valid[2])
        run(c,edges,[(zs,cs) for zs in (valid,bad,neg,wrong) for cs in ((0,0,0),(1,0,1))])
    run(c,{(2,3),(3,5)},[(tuple(W-x[0] for x in c),(0,1,0))],[(1,2),(2,3)])
    for sizes in ((1,1),(2,1)) + (((1,1,1),(2,2)) if full else ()):
        c=prodcodes(sizes);k=len(c);W=max(sum(c,()))+1;allpairs={(u,v) for i,j in combinations(range(k),2) for u in c[i] for v in c[j]}
        valid=tuple(W-x[0] for x in c);other=tuple(W-x[-1] for x in c);bad=(W,)+valid[1:];neg=(W+1,)+valid[1:];wrong=(1,)+valid[1:]
        choices=[(z,tuple(i%2 for i in range(k))) for z in (valid,other,bad,neg,wrong)]
        run(c,allpairs,choices);run(c,allpairs-{(c[0][0],c[1][0])},choices)
    print('PASS literal edge choices',checks,'yes',yes,'simultaneous vertex checks',both,'aggregate vertices',vertices,'aggregate edges',edges_count,flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--full',action='store_true');args=ap.parse_args();cases(args.full)
