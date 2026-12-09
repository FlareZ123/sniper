from collections import defaultdict
from itertools import combinations, product
import random
import networkx as nx

def c4free(G):
    seen=set()
    for v in G:
        for p in combinations(sorted(G[v]),2):
            if p in seen: return False
            seen.add(p)
    return True

def yes(G,f,k):
    V=list(G); idx={v:i for i,v in enumerate(V)}
    m=[sum(1<<idx[w] for w in G[v]) for v in V]
    for size in range(k+1):
        for I in combinations(range(len(V)),size):
            S=sum(1<<i for i in I)
            if all((S&m[i]).bit_count()>=(len(G[v])-f[v]+1 if S>>i&1 else f[v]) for i,v in enumerate(V)): return True
    return False

def kernel(G,f,k):
    H={v for v in G if f[v]>k or sum(f[w]==1 for w in G[v])>=2 or any(f[w]==1 and len(G[w])==1 for w in G[v])}
    h=len(H)
    if h>k: return None
    W={v for v in G if v not in H and f[v]>len(H.intersection(G[v]))}
    if len(W)>(k-h)*(k+2): return None
    C=W|{v for v in G if v not in H and len(H.intersection(G[v]))>=2}
    F=set(G)-H-C; keep=H|C; clean=defaultdict(list); blockof={}
    for comp in nx.connected_components(G.subgraph(F)):
        assert 1<=len(comp)<=2
        for v in comp:
            assert f[v]==1 and len(H.intersection(G[v]))==1 and len(G[v])<=2
            blockof[v]=comp
        if any(set(G[v])&C for v in comp):
            assert len(comp)==1
            keep.update(comp)
        else:
            t=tuple(sorted(next(iter(H.intersection(G[v]))) for v in comp))
            clean[t].append(comp)
    for blocks in clean.values():
        for comp in blocks[:2]: keep.update(comp)
    for v in H:
        for w in sorted(G[v])[:k+2]:
            if w in F: keep.update(blockof[w])
    G2=G.subgraph(keep).copy(); f2={v:f[v]-len(G[v])+len(G2[v]) for v in G2}
    assert all(1<=f2[v]<=len(G2[v])+1 and f2[v]>=len(G2[v])-1 for v in G2)
    assert len(G2)<=5*k*k+8*k and c4free(G2)
    if len(G) and nx.is_connected(G): assert nx.is_connected(G2)
    return G2,f2

def check(G,f,k):
    orig=yes(G,f,k); out=kernel(G,f,k)
    if out is None:
        assert not orig
        return 1,0
    assert yes(*out,k)==orig
    return 0,len(out[0])<len(G)

def atlas():
    rng=random.Random(20261202); n=reduced=rejected=graphs=0
    for G in nx.graph_atlas_g():
        if not len(G) or not c4free(G): continue
        graphs+=1; V=list(G); opts=[list(range(max(1,len(G[v])-1),len(G[v])+2)) for v in V]
        vecs=product(*opts) if len(G)<=5 else [tuple(rng.choice(o) for o in opts) for _ in range(12)]
        for ff in vecs:
            f=dict(zip(V,ff))
            for k in range(1,len(G)):
                a,b=check(G,f,k); n+=1; rejected+=a; reduced+=b
    # Nontrivial repeated clean edge/leaf components; brute force up to budget 5.
    for a,b,c in product(range(1,5),range(1,4),range(0,4)):
        G=nx.Graph(); G.add_nodes_from([0,1]); f={}; j=2
        for _ in range(a): G.add_edges_from([(0,j),(j,j+1),(j+1,1)]); f[j]=f[j+1]=1; j+=2
        for h,z in [(0,b),(1,c)]:
            for _ in range(z): G.add_edge(h,j); f[j]=1; j+=1
        for x,y in product(range(3),repeat=2):
            f[0]=max(1,len(G[0])+1-x); f[1]=max(1,len(G[1])+1-y)
            for k in range(1,min(5,len(G)-1)+1):
                aa,bb=check(G,f,k); n+=1; rejected+=aa; reduced+=bb
    print('atlas graphs, instances, rejections, actual reductions:',graphs,n,rejected,reduced)

