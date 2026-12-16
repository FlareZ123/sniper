#!/usr/bin/env python3
"""Finite connector library for f=2,R=1,Q=1, no marked edges.
Proof of exhaustiveness is in accompanying mathematical note. No graph-order heuristic.
"""
import itertools as it
from functools import lru_cache
from pathlib import Path
import argparse
from collections import Counter,defaultdict
import networkx as nx

# Vertex labels B0/B1 (no/one far leaf), C, M00/M01/M10/M11 (color,charged leaf).
def role(g,v): return g.nodes[v]['kind'][0]
def color(g,v): return int(g.nodes[v]['kind'][1])
def leaf(g,v): return int(g.nodes[v]['kind'][-1])
def marks(g): return [v for v in g if role(g,v)=='M']
def nfar(g): return sum(role(g,v)=='C' or (role(g,v)=='B' and leaf(g,v)==1) for v in g)
def ncharge(g): return sum(leaf(g,v) for v in marks(g))
def rank(g): return g.number_of_edges()-g.number_of_nodes()+nx.number_connected_components(g)
def as_aug(g,full=False):
    H=nx.Graph(g)
    H.add_edge(-1,-2)
    for v in g:
        if role(g,v)=='M': H.add_edge(v,-1-color(g,v))
        if role(g,v)!='C' and leaf(g,v): H.add_edge(v,('leaf',v))
    if full:
        H.add_edges_from([(-1,-3),(-3,-4),(-4,-5),(-5,-2),(-1,-6),(-6,-7),(-7,-8),(-8,-2),(-1,-9),(-9,-10),(-10,-2)])
    return H

def bitgraph(g):
    vs=list(g); ids={u:i for i,u in enumerate(vs)}
    return vs,ids,[sum(1<<ids[w] for w in g[v]) for v in vs]

def reachable5(adj, u, target_mask=None):
    ans=0
    def dfs(v,d,seen):
        nonlocal ans
        if d==0: ans|=1<<v;return
        cand=adj[v]&~seen
        if d==1:
            ans |= cand
            return
        while cand:
            a=cand&-cand; cand-=a; dfs(a.bit_length()-1,d-1,seen|a)
    dfs(u,5,1<<u)
    return ans

def has6(g):
    # test whether there is a path of length 5 between adjacent vertices
    vs,ids,adj=bitgraph(g)
    return any(reachable5(adj,i)&adj[i] for i in range(len(vs)))

def same_charge_parity(g):
    # For same-hub leaf supports, a three-path cannot leave P when no marked edges.
    # Bipartite parity therefore forbids two in the same class and color.
    p=nx.bipartite.color(g)
    ls=[(color(g,v),p[v]) for v in marks(g) if leaf(g,v)]
    return len(ls)==len(set(ls))

def port_valid(g):
    # Check every mark leaf's core B neighbors. A mark's own core degree is variable
    # until gluing, so do not yet test B leaves against mark degrees.
    for v in marks(g):
        if leaf(g,v) and any(g.degree(w)==2 for w in g[v]):return False
    for v in g:
        if role(g,v)=='B' and leaf(g,v):
            if any(role(g,w)!='M' and g.degree(w)==2 for w in g[v]):return False
    return True

def canon_insert(buckets,g):
    h=nx.weisfeiler_lehman_graph_hash(g,node_attr='kind',iterations=4)
    bucket=buckets[h]
    if any(nx.is_isomorphic(g,hg,node_match=lambda a,b:a['kind']==b['kind']) for hg in bucket):return False
    bucket.append(g);return True

@lru_cache(maxsize=None)
def all_trees(n):
    # Complete induction: deleting a leaf of any n-vertex tree gives a
    # tree on n-1 vertices, and we attach a new leaf at every vertex.
    if n==1:
        g=nx.Graph();g.add_node(0);return [g]
    out=[]
    for t in all_trees(n-1):
        for v in t:
            h=t.copy();h.add_edge(v,n-1)
            if not any(nx.is_isomorphic(h,g) for g in out):out.append(h)
    return out

def tree_shapes(n):
    for t in all_trees(n):yield t.copy()

