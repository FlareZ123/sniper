"""Generate every cyclically-4-edge-connected simple cubic atom through an even order.
Uses Wormald's edge-extension theorem (as quoted in Nedela et al., Thm 5.2).
Nonadjacent edge extensions preserve cyclic-4 connectivity; see proof manuscript.
Dedup uses exact networkx VF2 after an isomorphism-invariant bucket.
"""
import argparse
import itertools
import sys
from collections import defaultdict, Counter
import networkx as nx

def distances(g):
    ds=dict(nx.all_pairs_shortest_path_length(g))
    ans={}
    for u in g:
        d=ds[u]; layers=Counter(d.values()); intra=Counter(d[a] for a,b in g.edges if d[a]==d[b])
        ans[u]=tuple((layers[i],intra[i]) for i in range(max(d.values())+1))
    return ans

def insert(g,buckets):
    sig=distances(g); key=tuple(sorted(sig.values()))
    nx.set_node_attributes(g,sig,'inv')
    for h in buckets[key]:
        if nx.is_isomorphic(g,h,node_match=lambda a,b:a['inv']==b['inv']):return False
    buckets[key].append(g);return True

def generate(maxn):
    g=[nx.complete_graph(4)]
    yield 4,g
    for n in range(6,maxn+1,2):
        buckets=defaultdict(list)
        if n==8: insert(nx.cubical_graph(),buckets)
        for h in g:
            for (a,b),(c,d) in itertools.combinations(h.edges,2):
                if len({a,b,c,d})!=4:continue
                q=h.copy();q.remove_edges_from([(a,b),(c,d)]);q.add_edges_from([(a,n-2),(b,n-2),(c,n-1),(d,n-1),(n-2,n-1)])
                insert(q,buckets)
        g=[q for bucket in buckets.values() for q in bucket]
        yield n,g

def roots(g):
    sig=nx.get_node_attributes(g,'inv') or distances(g)
    groups=defaultdict(list); out=[]
    # Compare rooted isomorphism by coloring the selected vertex.
    for v in g:
        gv=g.copy();nx.set_node_attributes(gv,{u:(sig[u],u==v) for u in g},'rootinv')
        if any(nx.is_isomorphic(gv,h,node_match=lambda a,b:a['rootinv']==b['rootinv']) for h in groups[sig[v]]):continue
        groups[sig[v]].append(gv);out.append(v)
    return out

def main():
    p=argparse.ArgumentParser();p.add_argument('--maxn',type=int,default=12);p.add_argument('--minn',type=int,default=4);p.add_argument('--all-roots',action='store_true');p.add_argument('--out',default='-');a=p.parse_args()
    fp=sys.stdout if a.out=='-' else open(a.out,'w')
    for n,gs in generate(a.maxn):
        count=0
        for g in gs:
            if n<a.minn:continue
            for v in list(g) if a.all_roots else roots(g):
                print(n,v,file=fp);print(*['%d %d'%e for e in sorted(tuple(sorted(e)) for e in g.edges)],sep='\n',file=fp);count+=1
        print('order',n,'unrooted',len(gs),'rooted',count,file=sys.stderr,flush=True)
    if fp is not sys.stdout:fp.close()
if __name__=='__main__':main()
