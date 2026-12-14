#!/usr/bin/env python3
"""Odd unicyclic peripheral rank-one connector enumeration, f<=2.
The charge/assembly completeness lemma is documented in accompanying note.
"""
import itertools as it
from collections import Counter,defaultdict
from functools import lru_cache
from pathlib import Path
import argparse,time,sys,pickle
import networkx as nx
from peripheral_incidence74 import (role,color,leaf,marks,nfar,ncharge,rank,as_aug,bitgraph,reachable5,has6,port_valid,canon_insert,all_trees,specials,add_link,combined,final_cycles,final_check,emit_lean)

@lru_cache(maxsize=None)
def shapes(n,r):
    if n==1:return [nx.empty_graph(1)] if r==0 else []
    if r==0:return list(nx.nonisomorphic_trees(n))
    # Every connected unicyclic graph is a tree plus one missing edge.
    bins=defaultdict(list)
    for t in shapes(n,0):
        for a,b in nx.non_edges(t):
            g=t.copy();g.add_edge(a,b)
            if nx.is_bipartite(g):continue
            # Unique odd cycle; only role-free isomorphism used.
            nx.set_node_attributes(g,'v','kind')
            canon_insert(bins,g)
    return [g for vs in bins.values() for g in vs]

def charge_count(g):
    return tuple(sum(leaf(g,v) for v in marks(g) if color(g,v)==c) for c in (0,1))

def paths_ok(g):
    # Once the sole odd cycle exists, future gluing cannot create another
    # simple path between existing vertices. Use only internal P paths.
    if rank(g)==0:return True
    if rank(g)!=1 or nx.is_bipartite(g):return False
    charged=[[v for v in marks(g) if leaf(g,v) and color(g,v)==c] for c in (0,1)]
    for S in charged:
        for a,b in it.combinations(S,2):
            if not any(len(p)==4 for p in nx.all_simple_paths(g,a,b,cutoff=3)):return False
    # Add actual far leaf nodes, not hub or marked leaf nodes.
    h=g.copy();F=[v for v in g if role(g,v)=='C']
    for v in g:
        if role(g,v)=='B' and leaf(g,v):
            u=('far',v);h.add_edge(v,u);F.append(u)
    for a,b in it.combinations(F,2):
        if not h.has_edge(a,b) and not any(len(p)==6 for p in nx.all_simple_paths(h,a,b,cutoff=5)):return False
    return True

def admissible(g):
    return (rank(g)<=1 and nfar(g)<=2 and max(charge_count(g),default=0)<=3
        and nx.is_connected(g) and port_valid(g) and paths_ok(g) and not has6(as_aug(g)))

def library(q,r):
    # t+U=q+2-3r, global charged-mark bound 6; every B-component <=2
    # in an odd unicyclic P; each C has <=2 B neighbors.
    budget=q+2-3*r
    if budget<0:return []
    bins=defaultdict(list);counts=Counter();seen_shapes=defaultdict(list);t0=time.time()
    for b in range(1,7+budget):
      for c in range(3):
       if c==0 and b>2:continue
       if c>0 and b>4*c:continue
       for J0 in shapes(b+c,r):
        J=nx.convert_node_labels_to_integers(J0)
        for Cs in it.combinations(J,c):
          C=set(Cs); B=sorted(set(J)-C);bs=set(B)
          if any(J.degree(v)<2 or not (set(J[v])&bs) or len(set(J[v])&bs)>2 for v in C):continue
          if any(len(cc)>2 for cc in nx.connected_components(J.subgraph(B))):continue
          nx.set_node_attributes(J,{v:'C' if v in C else 'B0' for v in J},'kind')
          if not canon_insert(seen_shapes,J.copy()):continue
          for t in range(budget+1):
            U=budget-t;k=b+t;p=k-U
            if not (0<=p<=6):continue
            for extra in it.combinations_with_replacement(B,t):
              P=[v for v in B for _ in range(1+extra.count(v))]
              deg={v:J.degree(v)+P.count(v) for v in B}
              if min(deg.values())<2:continue
              ch_options=[i for i,v in enumerate(P) if deg[v]>=3]
              if len(ch_options)<p:continue
              groups=[]
              for cc in nx.connected_components(J.subgraph(B)):
                ps=[i for i,v in enumerate(P) if v in cc]
                groups.extend([ps] if len(cc)>1 else [[i] for i in ps])
              for gc in it.product((0,1),repeat=len(groups)):
                colors=[None]*k
                for ps,col in zip(groups,gc):
                  for i in ps:colors[i]=col
                # C-B-C and B-C-B color/port restrictions checked via C6 test.
                for charges in it.combinations(ch_options,p):
                  Ch=set(charges)
                  if max(sum(colors[i]==a for i in Ch) for a in (0,1))>3:continue
                  # r=1 leaves no incidence cycle; else at most one pair of repeated ports.
                  options=[None]
                  if r==0:
                    options += [(i,j) for i in range(k) for j in range(i+1,k)
                      if P[i]!=P[j] and colors[i]==colors[j] and not (i in Ch and j in Ch)
                      and (not (i in Ch or j in Ch) or (deg[P[i]]>=3 and deg[P[j]]>=3))]
                  for repeat in options:
                    g=J.copy();portids=list(range(b+c,b+c+k))
                    if repeat:
                      i,j=repeat;portids[j]=portids[i]
                    for i,v in enumerate(P):
                      m=portids[i];flag=(i in Ch) or (repeat is not None and i in repeat and any(z in Ch for z in repeat))
                      g.add_node(m,kind=f'M{colors[i]}{int(flag)}');g.add_edge(v,m)
                    if rank(g)==1 and nx.is_bipartite(g):continue
                    # Ordinary pure 3-links are handled in assembly, not here.
                    if q==0 and r==0 and c==0 and not repeat and b==2 and k==2:continue
                    if not port_valid(g) or not paths_ok(g) or has6(as_aug(g)):continue
                    for fextra in range(3-c):
                      for fs in it.combinations(B,fextra):
                        h=g.copy()
                        for v in fs:h.nodes[v]['kind']='B1'
                        if not port_valid(h) or not paths_ok(h):continue
                        # Zero-cost nonneutral pieces spend some far, leaf-charge or rank.
                        if q==0 and nfar(h)==0 and ncharge(h)==0 and rank(h)==0:continue
                        if canon_insert(bins,h):counts[(nfar(h),rank(h),ncharge(h))]+=1
    lib=[g for bucket in bins.values() for g in bucket]
    print('LIB',q,r,len(lib),'classes',sorted(counts.items()),'sec',round(time.time()-t0,2),flush=True)
    return lib