def library(q):
    bins=defaultdict(list);counts=Counter();seen_shapes=defaultdict(list)
    for b in range(1,8):
      for c in range(3):
       for J in tree_shapes(b+c):
        J=nx.convert_node_labels_to_integers(J)
        for Cs in it.combinations(J,c):
          C=set(Cs); B=sorted(set(J)-C)
          if any(J.degree(v)<2 or not (set(J[v])&set(B)) for v in C):continue
          # B/C-colored tree isomorphism dedup only.
          nx.set_node_attributes(J,{v:'C' if v in C else 'B0' for v in J},'kind')
          if not canon_insert(seen_shapes,J.copy()):continue
          for t in range(q+3):
            U=q+2-t;k=b+t;p=k-U
            if not (0<=p<=4):continue
            for extra in it.combinations_with_replacement(B,t):
              P=[v for v in B for _ in range(1+extra.count(v))]
              deg={v:J.degree(v)+P.count(v) for v in B}
              if min(deg.values())<2:continue
              ch_options=[i for i,v in enumerate(P) if deg[v]>=3]
              if len(ch_options)<p:continue
              # Same-color constraints along B-B edges, independent colors elsewhere.
              bb=J.subgraph(B)
              groups=[]
              for cc in nx.connected_components(bb):
                ps=[i for i,v in enumerate(P) if v in cc]
                groups.extend([ps] if len(cc)>1 else [[i] for i in ps])
              for gc in it.product((0,1),repeat=len(groups)):
                colors=[None]*k
                for ps,col in zip(groups,gc):
                  for i in ps:colors[i]=col
                for charges in it.combinations(ch_options,p):
                  Ch=set(charges)
                  if len({(P[i],colors[i]) for i in Ch})<p:continue
                  # R=1 allows at most one repeated pair of ports in any piece.
                  options=[None]+[(i,j) for i in range(k) for j in range(i+1,k)
                    if P[i]!=P[j] and colors[i]==colors[j] and not (i in Ch and j in Ch)
                    and (not (i in Ch or j in Ch) or (deg[P[i]]>=3 and deg[P[j]]>=3))]
                  for repeat in options:
                    g=J.copy(); portids=list(range(b+c,b+c+k))
                    if repeat:
                      i,j=repeat; portids[j]=portids[i]
                    for i,v in enumerate(P):
                      m=portids[i];flag=(i in Ch) or (repeat is not None and i in repeat and any(z in Ch for z in repeat))
                      g.add_node(m,kind=f'M{colors[i]}{int(flag)}');g.add_edge(v,m)
                    # No pure ordinary links in this nonneutral library. They are added later.
                    if q==0 and c==0 and not repeat and b==2 and k==2:continue
                    if not nx.is_bipartite(g) or not same_charge_parity(g) or not port_valid(g):continue
                    if has6(as_aug(g)):continue
                    for fextra in range(3-c):
                      for fs in it.combinations(B,fextra):
                        h=g.copy()
                        for v in fs:h.nodes[v]['kind']='B1'
                        if not port_valid(h):continue
                        # Zero-cost nonneutral piece must contain far vertex or repeat.
                        if q==0 and nfar(h)==0 and rank(h)==0:continue
                        if canon_insert(bins,h):counts[(nfar(h),rank(h),ncharge(h))]+=1
    lib=[g for bucket in bins.values() for g in bucket]
    print('LIB',q,len(lib),'classes',sorted(counts.items()),flush=True)
    return lib


def specials(g):
    out=set()
    for v in g:
        if role(g,v)!='B':continue
        mm=[m for m in g[v] if role(g,m)=='M']
        for m in mm:
            if not leaf(g,m) and sum(color(g,n)==color(g,m) for n in mm)>=2:out.add(m)
    return out

def far_parity(g):
    p=nx.bipartite.color(g)
    pp=[p[v] for v in g if role(g,v)=='C']+[1-p[v] for v in g if role(g,v)=='B' and leaf(g,v)]
    return len(pp)==len(set(pp))

def admissible(g):
    return (rank(g)<=1 and nfar(g)<=2 and ncharge(g)<=4 and nx.is_connected(g)
            and nx.is_bipartite(g) and same_charge_parity(g) and far_parity(g)
            and port_valid(g) and not has6(as_aug(g)))

def add_link(g,a,b):
    assert a!=b and role(g,a)==role(g,b)=='M' and color(g,a)==color(g,b) and not leaf(g,a) and not leaf(g,b)
    h=g.copy();i=max(h)+1
    h.add_nodes_from([(i,{'kind':'B0'}),(i+1,{'kind':'B0'})]);h.add_edges_from([(a,i),(i,i+1),(i+1,b)])
    return h

def combined(g,p,match):
    # match maps distinct new mark vertices to distinct old marks.
    start=max(g)+1;mp={v:match.get(v,start+i) for i,v in enumerate(p)}
    h=g.copy()
    for v in p:
        u=mp[v];kind=p.nodes[v]['kind']
        if u in h:
            if leaf(p,v) and leaf(h,u):return None,None
            if leaf(p,v):h.nodes[u]['kind']=kind
        else:h.add_node(u,kind=kind)
    h.add_edges_from((mp[u],mp[v]) for u,v in p.edges())
    return h,mp

