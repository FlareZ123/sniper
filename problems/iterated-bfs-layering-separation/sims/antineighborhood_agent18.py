"""Finite diagnostics for the antineighborhood lemma and generalized live-block
charges. All graph sampling is diagnostic; no sampled graph is assumed to
have exact extremal BFS rank. NetworkX 3, seed 2026120720.
"""
from collections import Counter, defaultdict
from itertools import combinations
from fractions import Fraction
from math import comb, factorial, prod
import networkx as nx
import random

rng = random.Random(2026120720)
checks = Counter()


def maxdeg(H):
    return max(dict(H.degree()).values(), default=0)


def antideg(H):
    return max((maxdeg(H.subgraph(set(H)-{x}-set(H[x]))) for x in H), default=0)


def structural(H, d):
    assert antideg(H) <= d
    F = nx.complement(H)
    N = {x:set(F[x])|{x} for x in F}
    for x,y in F.edges():
        assert len(N[x]-N[y]) <= d and len(N[y]-N[x]) <= d
        checks['closed_neighborhood_differences'] += 2
    for V in nx.connected_components(F):
        C=F.subgraph(V)
        if maxdeg(C)>6*d:
            assert all(len(V-N[x])<=2*d for x in V)
            checks['dense_complement_components']+=1
        else:
            checks['small_complement_degree_components']+=1
    checks['structural_graphs']+=1


def blocks(H,owner):
    D=defaultdict(set)
    for x in H:D[owner[x]].add(x)
    return D


def live(H,owner,part,d,bip):
    return {T for T,V in blocks(H,owner).items()
            if (len({part[x] for x in V})>1 if bip else maxdeg(H.subgraph(V))>2*d)}


def count_cliques(H,k):
    if k==0:return 1
    if k==1:return len(H)
    if k==2:return H.number_of_edges()
    return sum(len(C)==k for C in nx.enumerate_all_cliques(H) if len(C)<=k)


def choose(n,k):return comb(n,k) if 0<=k<=n else 0


def run_chain(H0,owner,part,c,d,bip):
    graphs=[H0]; roots=[]; distances=[]; ls=[live(H0,owner,part,d,bip)]
    for i in range(5):
        H=graphs[-1]
        if not ls[-1]:break
        opts=[]
        pairs=[(x,) for x in H]+list(H.edges())
        for root in rng.sample(pairs,min(10,len(pairs))):
            dis=nx.multi_source_dijkstra_path_length(H,root,weight=None)
            for h in range(3,max(dis.values(),default=0)+1):
                for V in nx.connected_components(H.subgraph([x for x in H if dis[x]==h])):
                    H1=H.subgraph(V)
                    L=live(H1,owner,part,d,bip)
                    if L:opts.append((root,dis,h,H1.copy(),L))
        if not opts:break
        root,dis,h,H1,L=rng.choice(opts)
        roots.append(root);distances.append((dis,h));graphs.append(H1);ls.append(L)
    q=[len(L) for L in ls]
    assert all(B<=A for A,B in zip(ls,ls[1:]))
    orig=blocks(H0,owner)
    lifetimes={T:max(t for t,L in enumerate(ls) if T in L) for T in ls[0]}
    reps={}
    for T,L in lifetimes.items():
        V=blocks(graphs[L],owner)[T];x=min(V)
        reps[T]=(x,min(y for y in V if part[y]!=part[x])) if bip else (x,)
    Dstar=max([0]+[len(orig[T]-{x}-set(H0[x])) for T in ls[0] for x in orig[T]])
    C=c+2*d+2;b=c+d;B=c+d if bip else c
    p_when={};w_when={};p_side=Counter();w_side=Counter();events=[];quota=Counter()
    for t,(H,H1,(dis,h)) in enumerate(zip(graphs,graphs[1:],distances),1):
        large=blocks(H,owner);small=blocks(H1,owner)
        for T in ls[t]:
            mn=min(dis[x] for x in large[T]);assert mn in (h-1,h)
            if bip:
                pp=[]
                for i,x in enumerate(reps[T]):
                    P=[y for y in H[x] if owner[y]==T and part[y]!=part[x] and dis[y]==h-1]
                    if P:pp.append((min(P),i))
                    else:
                        quota[T,i]+=1
                        assert any(dis[y]==h-1 and (owner[y]!=T or part[y]==part[x]) for y in H[x])
            elif mn==h:
                quota[T,0]+=1
                assert any(owner[y]!=T and dis[y]==h-1 for y in H[reps[T][0]])
                pp=[]
            else:pp=[(min(x for x in large[T] if dis[x]==h-1),0)]
            assert len({p for p,i in pp})==len(pp)
            for p,i in pp:
                assert mn==h-1
                w=min(x for x in H[p] if dis[x]==h-2);W=owner[w]
                assert T!=W and p not in H1 and w not in H1 and W not in ls[t]
                assert maxdeg(H1.subgraph(small.get(W,set())))<=d
                if bip:assert all(part[y]==part[w] for y in small.get(W,set()))
                assert p not in p_when and p not in w_when
                assert w not in p_when and (w not in w_when or w_when[w]==t)
                p_when[p]=t;p_side[T,part[p]]+=1
                if w not in w_when:w_side[W,part[w]]+=1
                w_when[w]=t;events.append((t,T,W,p,w))
        checks['descents']+=1
    assert all(n<=B for n in quota.values())
    fan=Counter(w for t,T,W,p,w in events)
    assert max(fan.values(),default=0)<=c
    assert len({(min(p,w),max(p,w)) for t,T,W,p,w in events})==len(events)
    pair_times=defaultdict(set)
    for t,T,W,p,w in events:
        pair_times[tuple(sorted((T,W)))].add(t)
        assert t<=lifetimes.get(W,0)+C
    assert max(map(len,pair_times.values()),default=0)<=b
    late=[(t,T,W,p,w) for t,T,W,p,w in events if t>C]
    assert all(W in ls[0] for t,T,W,p,w in late)
    if not bip:
        assert len(late)-len({tuple(sorted((T,W))) for t,T,W,p,w in late})<=c*Dstar*q[0]
    for k in (1,2,3):
        # For k>=3 use a strictly increasing deletion-time assignment. Greedy
        # bound is zero on initially dead blocks, which cannot survive long.
        def g(t):
            if k==1:return Fraction(1)
            a=max(0,t-1-c) if k==2 else max(0,t-C-1)
            return Fraction(prod(max(0,a-i*(Dstar+1)) for i in range(k-1)),factorial(k-1))
        charged=0
        for x,t in (p_when|w_when).items():
            old={y for y in H0[x] if owner[y]==owner[x] and y not in graphs[t-1]}
            assert len(old)>=max(0,t-1-c)
            cnt=count_cliques(H0.subgraph(old),k-1)
            assert cnt>=g(t)
            charged+=cnt
        exact=sum(count_cliques(H0.subgraph(V),k) for V in orig.values())
        assert exact>=charged
        reward=sum(g(t) for t,T,W,p,w in events)
        assert c*charged>=(c+1)*reward
        assert reward>=sum((2 if bip else 1)*g(u)*q[u+B] for u in range(1,len(q)-B))
        checks['clique_charges']+=1
    if bip:
        for T,L in lifetimes.items():
            bT=max(0,L-B)
            assert all(p_side[T,A]>=bT for A in (0,1))
            assert all(sum(part[x]==A for x in orig[T])>=bT+w_side[T,A] for A in (0,1))
        for s,t in ((1,1),(1,3),(2,2),(2,3)):
            def F(z):return choose(z,s)*choose(z,t)
            def mu(z):return min(choose(z,s-1)*choose(z,t),choose(z,s)*choose(z,t-1))
            exact=sum(choose(sum(part[x]==0 for x in V),s)*choose(sum(part[x]==1 for x in V),t) for V in orig.values())
            base=sum(F(max(0,L-B)) for L in lifetimes.values())
            bonus=sum(mu(max(0,u-C-B)) for u,T,W,p,w in events)
            assert c*exact>=c*base+bonus
            assert c*base+bonus>=sum((c*(F(u)-F(u-1))+2*mu(max(0,u-C-B)))*q[u+B] for u in range(1,len(q)-B))
            checks['biclique_charges']+=1
    checks['chains']+=1;checks['events']+=len(events)