def join(g,p):
    r=rank(g)+rank(p)
    if nfar(g)+nfar(p)>2 or ncharge(g)+ncharge(p)>6 or r>1:return
    cg,cp=charge_count(g),charge_count(p)
    if any(a+b>3 for a,b in zip(cg,cp)):return
    aa=marks(g);bb=marks(p)
    for s in range(1,3-r):
      for new in it.combinations(bb,s):
       for old in it.permutations(aa,s):
        if any(color(p,x)!=color(g,y) or (leaf(p,x) and leaf(g,y)) for x,y in zip(new,old)):continue
        h,_=combined(g,p,dict(zip(new,old)))
        if h is not None:yield h
    sp=specials(g);sp2=specials(p)
    if sp or sp2:
      h,mp=combined(g,p,{})
      for a in aa:
        for b in bb:
          if (a in sp or b in sp2) and not leaf(g,a) and not leaf(p,b) and color(g,a)==color(p,b):yield add_link(h,a,mp[b])

def search(libs,branch):
    # R=1 case: r_internal=0, all J trees, Q<=1. Root at q=1 if it exists,
    # otherwise any far piece (the f=0 case is covered by A30).
    # R=0 case: r_internal=1, unique cyclic J, Q<=2. Root at cyclic piece;
    # may attach one positive tree. No repeats in any further piece.
    if branch=='incidence0': roots=[(g,0,0) for g in libs[0,0] if nfar(g)>0];options=[(0,0)]
    elif branch=='incidence1':roots=[(g,1,0) for g in libs[1,0]];options=[(0,0)]
    else:roots=[(g,q,1) for q in (1,2) for g in libs[q,1]];options=[(0,0),(1,0)]
    t0=time.time();counts=Counter();bins=defaultdict(lambda:defaultdict(list));queue=[];finals=defaultdict(list);out=[];records=[]
    def insert(g,q,r):
        if not admissible(g):return
        if canon_insert(bins[q,r],g):queue.append((g,q,r))
    for g,q,r in roots:insert(g,q,r)
    i=0
    while i<len(queue):
        g,q,r=queue[i];i+=1
        f=nfar(g)
        if i%1000==0:print('PROGRESS',branch,i,len(queue),dict(counts),'sec',round(time.time()-t0,1),flush=True)
        # For rank1 odd P, R=1-r and d<0 means R+Q<=f.
        if f>=1 and q+1-r<=f:
            for h in final_cycles(g):
                counts['cycle_attempt']+=1
                if rank(h)!=1 or not admissible(h):continue
                if not canon_insert(finals,h):continue
                reason,pair=final_check(h);counts[reason]+=1;records.append((h,reason,pair))
                if reason=='survivor':out.append(h)
        for q2,r2 in options:
            if q+q2+1-r>2:continue
            for p in libs[q2,r2]:
                if rank(g)+rank(p)>1:continue
                for h in join(g,p):
                    counts['join_attempt']+=1
                    insert(h,q+q2,r)
    print('DONE',branch,'states',len(queue),'counts',dict(counts),'survivors',len(out),'sec',round(time.time()-t0,2),flush=True)
    return records,out

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--cache',type=Path);parser.add_argument('--out',type=Path);parser.add_argument('--emit-lean');parser.add_argument('--branch',choices=['all','incidence0','incidence1','cyclic'],default='all');args=parser.parse_args()
    if args.cache and args.cache.exists():libs=pickle.loads(args.cache.read_bytes())
    else:
        libs={(q,r):library(q,r) for q,r in [(0,0),(1,0),(1,1),(2,1)]}
        if args.cache:args.cache.write_bytes(pickle.dumps(libs))
    rec=[];out=[]
    for branch in (['incidence0','incidence1','cyclic'] if args.branch=='all' else [args.branch]):
        a,b=search(libs,branch);rec+=a;out+=b
    if args.out:args.out.write_bytes(pickle.dumps((rec,out)))
    print('TOTAL',len(rec),'survivors',len(out),flush=True)
    if args.emit_lean:
        assert not out
        emit_lean(rec,args.emit_lean)
    for g in out[:3]:print('SURVIVOR',list(g.edges),list(g.nodes(data=True)),flush=True)
