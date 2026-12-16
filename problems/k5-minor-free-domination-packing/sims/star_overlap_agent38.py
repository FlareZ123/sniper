"""Finite diagnostics for the star-source overlap theorem (Agent 38)."""
from functools import lru_cache
from itertools import combinations
import random
import networkx as nx


def sources(G, blocks, X):
    """blocks is list of (hub, original target set); external centers not block hubs."""
    X=set(X)
    out=[]
    occupied={v for h,B in blocks for v in set(B)|{h}}
    for i,(h,B) in enumerate(blocks):
        A=set(B)&X
        if len(A)>=2:
            out.append((('block',i),A,h in X, h))
    for c in G:
        if c in occupied: continue
        A=set(G[c])&X
        if len(A)>=2:
            out.append((('ext',c),A,False,c))
    return out


def overlap(S):
    K=nx.Graph();K.add_nodes_from(s[0] for s in S if len(s[1])>=3)
    D={s[0]:s for s in S}
    for a,b in combinations(K.nodes,2):
        A=D[a][1]&D[b][1]
        assert len(A)<=1
        if A:K.add_edge(a,b,mark=next(iter(A)))
    P=K.copy()
    P.remove_nodes_from(s[0] for s in S if s[0] in P and s[2] and len(s[1])==3)
    P.remove_edges_from((a,b) for a,b,data in list(P.edges(data=True)) if any(D[k][2] and data['mark']==D[k][3] for k in (a,b)))
    return K,P


def pseudo(K):return all(K.subgraph(c).number_of_edges()<=len(c) for c in nx.connected_components(K))


def valid(G,blocks,X):
    S=sources(G,blocks,X);K,P=overlap(S)
    high={a for a,A,_,_ in S if len(A)>=4}
    return nx.is_bipartite(K.subgraph(high)) and pseudo(P)


def girth8(G):
    for a,b in list(G.edges):
        G.remove_edge(a,b)
        try:d=nx.shortest_path_length(G,a,b)
        except nx.NetworkXNoPath:d=999999
        G.add_edge(a,b)
        if d<7:return False
    return True


def conflict(G,X):
    J=nx.Graph();J.add_nodes_from(X)
    for v in X:
        for w in nx.single_source_shortest_path_length(G,v,cutoff=2):
            if w in X and w!=v:J.add_edge(v,w)
    return J


def exact(J,S):
    V=list(J);idx={v:i for i,v in enumerate(V)};n=len(V)
    masks=[sum(1<<idx[w] for w in A) for _,A,_,_ in S]
    cl=[[] for _ in V];closed=[]
    for i,v in enumerate(V):
        cl[i]=[1<<i]+[M for M in masks if M>>i&1]
        closed.append((1<<i)|sum(1<<idx[w] for w in J[v]))
    @lru_cache(None)
    def alpha(T):
        if not T:return 0
        i=max((i for i in range(n) if T>>i&1),key=lambda j:(T&closed[j]).bit_count())
        return max(alpha(T&~(1<<i)),1+alpha(T&~closed[i]))
    @lru_cache(None)
    def cover(T):
        if not T:return 0
        i=min((i for i in range(n) if T>>i&1),key=lambda j:len(cl[j]))
        return 1+min(cover(T&~M) for M in cl[i])
    return alpha((1<<n)-1),cover((1<<n)-1)