def bounded_graph(n,d):
    H=nx.empty_graph(n)
    E=list(combinations(range(n),2));rng.shuffle(E)
    for u,v in E:
        if H.degree(u)<d and H.degree(v)<d and rng.random()<0.5:H.add_edge(u,v)
    return H


def random_blocks(c,d,bip):
    H=nx.Graph();owner={};part={};B=[]
    for T in range(rng.randrange(5,11)):
        A=[]
        if not bip and rng.randrange(3)==0:
            F=bounded_graph(rng.randrange(3,10),d)
            G=nx.complement(F);offset=len(owner)
            V=list(range(offset,offset+len(G)));H.add_nodes_from(V)
            H.add_edges_from((u+offset,v+offset) for u,v in G.edges())
            owner.update({v:T for v in V});part.update({v:0 for v in V});A=V
        else:
            for i in range(rng.randrange(1,3 if bip else 5)):
                G=bounded_graph(rng.randrange(3,9),d);offset=len(owner)
                V=list(range(offset,offset+len(G)));H.add_nodes_from(V)
                H.add_edges_from((u+offset,v+offset) for u,v in G.edges())
                H.add_edges_from((u,v) for u in A for v in V)
                owner.update({v:T for v in V});part.update({v:i for v in V});A+=V
        B.append(A);assert antideg(H.subgraph(A))<=d
    out=Counter()
    def join(T,W):
        P=[(x,y) for x in B[T] for y in B[W] if out[x]<c and out[y]<c and not H.has_edge(x,y)]
        if P:
            x,y=rng.choice(P);H.add_edge(x,y);out[x]+=1;out[y]+=1
    for T in range(1,len(B)):join(T,rng.randrange(T))
    for i in range(2*len(B)):join(*rng.sample(range(len(B)),2))
    return H.subgraph(max(nx.connected_components(H),key=len)).copy(),owner,part


if __name__=='__main__':
    for H in nx.graph_atlas_g():structural(H,antideg(H))
    for d in range(1,5):
        for i in range(50):
            structural(bounded_graph(rng.randrange(6*d+4,10*d+12),d),d)
            structural(nx.complement(bounded_graph(rng.randrange(6*d+4,10*d+12),d)),d)
    for c in range(1,5):
        for d in range(0,4):
            for bip in (False,True):
                for i in range(10):
                    H,owner,part=random_blocks(c,d,bip)
                    run_chain(H,owner,part,c,d,bip)
    print('PASS',dict(sorted(checks.items())))