def join(g,p):
    r=rank(g)+rank(p)
    if nfar(g)+nfar(p)>2 or ncharge(g)+ncharge(p)>4 or r>1:return
    aa=marks(g);bb=marks(p)
    # Connected direct gluing. A second identified port spends one cycle unit.
    for s in range(1,3-r):
      for new in it.combinations(bb,s):
       for old in it.permutations(aa,s):
        if any(color(p,x)!=color(g,y) or (leaf(p,x) and leaf(g,y)) for x,y in zip(new,old)):continue
        h,_=combined(g,p,dict(zip(new,old)))
        if h is not None:yield h
    # No identified ports: attach by a neutral length-three link to a special
    # mark already in the assembly (every such link has a positive-piece end).
    sp=specials(g)
    if sp:
      h,mp=combined(g,p,{})
      for a in sp:
        for b in bb:
          if not leaf(p,b) and color(g,a)==color(p,b):yield add_link(h,a,mp[b])

def final_cycles(g):
    if rank(g)==1:
        yield g;return
    sp=specials(g);mm=marks(g)
    # A deferred neutral link between existing marks creates the sole cycle.
    for a,b in it.combinations(mm,2):
        if (a in sp or b in sp) and not leaf(g,a) and not leaf(g,b) and color(g,a)==color(g,b):
            yield add_link(g,a,b)
    # An inactive mark can only be joined to two distinct special marks.
    for a,b in it.combinations(sp,2):
        if color(g,a)!=color(g,b):continue
        h=g.copy();v=max(h)+1;h.add_node(v,kind=f'M{color(g,a)}0');h=add_link(h,a,v);h=add_link(h,b,v);yield h

def final_check(g):
    # Test even the candidates with far-leaf support at a degree-two mark;
    # this intentionally retains a few impossible graphs in the final library.
    H=as_aug(g,True);vs,ids,adj=bitgraph(H)
    target=sum(1<<i for i,v in enumerate(vs) if v not in (-9,-10))
    for i,v in enumerate(vs):
        if v in (-9,-10):continue
        r=reachable5(adj,i)
        if r&adj[i]:
            w=(r&adj[i]&-(r&adj[i])).bit_length()-1
            return 'C6',(v,vs[w])
        missing=target&~((1<<i)|adj[i]|r)
        if missing:return 'missing5',(v,vs[(missing&-missing).bit_length()-1])
    return 'survivor',None

def assemble(zero,positive):
    bins=defaultdict(list);queue=[];counters=Counter();finals=defaultdict(list);reasons=Counter();out=[];records=[]
    for g in positive:
        if admissible(g) and canon_insert(bins,g):queue.append(g)
    print('initial',len(queue),flush=True)
    i=0
    while i<len(queue):
        g=queue[i];i+=1
        if nfar(g)==2:
          for h in final_cycles(g):
            counters['cycle_attempt']+=1
            if not admissible(h):continue
            if not canon_insert(finals,h):continue
            reason,pair=final_check(h);reasons[reason]+=1
            records.append((h,reason,pair))
            if reason=='survivor':out.append(h)
        # Every zero library piece consumes a positive f or a cycle, so no infinite branch.
        for p in zero:
          for h in join(g,p):
            counters['join_attempt']+=1
            if not admissible(h):continue
            if canon_insert(bins,h):queue.append(h)
        if i%1000==0:print('assembly',i,len(queue),dict(counters),dict(reasons),flush=True)
    print('COMPLETE',len(queue),dict(counters),dict(reasons),'survivors',len(out),flush=True)
    return out,records


def emit_lean(records,path):
    lines=['import C6IncidenceCertificate74','open C6IncidenceCertificate74',
           'set_option maxRecDepth 100000','set_option maxHeartbeats 0','']
    data=[]
    for g,why,pair in records:
        assert why=='missing5' and pair is not None, (why,pair)
        H=as_aug(g,True);vs,ids,adj=bitgraph(H)
        assert all(v in ids and v not in (-9,-10) for v in pair)
        a,b=map(ids.__getitem__,pair)
        ls=[sorted(ids[w] for w in H[v]) for v in vs]
        # List of Nat lists; no external solver result is trusted by Lean.
        data.append('  ⟨'+str(ls).replace(' ','')+','+str(a)+','+str(b)+'⟩')
    batchsize=48
    for i in range(0,len(data),batchsize):
        j=i//batchsize
        lines+=['def batch'+str(j)+' : List Case := [',',\n'.join(data[i:i+batchsize]),']',
                'theorem batch'+str(j)+'_checked : batch'+str(j)+'.all check = true := by decide',
                '#print axioms batch'+str(j)+'_checked','']
    Path(path).write_text('\n'.join(lines)+'\n',encoding='utf-8')
    print('Lean cases',len(data),'batches',(len(data)+batchsize-1)//batchsize,flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--emit-lean',metavar='FILE')
    args=parser.parse_args()
    print('unlabelled tree counts 1..9',[len(all_trees(n)) for n in range(1,10)],flush=True)
    zero=library(0);positive=library(1)
    survivors,records=assemble(zero,positive)
    if survivors:raise SystemExit('SURVIVOR: no exclusion claim')
    if args.emit_lean:emit_lean(records,args.emit_lean)
