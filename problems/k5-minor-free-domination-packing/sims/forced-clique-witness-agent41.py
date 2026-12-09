"""Exact small-instance diagnostics for additive clique cover and witness gaps.
Python 3 + NetworkX; seed 413070. The theorems are analytic, not empirical.
"""
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx

def bits(s):
    while s:
        b=s&-s; yield b.bit_length()-1; s^=b

def recurrences(n, masks):
    full=(1<<n)-1
    nb=[0]*n
    for e in masks:
        for v in bits(e):nb[v]|=e^(1<<v)
    opts=[tuple(set([1<<v]+[e for e in masks if e>>v&1])) for v in range(n)]
    @lru_cache(None)
    def alpha(s):
        if not s:return 0
        v=max(bits(s),key=lambda v:(nb[v]&s).bit_count())
        return max(alpha(s^(1<<v)),1+alpha(s&~((1<<v)|nb[v])))
    @lru_cache(None)
    def cover(s):
        if not s:return 0
        v=min(bits(s),key=lambda v:len(opts[v]))
        return 1+min(cover(s&~e) for e in opts[v])
    return full, alpha, cover

def has_k5_minor(G):
    if len(G)<5 or G.number_of_edges()<10:return False
    if not nx.is_connected(G):return any(has_k5_minor(G.subgraph(c)) for c in nx.connected_components(G))
    if len(G)==5:return G.number_of_edges()==10
    # In a connected graph a K5 branch-set model can be enlarged to
    # partition all vertices, so successive contractions suffice.
    for u,v in G.edges():
        H=nx.contracted_nodes(G,u,v,self_loops=False)
        if has_k5_minor(H):return True
    return False

def atlas_test():
    graphs=nonplanar=cases=0; best=(0,None)
    for G in nx.graph_atlas_g():
        n=len(G)
        if not n or any(len(set(G[u])&set(G[v]))>1 for u,v in G.edges()):continue
        if has_k5_minor(G):continue
        graphs+=1; nonplanar+=not nx.check_planarity(G)[0]
        maximal=[sum(1<<v for v in c) for c in nx.find_cliques(G)]
        full,alpha,cover=recurrences(n,maximal)
        a=alpha(full)
        assert 4*a>=n+1
        assert cover(full)<=2*a-1
        if cover(full)/a>best[0]:best=(cover(full)/a,nx.to_graph6_bytes(G,header=False).decode().strip())
        allcliques=[sum(1<<v for v in c) for c in nx.enumerate_all_cliques(G)]
        byv=[[e for e in allcliques if e>>v&1] for v in range(n)]
        def visit(undecided,remaining,h,deficit):
            nonlocal cases
            if not undecided:
                assert h+cover(remaining)<=2*a+(deficit-1)//3
                cases+=1;return
            v=next(bits(undecided))
            visit(undecided^(1<<v),remaining|(1<<v),h,deficit)
            for e in byv[v]:
                if e&undecided==e:
                    visit(undecided^e,remaining,h+1,deficit+3-e.bit_count())
        visit(full,0,0,0)
    print('atlas',graphs,'nonplanar',nonplanar,'forced partitions',cases,'max ratio',best)

def sample(n,rng):
    edges=[];nb=[set() for _ in range(n)]
    for _ in range(5*n):
        k=rng.choices([2,3,4,5,6],[5,4,3,2,1])[0]
        if k>n:continue
        A=tuple(sorted(rng.sample(range(n),k)))
        if any(v in nb[u] or nb[u]&nb[v] for u,v in combinations(A,2)):continue
        edges.append(A)
        for u,v in combinations(A,2):nb[u].add(v);nb[v].add(u)
    return edges

def girth(G):
    ans=10**9
    for s in G:
        d={s:0};p={s:None};q=[s]
        for v in q:
            for w in G[v]:
                if w not in d:d[w]=d[v]+1;p[w]=v;q.append(w)
                elif p[v]!=w and p[w]!=v:ans=min(ans,d[v]+d[w]+1)
    return ans

