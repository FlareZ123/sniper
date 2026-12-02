import sys,collections,random,itertools,networkx as nx
from cubic_cographic_recognition_agent34 import recognize,decompose,path_dp,cyclic_triad
from cubic_ham_census import matchings,canonical,bond_shores
from cubic_planar_saturation_agent34 import edge,realizes,iso_insert,hamilton_cycles

def oracle(g):
    n=len(g); es=list(g.edges());bs=[]
    for mask in bond_shores(g):
        bs.append(frozenset(edge(u,v) for u,v in es if ((mask>>u)^(mask>>v))&1))
    # stars always covered by every candidate
    return realizes(g,bs)

def census(hi=12):
    for n in range(4,hi+1,2):
        buckets=collections.defaultdict(list)
        for p in matchings(n):
            if not canonical(n,p):continue
            g=nx.cycle_graph(n);g.add_edges_from(p)
            if nx.node_connectivity(g)>=3:iso_insert(buckets,g)
        count=pos=0
        for gs in buckets.values():
            for g in gs:
                x=recognize(g);y=oracle(g)
                assert x==y,(n,sorted(g.edges()),x,y)
                count+=1;pos+=x
        print('all Hamiltonian 3conn types n=',n,'total',count,'yes',pos,flush=True)

def chain(types,perms):
    """K4 leaf then K3,3 factors; type 1 adjacent ports, 0 same-side."""
    k=len(types)+1
    blocks=[nx.complete_graph(4)]+[nx.complete_bipartite_graph(3,3) for _ in range(k)]
    # K4 outgoing port0; each other incoming port0, outgoing port1 (same) or3 (adjacent).
    offset=0; fs=[]; left=[None];right=[]
    for i,g in enumerate(blocks):
        if i>0:left.append(offset)
        if i<k:right.append(offset+(0 if i==0 else 3 if types[i-1] else 1))
        else:right.append(None)
        fs.append(nx.relabel_nodes(g,{v:offset+v for v in g}));offset+=len(g)
    t=nx.Graph();t.add_nodes_from(range(k+1));g=nx.compose_all(fs)
    # For each cut identify local halfedges. Glue sequentially, recording graph edges only.
    for i,perm in enumerate(perms):
        p,q=right[i],left[i+1];a=sorted(g[p]);b=sorted(g[q]);g.remove_nodes_from([p,q]);g.add_edges_from((a[j],b[perm[j]]) for j in range(3))
    return nx.convert_node_labels_to_integers(g)

def random_tests(seed=34002):
    rng=random.Random(seed);total=pos=0
    for k in range(1,9):
        cnt=collections.Counter();buckets=collections.defaultdict(list)
        for _ in range(30 if k<=3 else 40):
            types=[rng.randrange(2) for _ in range(k-1)];perms=[rng.sample(range(3),3) for _ in range(k)]
            g=chain(types,perms);ans=recognize(g,True);x=bool(ans)
            if k<=3:
                y=oracle(g);assert x==y,(types,perms,x,y)
            if x and isinstance(ans,tuple) and ans[1]:
                p,fs=ans[1];s=g.copy();s.remove_edges_from(p)
                assert nx.is_connected(s) and set(dict(s.degree()).values())=={2}
                cyc=next(hamilton_cycles(s));n=len(g);ss=[edge(cyc[i],cyc[(i+1)%n]) for i in range(n)]
                # Extract all original cyclic triads independently from decomposition tree edge ids.
                parts,t,orig=decompose(g);bonds=[]
                for i,j,z in t.edges(data=True):
                    port=z['ports'][i];bonds.append(frozenset(orig[parts[i][port][v]['eid']] for v in parts[i][port]))
                cuts=[[i for i,e in enumerate(ss) if e in b] for b in bonds]
                assert all(len(z)==2 for z in cuts)
                assert len(set(i for z in cuts for i in z))==2*len(cuts)
                assert any({edge(cyc[(a-i)%n],cyc[(a-j)%n]) for i,j in cuts}==fs for a in range(n))
            cnt[x]+=1;total+=1;pos+=x
        print('random chains k=',k,dict(cnt),flush=True)
    print('random total',total,'positive',pos)

if __name__=='__main__':
    census(int(sys.argv[1]) if len(sys.argv)>1 else 12)
    random_tests()