def blocks_for(F,u,ell):
    D=max(4,u+1); D+=D%2; Q=ell*(2*D-1); M=max(D-1,Q+2); M+=M%2
    U=list(range(u)); T=list(range(u,u+M)); J=list(range(u+M,u+M+4)); R=U+T+J
    blocks=[('real',tuple(A)+tuple(T[:D-len(A)])) for A in F]+[('special',tuple(T+J))]
    for a,b in combinations(R,2):
        pair=[v for v in (a,b) if v not in T]; pair += [v for v in U+J if v not in pair][:2-len(pair)]
        rest=sorted(set(T+pair)-{a,b}); blocks.append(('fake',(rest[0],a,b,*rest[1:])))
    return R,blocks,2*M+7+Q,D,M

def covercost(blocks, rows):
    idx={v:i for i,v in enumerate(rows)}; full=(1<<len(rows))-1
    masks=set((sum(1<<idx[v] for v in A if v in idx),2*len(A)-1) for _,A in blocks)
    dp=[10**9]*(full+1); dp[0]=0
    for s in range(full+1):
        if dp[s]==10**9: continue
        for m,c in masks: dp[s|m]=min(dp[s|m],dp[s]+c)
    return dp[-1]

def topology(R,blocks):
    p,q=len(R),len(R)+1; G=nx.Graph(); G.add_nodes_from(R+[p,q]);
    for kind,A in blocks:
        for _ in range(2):
            n=len(G); x=list(range(n,n+len(A))); y=list(range(n+len(A),n+2*len(A)-1))
            for i,r in enumerate(A): G.add_edge(x[i],r)
            for i,v in enumerate(y): G.add_edges_from([(v,x[i]),(v,x[i+1]),(v,p if i%2==0 else q)])
    assert nx.is_bipartite(G) and max(nx.core_number(G).values())<=2
    # Check common neighbors on A, avoiding quadratic pairs at the two hubs.
    B=nx.bipartite.sets(G)[0]
    if p not in B: B=set(G)-B
    assert p in B and q in B and not set(G[p])&set(G[q])
    seen=set()
    for x in B-{p,q}:
        for a,b in combinations(sorted(G[x]),2):
            assert (a,b) not in seen and not (a in G[p] and b in G[p]) and not (a in G[q] and b in G[q])
            seen.add((a,b))
    for h in (p,q):
        dist=nx.single_source_shortest_path_length(G,h); assert len(dist)==len(G) and max(dist.values())<=4 and max(dist[v] for v in R)<=3
    for a in R:
        dist=nx.single_source_shortest_path_length(G,a); assert max(dist[b] for b in R)<=4 and max(dist.values())<=5

def reduction():
    count=0
    for u in range(1,4):
        U=set(range(u)); allsets=[tuple(v for v in range(u) if m>>v&1) for m in range(1,1<<u)]
        for mask in range(1,1<<len(allsets)):
            F=[A for j,A in enumerate(allsets) if mask>>j&1]
            if set().union(*map(set,F))!=U: continue
            tau=next(t for t in range(1,u+1) if any(set().union(*map(set,s))==U for s in combinations(F,t)))
            for ell in range(1,u+1):
                R,blocks,budget,D,M=blocks_for(F,u,ell)
                # All dummy rows beyond the first D-1 are identical in the set family.
                rows=list(range(u+D-1))+[u+D-1]+list(range(u+M,u+M+4))
                assert (covercost(blocks,rows)<=budget)==(tau<=ell)
                if mask==(1<<len(allsets))-1: topology(R,blocks)
                count+=1
    print('weighted cover instances:',count)

if __name__=='__main__':
    atlas(); reduction()