def best_weighted_cover(full,big,r):
    best=(full.bit_count(),0,full)
    def visit(i,h,union):
        nonlocal best
        if i==len(big):
            u=full^union
            best=min(best,(r*h+u.bit_count(),h,u));return
        visit(i+1,h,union)
        visit(i+1,h+1,union|big[i])
    visit(0,0,0)
    return best

def incidence_test():
    rng=random.Random(413070); seen=mixed=0; maxgap=[0,0]; maxconditional=0
    nonzero=[0,0]; rank3=0; best=(0,None); gap_example=None
    for _ in range(2600):
        n=rng.randrange(6,15);edges=sample(n,rng)
        # Some size-two rows become actual target edges, forming a matching.
        used=set();direct=set()
        for i,e in enumerate(edges):
            if len(e)==2 and not used.intersection(e) and rng.random()<0.3:
                direct.add(i);used.update(e)
        G=nx.Graph();G.add_nodes_from(range(n))
        for i,e in enumerate(edges):
            if i in direct:G.add_edge(*e)
            else:G.add_edges_from((v,n+i) for v in e)
        if not nx.check_planarity(G)[0] or girth(G)<7:continue
        seen+=1;mixed+=bool(direct)
        masks=[sum(1<<v for v in e) for e in edges]
        full,alpha,cover=recurrences(n,masks)
        a,g=alpha(full),cover(full)
        if g/a>best[0]:best=(g/a,(n,edges,sorted(direct),g,a))
        if all(e.bit_count()<=3 for e in masks):
            assert g<=2*a-1;rank3+=1
        for r in (2,3):
            big=[e for e in masks if e.bit_count()>r]
            W,h,U=best_weighted_cover(full,big,r)
            limited=[t for t in range(full+1) if all((e&t).bit_count()<=r for e in big)]
            T=max(limited,key=lambda t:(t.bit_count(),(t&U).bit_count()))
            L=T.bit_count(); d=W-L;assert d>=0
            nonzero[r-2]+=bool(d);maxgap[r-2]=max(maxgap[r-2],d)
            if r==2:assert g<=2*a+(d-1)//2
            else:
                missing=(U&~T).bit_count()
                assert g<=2*a+(d+2*missing-1)//3
                T=max((t for t in limited if t&U==U),key=int.bit_count)
                D=W-T.bit_count();assert D>=0
                assert g<=2*a+(D-1)//3
                if D>maxconditional: maxconditional=D;gap_example=(n,edges,sorted(direct),W,T.bit_count(),a,g)
    print('incidence',seen,'mixed',mixed,'rank<=3',rank3,'nonzero gaps',nonzero,'max gaps',maxgap,'max conditional',maxconditional,'example',gap_example,'max ratio',best)

def loose_cycle_test():
    for r in (2,3):
        n=5*r
        edges=[(i,(i+1)%5)+tuple(range(5+(r-1)*i,5+(r-1)*(i+1))) for i in range(5)]
        G=nx.Graph();G.add_edges_from((v,n+i) for i,e in enumerate(edges) for v in e)
        assert nx.check_planarity(G)[0] and girth(G)==10
        masks=[sum(1<<v for v in e) for e in edges]
        full,alpha,cover=recurrences(n,masks)
        W,h,U=best_weighted_cover(full,masks,r)
        limited=[t for t in range(full+1) if all((e&t).bit_count()<=r for e in masks)]
        T=max(limited,key=lambda t:(t.bit_count(),(t&U).bit_count()))
        L=T.bit_count();a,g=alpha(full),cover(full)
        assert (W,L,W-L)==(n-2,n-3,1)
        if r==2:assert g<=2*a+(W-L-1)//2
        else:
            missing=(U&~T).bit_count()
            assert g<=2*a+(W-L+2*missing-1)//3
            T=max((t for t in limited if t&U==U),key=int.bit_count)
            assert g<=2*a+(W-T.bit_count()-1)//3
        print('loose odd cycle',r,'n',n,'W',W,'L',L,'gamma',g,'rho',a)

if __name__=='__main__':
    atlas_test();incidence_test();loose_cycle_test()
