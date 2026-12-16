#!/usr/bin/env python3
"""Independent exact ranks vs triangle-block symbolic-square defect formula.
Python 3 + NetworkX. All rank operations are over prime fields; theorem is
characteristic-free analytic, these tests are diagnostics only.
"""
import itertools as it
import random
from collections import defaultdict
import networkx as nx


def box(d,k):
    if k < 0 or k > sum(d): return
    if not d:
        if k == 0: yield ()
        return
    rest=sum(d[1:])
    for a in range(max(0,k-rest), min(d[0],k)+1):
        for b in box(d[1:],k-a): yield (a,)+b


def rank(rows,p):
    if p==2:
        piv={}
        for row in rows:
            r=0
            for i,v in row.items():
                if v%2: r ^= 1<<i
            while r:
                c=r.bit_length()-1
                if c in piv: r ^= piv[c]
                else:
                    piv[c]=r; break
        return len(piv)
    piv={}
    for row in rows:
        r={i:v%p for i,v in row.items() if v%p}
        while r:
            c=max(r)
            if c not in piv:
                scale=pow(r[c],-1,p)
                piv[c]={i:(v*scale)%p for i,v in r.items()}
                break
            scale=r[c]
            for i,v in piv[c].items():
                w=(r.get(i,0)-scale*v)%p
                if w: r[i]=w
                else: r.pop(i,None)
    return len(piv)


def actual(g,d,k,p):
    n=len(d); A=list(box(d,k)); ix={a:i for i,a in enumerate(A)}
    def ordinary():
        for (u,v),(s,t) in it.combinations_with_replacement(g.edges,2):
            c=list(d)
            for j in (u,v,s,t): c[j]-=1
            if min(c)<0: continue
            for b in box(tuple(c),k-2):
                r=defaultdict(int)
                for h,l,w in ((v,t,1),(u,t,-1),(v,s,-1),(u,s,1)):
                    a=list(b); a[h]+=1; a[l]+=1
                    r[ix[tuple(a)]]+=w
                yield r
    def symbolic_dual():
        yield {j:1 for j in range(len(A))}
        for v in range(n):
            if d[v]>=2:
                yield {j:a[v] for j,a in enumerate(A)}
                continue
            comps=[tuple(c) for c in nx.connected_components(g.subgraph(set(g)-{v}))]
            groups=defaultdict(dict)
            for j,a in enumerate(A):
                groups[(a[v],)+tuple(sum(a[i] for i in c) for c in comps)][j]=1
            yield from groups.values()
    return len(A)-rank(ordinary(),p)-rank(symbolic_dual(),p)


def predicted(g,d,k):
    cuts=set(nx.articulation_points(g)); ans=0
    for B in nx.biconnected_components(g):
        if len(B)!=3 or not B<=cuts or any(d[v]!=1 for v in B): continue
        # All three-vertex biconnected blocks are triangles in simple graphs.
        C=[]
        for v in sorted(B):
            keep=set(g)- (B-{v})
            R=nx.node_connected_component(g.subgraph(keep),v)
            C.append(sum(d[u] for u in R)-2)
        ans+=sum(1 for _ in box(tuple(C),k-3))
    return ans


def run():
    rng=random.Random(23051205)
    sectors=checks=defects=0
    maxdim=0
    def test(g,d,k,ps=(2,3,5)):
        nonlocal sectors,checks,defects,maxdim
        g=nx.convert_node_labels_to_integers(g)
        want=predicted(g,d,k)
        for p in ps:
            got=actual(g,d,k,p)
            assert got==want,(list(g.edges),d,k,p,got,want)
            checks+=1
        sectors+=1; defects+=want>0; maxdim=max(maxdim,want)
    atlas=[g for g in nx.graph_atlas_g() if len(g)>0 and nx.is_connected(g)]
    for g in atlas:
        d=(1,)*len(g)
        for k in range(len(g)//2+1): test(g,d,k)
    print('atlas',len(atlas),'sectors',sectors,'rank_checks',checks,'positive_sectors',defects,flush=True)
    # Deliberately enrich multiple bad triangle blocks, different block types,
    # arbitrary capacities, and repeated generator factors. Attach cliques/cycles
    # at a single existing vertex to preserve the constructed block tree.
    for rep in range(160):
        n=6+rng.randrange(5)
        g=nx.Graph(); g.add_edges_from([(0,1),(1,2),(2,0),(0,3),(1,4),(2,5)])
        while len(g)<n:
            a=rng.randrange(len(g)); b=min(n-len(g),rng.choice([1,1,2,2,3]))
            new=list(range(len(g),len(g)+b)); vs=[a]+new
            if b==1:g.add_edge(a,new[0])
            elif rng.randrange(2):g.add_edges_from(it.combinations(vs,2))
            else:g.add_edges_from(zip(vs,vs[1:]+vs[:1]))
        d=[1]*n
        for _ in range(rng.randrange(4)):
            d[rng.randrange(n)]+=1
        d=tuple(d)
        for k in {0,1,2,3,sum(d)//2,sum(d)//2+1}:
            test(g,d,k,(2,3,5,7))
    # Two bad triangles sharing a cut vertex, with private leaves on all
    # remaining vertices. This has independently detectable contributions.
    g=nx.Graph([(0,1),(1,2),(2,0),(0,3),(3,4),(4,0),(1,5),(2,6),(3,7),(4,8)])
    for d in [(1,)*9,(1,1,1,1,1,2,1,2,1),(2,1,1,1,1,1,1,1,1)]:
        for k in range(sum(d)+1):test(g,d,k,(2,3,5,7))
    print('PASS',sectors,'sectors',checks,'rank_checks',defects,'positive_sectors','maxdim',maxdim,flush=True)

if __name__=='__main__': run()
