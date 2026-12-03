"""Independent literal PSD closure checks for simultaneous subdivision criterion."""
from collections import Counter
from itertools import combinations
import random
import networkx as nx
from psd_clique_cover_agent3 import fort_masks,matroid
from psd_subdivision_agent3 import subdiv


def rank_increment(F,A,X):
    """Rank of X in contraction by old flat V-A, using literal closure."""
    r=0;W=A
    for v in range(A.bit_length()):
        if (X&W)>>v&1:
            W=F[W^(1<<v)];r+=1
    return r


def forbidden(G,fort,F):
    """Bad supports from cographic-vs-endpoint-rank independence comparison."""
    E=list(G.edges());bad=set();checks=0
    for A in range(1,len(fort)):
        if not fort[A]:continue
        idx=[i for i,(u,v) in enumerate(E) if A>>u&1 and A>>v&1]
        if not idx:continue
        H=G.subgraph([v for v in G if A>>v&1]).copy()
        nc=nx.number_connected_components(H)
        sparse={0:True}
        for k in range(1,len(idx)+1):
            for I in combinations(idx,k):
                j=sum(1<<i for i in I)
                endpoints=0
                for i in I:
                    u,v=E[i];endpoints|=(1<<u)|(1<<v)
                # all nonempty subsets must pass; use recurrence over immediate subsets.
                sparse[j]=rank_increment(F,A,endpoints)>k and all(sparse[j^(1<<i)] for i in I)
                H.remove_edges_from(E[i] for i in I)
                coind=nx.number_connected_components(H)==nc
                H.add_edges_from(E[i] for i in I)
                if coind!=sparse[j]:bad.add(j)
                checks+=1
    minimal=[]
    for j in sorted(bad,key=int.bit_count):
        if not any(j&i==i for i in minimal):minimal.append(j)
    return minimal,checks


def is_cactus(G):
    return all(len(B)==2 or all(d==2 for v,d in G.subgraph(B).degree()) for B in nx.biconnected_components(G))


def main():
    stats=Counter();full=Counter();gaps=Counter();checks=0;rng=random.Random(30144)
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or not nx.is_connected(G):continue
        m=G.number_of_edges();E=list(G.edges());f,F=fort_masks(G);base=matroid(f,F)[0]
        z=min(n-W.bit_count() for W in range(1<<n) if F[W]==0)
        beta=m-n+1;cactus=is_cactus(G)
        assert z<=beta+1 and (z==beta+1)==cactus,(G.edges(),z,beta,cactus)
        gaps[cactus,z==beta+1]+=1
        if n+m<=15:
            H,_=subdiv(G,dict.fromkeys(E,1));hf,hF=fort_masks(H);got=matroid(hf,hF)[0]
            assert got==cactus,(G.edges(),got,cactus)
            full[cactus,got]+=1
        if n<=5:
            pats=[j for j in range(1<<m) if n+j.bit_count()<=13]
        elif n<=7 and base:
            pats=[0]
            for _ in range(4):
                pats.append(sum(1<<i for i in rng.sample(range(m),rng.randint(1,min(4,m)))))
            pats=sorted(set(pats))
        else:continue
        if base:
            # Dense n>=6 need only witnesses on supports actually being tested.
            if n<=5: bad,q=forbidden(G,f,F);checks+=q
            else:
                union=set(i for j in pats for i in range(m) if j>>i&1)
                # Enumerate tested subsets directly, to avoid the full edge cube.
                bad=set()
                for A in range(1,len(f)):
                    if not f[A]:continue
                    H=G.subgraph([v for v in G if A>>v&1]).copy();nc=nx.number_connected_components(H)
                    valid=sum(1<<i for i,(u,v) in enumerate(E) if i in union and A>>u&1 and A>>v&1)
                    tested={0}
                    for j in pats:
                        j&=valid;s=j
                        while s:
                            tested.add(s);s=(s-1)&j
                    sparse={0:True}
                    for j in sorted(tested-{0},key=int.bit_count):
                        I=[i for i in range(m) if j>>i&1];endpoints=0
                        for i in I:
                            u,v=E[i];endpoints|=(1<<u)|(1<<v)
                        sparse[j]=rank_increment(F,A,endpoints)>len(I) and all(sparse[j^(1<<i)] for i in I)
                        H.remove_edges_from(E[i] for i in I);coind=nx.number_connected_components(H)==nc;H.add_edges_from(E[i] for i in I)
                        if coind!=sparse[j]:bad.add(j)
                        checks+=1
        else:bad=[]
        for j in pats:
            pred=base and not any(j&i==i for i in bad)
            H,_=subdiv(G,{e:1 for i,e in enumerate(E) if j>>i&1});hf,hF=fort_masks(H);got=matroid(hf,hF)[0]
            assert pred==got,(G.edges(),j,pred,got)
            stats[base,got]+=1
    print('cyclomatic equality atlas',dict(gaps))
    print('full subdivisions',dict(full))
    print('simultaneous support classification',dict(stats),'flat/edge subset tests',checks)
    print('PASS: all literal tests')

if __name__=='__main__':main()
