#!/usr/bin/env python3
"""Exhaustive isomorphism-class representatives of eight-vertex graphs.

Requires NetworkX (replayed with version 3.6.1 and Python 3.13.5).
Every graph on 8 vertices can delete vertex 7 to one of the 1,044
seven-vertex unlabeled graph-atlas representatives; add all 128
neighborhoods of a new vertex. The invariant is an isomorphism-safe
prefilter only; exact VF2 checks determine duplicates.
Expected exact graph-class total: 12,346.
"""
import collections, time
import networkx as nx

def edges(n):
    return [(i,j) for i in range(n) for j in range(i+1,n)]

E8=edges(8)
I8={e:i for i,e in enumerate(E8)}
NEW=[1<<I8[(i,7)] for i in range(7)]

def graph_from_mask(mask):
    G=nx.Graph()
    G.add_nodes_from(range(8))
    G.add_edges_from(e for p,e in enumerate(E8) if mask>>p&1)
    return G

def invariant(mask):
    neighbors=[0]*8
    for p,(u,v) in enumerate(E8):
        if mask>>p&1:
            neighbors[u]|=1<<v
            neighbors[v]|=1<<u
    colors=[x.bit_count() for x in neighbors]
    key=(sum(colors)//2,tuple(sorted(colors)))
    for _ in range(3):
        kinds=[(colors[i],tuple(sorted(colors[j] for j in range(8)
                if neighbors[i]>>j&1))) for i in range(8)]
        labels={v:i for i,v in enumerate(sorted(set(kinds)))}
        colors=[labels[v] for v in kinds]
    return key+(tuple(sorted(colors)),)

def main():
    start=time.time()
    atlas=[G for G in nx.graph_atlas_g() if G.number_of_nodes()==7]
    assert len(atlas)==1044, len(atlas)
    buckets=collections.defaultdict(list)
    reps=[]
    checks=0
    for j,H in enumerate(atlas):
        base=0
        for u,v in H.edges():
            base |= 1<<I8[min(u,v),max(u,v)]
        for neighborhood in range(128):
            mask=base
            for i in range(7):
                if neighborhood>>i&1:
                    mask|=NEW[i]
            key=invariant(mask)
            options=buckets[key]
            if not options:
                options.append(mask)
                reps.append(mask)
                continue
            G=graph_from_mask(mask)
            found=False
            for r in options:
                checks+=1
                if nx.is_isomorphic(G,graph_from_mask(r)):
                    found=True
                    break
            if not found:
                options.append(mask)
                reps.append(mask)
    assert len(reps)==12346, len(reps)
    with open("n8_unlabelled_masks.txt","w",encoding="ascii") as f:
        for r in reps:
            f.write(str(r)+"\n")
    print("COMPLETE n8 classes",len(reps),
          "generated",len(atlas)*128,"VF2 checks",checks,
          "seconds",round(time.time()-start,3))

if __name__=="__main__":
    main()
