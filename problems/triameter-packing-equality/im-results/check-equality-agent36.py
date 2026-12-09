from itertools import combinations
import networkx as nx

def pack_num(D,V,k):
    for t in range(len(V),0,-1):
        if any(all(D[a][b]>k for a,b in combinations(P,2)) for P in combinations(V,t)):
            return t

def canonical_blocks(D,V,T,k):
    p=sum(D[a][b] for a,b in combinations(T,2)); e=p%2
    ell=[(D[T[i]][T[(i+1)%3]]+D[T[i]][T[(i+2)%3]]-D[T[(i+1)%3]][T[(i+2)%3]]-e)//2 for i in range(3)]
    h=k//2; L=k+1
    assert e==k%2 and all(m%L==h for m in ell)
    blocks={}
    for v in V:
        depths=[ell[i]-D[a][v] for i,a in enumerate(T)]
        pos=[i for i,z in enumerate(depths) if z>0]
        assert len(pos)<=1
        if not pos or depths[pos[0]]<=h: key=(-1,0)
        else:
            i=pos[0];key=(i,(depths[i]-h-1)//L)
        blocks.setdefault(key,[]).append(v)
    assert len(blocks)==1+sum(m//L for m in ell)
    assert all(D[a][b]<=k for B in blocks.values() for a,b in combinations(B,2))

if __name__=='__main__':
    count=0; equal=0; triples=0
    for g in nx.graph_atlas_g():
        V=list(g)
        if len(V)<3 or not nx.is_connected(g):continue
        D=dict(nx.all_pairs_shortest_path_length(g))
        val={T:sum(D[a][b] for a,b in combinations(T,2)) for T in combinations(V,3)}
        p=max(val.values())
        for k in range(1,7):
            rho=pack_num(D,V,k)
            assert p<=2*(k+1)*rho+k-2
            count+=1
            if p!=2*(k+1)*rho+k-2:continue
            equal+=1
            for T,pp in val.items():
                if pp==p:
                    canonical_blocks(D,V,T,k);triples+=1
    print(count,'graph/radius pairs;',equal,'equality pairs;',triples,'maximal triples checked')