def rank_delete(S):
    D={s[0]:s[1] for s in S if len(s[1])>=4};K,_=overlap(S);K=K.subgraph(D).copy()
    if not D:return set(),0
    b={i:len(A)-3 for i,A in D.items()};R=sum(b.values());color=nx.bipartite.color(K)
    H=nx.DiGraph();s=('source',);t=('sink',);H.add_nodes_from([s,t])
    for i in D:
        H.add_edge(s,i,capacity=b[i]) if color[i]==0 else H.add_edge(i,t,capacity=b[i])
    for i,j in K.edges:
        if color[i]==1:i,j=j,i
        H.add_edge(i,j,capacity=1)
    val,fl=nx.maximum_flow(H,s,t)
    Z={K[i][j]['mark'] for i,j in K.edges if fl[i].get(j,0) or fl[j].get(i,0)}
    assert len(Z)==val
    for i,A in D.items():
        while len(A-Z)>3:Z.add(next(iter(A-Z)))
    B=R-val
    assert len(Z)<=B and all(len(A-Z)<=3 for A in D.values())
    if len(D)<=12:
        DD=list(D)
        brute=max((len(set().union(*(D[DD[i]] for i in range(len(DD)) if mask>>i&1)))-3*mask.bit_count() for mask in range(1<<len(DD))),default=0)
        assert B==brute
    return Z,B


def four_color(J):
    colors={}
    def rec():
        if len(colors)==len(J):return True
        v=max((v for v in J if v not in colors),key=lambda v:(len({colors[w] for w in J[v] if w in colors}),J.degree(v)))
        used={colors[w] for w in J[v] if w in colors}
        for c in range(4):
            if c in used:continue
            colors[v]=c
            if rec():return True
            del colors[v]
        return False
    return rec()


def density_checks(G,blocks,X,rng,all_subsets=False):
    X=set(X);S=sources(G,blocks,X);Z,B=rank_delete(S);X-=Z
    J=conflict(G,X);assert all(len(A)<=3 for _,A,_,_ in sources(G,blocks,X))
    Ylist=[X]
    if all_subsets:
        V=list(X);Ylist=[{v for i,v in enumerate(V) if mask>>i&1} for mask in range(1,1<<len(V))]
    else:
        Ylist.extend({v for v in X if rng.random()<p} for p in (0.25,0.5,0.75) for _ in range(15))
    count=0
    for Y in Ylist:
        if not Y:continue
        SS=sources(G,blocks,Y);K,P=overlap(SS)
        assert valid(G,blocks,Y)
        T=sum(len(A)==3 and not marked for _,A,marked,_ in SS)
        assert 2*T<=len(Y)
        JJ=J.subgraph(Y)
        assert sum(len(A)*(len(A)-1)//2 for _,A,_,_ in SS)==JJ.number_of_edges()
        assert not any(len(C)>=4 for C in nx.find_cliques(JJ))
        if len(Y)>=5:assert 4*JJ.number_of_edges()<=9*len(Y)-16
        count+=1
    if X:
        v=min(J,key=J.degree);Q=J.copy();twin=('twin',);Q.add_edges_from((twin,w) for w in set(J[v])|{v})
        assert four_color(Q)
        a,g=exact(J,sources(G,blocks,X));assert 4*a>=len(X)+1
    return count,len(Z),B


def make_blocks(spec):
    G=nx.Graph();blocks=[];X=set();v=0
    for size,marked in spec:
        B=set(range(v,v+size));v+=size;X|=B
        h=min(B) if marked or size==1 else ('hub',len(blocks))
        G.add_nodes_from(B|{h});G.add_edges_from((h,w) for w in B if w!=h);blocks.append((h,B))
    return G,blocks,X


def random_model(rng):
    spec=[];n=0
    while n<12:
        s=rng.randint(1,min(5,14-n));spec.append((s,rng.random()<0.7));n+=s
    G,blocks,X=make_blocks(spec)
    for i in range(70):
        r=rng.choices([2,3,4,5],[5,4,2,1])[0]
        A=rng.sample(list(X),r)
        if any(nx.has_path(G,a,b) and nx.shortest_path_length(G,a,b)<6 for a,b in combinations(A,2)):continue
        c=('ext',i);G.add_edges_from((c,a) for a in A)
        if not nx.check_planarity(G)[0] or not valid(G,blocks,X):G.remove_node(c)
    assert girth8(G)
    return G,blocks,X


def nonplanar_example():
    H=nx.octahedral_graph();h=0;rim=list(H[h]);x,y=next((a,b) for a,b in combinations(rim,2) if not H.has_edge(a,b))
    G=nx.Graph();G.add_nodes_from(H);X=set(H);i=6;z=0
    for a,b in H.edges:
        if h in (a,b) and ({a,b}-{h}).pop() in (x,y):G.add_edge(a,b);continue
        path=[a,b] if h in (a,b) else [a,i,i+1,b]
        if h not in (a,b):X|={i,i+1};i+=2
        for u,v in zip(path,path[1:]):G.add_edge(u,('ext',z));G.add_edge(('ext',z),v);z+=1
    blocks=[(h,{h,x,y})]+[(v,{v}) for v in X-{h,x,y}]
    assert nx.check_planarity(G)[0] and girth8(G)
    assert not nx.check_planarity(conflict(G,X))[0]
    return G,blocks,X


def even_cycle_model():
    G=nx.Graph();X=set();blocks=[]
    for i in range(6):
        c=('ext',i)
        for v in (i,(i+1)%6,6+2*i,7+2*i):G.add_edge(c,v);X.add(v)
    blocks=[(v,{v}) for v in X]
    assert nx.check_planarity(G)[0] and girth8(G) and valid(G,blocks,X)
    return G,blocks,X


def odd_rank3_model(common=False):
    G=nx.Graph();X=set();blocks=[]
    if common:
        for i in range(3):
            for v in (0,1+2*i,2+2*i):G.add_edge(("ext",i),v);X.add(v)
    else:
        for i in range(5):
            for v in (i,(i+1)%5,5+i):G.add_edge(("ext",i),v);X.add(v)
    blocks=[(v,{v}) for v in X]
    assert nx.check_planarity(G)[0] and girth8(G) and valid(G,blocks,X)
    return G,blocks,X

def abstract_flow_trials(rng,tests=1000):
    for _ in range(tests):
        n=rng.randrange(1,11);K=nx.Graph();K.add_nodes_from(range(n));L=set(rng.sample(range(n),rng.randrange(n+1)))
        for i in L:
            for j in set(K)-L:
                if rng.random()<0.45:K.add_edge(i,j)
        A={i:set() for i in K}
        for i,j in K.edges:
            mark=('overlap',i,j);A[i].add(mark);A[j].add(mark)
        S=[]
        for i in K:
            r=max(K.degree(i),rng.randint(4,7))
            A[i].update(('private',i,j) for j in range(r-len(A[i])))
            S.append((i,A[i],False,i))
        rank_delete(S)
    return tests


if __name__=='__main__':
    rng=random.Random(38116302);stats=[];nsub=deletions=surplus=0;nonplanar=high=cyclic=0
    models=[nonplanar_example(),even_cycle_model(),odd_rank3_model(),odd_rank3_model(True)]+[random_model(rng) for _ in range(120)]
    for i,(G,blocks,X) in enumerate(models):
        S=sources(G,blocks,X);J=conflict(G,X);K,P=overlap(S)
        assert valid(G,blocks,X)
        assert sum(len(A)*(len(A)-1)//2 for _,A,_,_ in S)==J.number_of_edges()
        a,g=exact(J,S);assert g<=2*a-1
        stats.append((len(X),a,g));high+=sum(len(A)>=4 for _,A,_,_ in S);cyclic+=not nx.is_forest(K) if len(K) else 0;nonplanar+=not nx.check_planarity(J)[0]
        d,z,b=density_checks(G,blocks,X,rng,all_subsets=i<6 and len(X)<=15);nsub+=d;deletions+=z;surplus+=b
    print('abstract bipartite high-clique flow trials:',abstract_flow_trials(rng))
    print('plane hosts:',len(stats),'high sources:',high,'cyclic overlap models:',cyclic,'nonplanar conflict graphs:',nonplanar)
    print('induced density/clique checks:',nsub,'rank deletions:',deletions,'maximum union surplus:',surplus)
    print('explicit nonplanar conflict example (n,rho,gamma):',stats[0],'; even high-overlap cycle:',stats[1])
