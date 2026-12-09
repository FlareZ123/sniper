"""Exact diagnostics for the block parity theorem. Requires NetworkX 3.x."""
import functools,itertools,random,networkx as nx

def alph(G):
    V=set(G)
    @functools.lru_cache(None)
    def a(S):
        if not S:return 0
        v=max(S,key=lambda w:len(set(G[w])&S));U=S-{v}
        return max(a(U),1+a(U-set(G[v])))
    return a(frozenset(V))

def bipnum(G,required=frozenset()):
    V=set(G)-set(required);n=len(V)
    for k in range(n,-1,-1):
        for S in itertools.combinations(V,k):
            if nx.is_bipartite(G.subgraph(set(S)|set(required))):return k+len(required)

def omission(G,R):
    V=set(G);L=V-R
    for k in range(len(L),-1,-1):
        for S in itertools.combinations(L,k):
            D=V-set(S)
            if D and nx.is_connected(G.subgraph(D)) and all(set(G[v])&D for v in S):return k
    raise AssertionError

def eligible(H):
    n=len(H)
    return nx.is_bipartite(H) or all(len(C)*(len(C)-1)//2==nx.complement(H).subgraph(C).number_of_edges() for C in nx.connected_components(nx.complement(H))) or (n%2 and all(d==2 for v,d in H.degree()))

def local(H,r,R,A,B):
    C=set(H)-{r};O=set(H[r]) if H.number_of_edges()==len(H)*(len(H)-1)//2 else {v for v,d in nx.single_source_shortest_path_length(H,r).items() if d%2}
    E=C-O
    assert R<=C and C-R<=A and C-R<=B
    m=omission(H,R|{r});S=alph(H.subgraph(A));T=bipnum(H.subgraph(B));tau=len(B)-T
    p=int(S>alph(H.subgraph(A-set(H[r]))));q=int(T>bipnum(H.subgraph(B|{r}),{r})-1)
    le=len(R)+m-tau+len(A&O)-S;lo=len(R)+m-tau+len(A&E)-S
    assert le>=1+q,(list(H.edges()),r,R,A,B,p,q,m,le,lo)
    assert lo>=1+q-p,(list(H.edges()),r,R,A,B,p,q,m,le,lo)
    if p==0:
        mp=omission(H,R)
        assert le+mp-m>=2+q,(list(H.edges()),r,R,A,B,p,q,m,mp,le,lo)
    return p,q,m,le,lo

def graph_invariants(G):
    n=len(G);N=(1<<n)-1;adj=[sum(1<<j for j in G[i]) for i in range(n)]
    @functools.lru_cache(None)
    def alpha(s):
        if not s:return 0
        v=(s&-s).bit_length()-1;t=s^(1<<v)
        return max(alpha(t),1+alpha(t&~adj[v]))
    @functools.lru_cache(None)
    def independent(s):
        if not s:return True
        v=(s&-s).bit_length()-1;t=s^(1<<v)
        return not(adj[v]&t) and independent(t)
    a=alpha(N);b=max(s.bit_count()+alpha(N^s) for s in range(N+1) if independent(s))
    gamma=n-omission(G,set())
    return a,b,gamma

def rooted_states(G,r):
    blocks=list(nx.biconnected_components(G));inc={v:[i for i,B in enumerate(blocks) if v in B] for v in G}
    @functools.lru_cache(None)
    def state(v,parent):
        children=[i for i in inc[v] if i!=parent]
        if not children:return (0,1,0,1,0,0,1)
        a0=0;a1=1;b0=0;b1=1;h=1;odd=0;even=1
        for i in children:
            H=G.subgraph(blocks[i]);C=set(H)-{v};S={w:state(w,i) for w in C};R={w for w in C if S[w][4]>0};A={w for w in C if S[w][1]>S[w][0]};B={w for w in C if S[w][3]>S[w][2]}
            p,q,m,le,lo=local(H,v,R,A,B)
            a0+=sum(s[0] for s in S.values())+alph(H.subgraph(A));a1+=sum(s[0] for s in S.values())+alph(H.subgraph(A-set(H[v])))
            b0+=sum(s[2] for s in S.values())+bipnum(H.subgraph(B));b1+=sum(s[2] for s in S.values())+bipnum(H.subgraph(B|{v}),{v})-1
            h+=sum(s[4] for s in S.values())+len(C-R)-m
            for w,d in nx.single_source_shortest_path_length(H,v).items():
                if w==v:continue
                if d%2:odd+=S[w][6];even+=S[w][5]
                else:odd+=S[w][5];even+=S[w][6]
        A=int(a1>a0);B=int(b1>b0);D=b0-a0
        assert D-(h-odd)>=1-B
        assert D-(h-even)>=A+1-B
        return a0,a1,b0,b1,h,odd,even
    return state(r,-1)

def run():
    rng=random.Random(18040)
    # Local flagged instances independently test the omission lemma and all root/flag cases.
    loc=0
    for n in range(2,10):
        graphs=[nx.complete_graph(n),nx.cycle_graph(n)]
        for _ in range(8):
            k=rng.randrange(2,n+1);sizes=[1]*k
            for i in range(n-k):sizes[rng.randrange(k)]+=1
            graphs.append(nx.complete_multipartite_graph(*sizes))
        for _ in range(18):
            s=rng.randrange(1,n);H=nx.complete_bipartite_graph(s,n-s)
            for e in list(H.edges()):
                if rng.random()<.35:H.remove_edge(*e)
            if nx.is_connected(H):graphs.append(H)
        for H in graphs:
            if not nx.is_connected(H):continue
            for _ in range(45):
                r=rng.choice(list(H));C=set(H)-{r};R={v for v in C if rng.random()<.6};A=(C-R)|{v for v in R if rng.random()<.5};B=(C-R)|{v for v in R if rng.random()<.5};local(H,r,R,A,B);loc+=1
    universal=0
    for n in range(3,10):
        for _ in range(16):
            H=nx.random_labeled_tree(n-1,seed=rng.randrange(1<<32));H.add_edges_from(e for e in list(nx.non_edges(H)) if rng.random()<.3);r=n-1;H.add_edges_from((r,w) for w in range(n-1));C=set(H)-{r}
            for _ in range(30):
                R={v for v in C if rng.random()<.6};A=(C-R)|{v for v in R if rng.random()<.5};B=(C-R)|{v for v in R if rng.random()<.5};local(H,r,R,A,B);universal+=1
    root_count=0;graphs=0
    def check(G):
        nonlocal root_count,graphs
        a,b,gamma=graph_invariants(G);graphs+=1
        for r in G:
            a0,a1,b0,b1,h,o,e=rooted_states(G,r)
            assert max(a0,a1)==a and max(b0,b1)==b
            assert o==sum(d%2 for d in nx.single_source_shortest_path_length(G,r).values()) and e+o==len(G)
            m=sum(r in C for C in nx.biconnected_components(G))
            L=2 if len(G)==2 else len(G)-gamma
            assert L+b-a-e>=max(1,m-1),(list(G.edges()),r,a,b,gamma,o,e,m)
            root_count+=1
    for G in nx.graph_atlas_g():
        if len(G)>=2 and nx.is_connected(G) and all(eligible(G.subgraph(C)) for C in nx.biconnected_components(G)):check(G)
    for _ in range(160):
        G=nx.empty_graph(1)
        while len(G)<rng.randrange(7,14):
            m=rng.randrange(2,min(7,15-len(G)))
            typ=rng.randrange(4)
            if typ==0:H=nx.complete_graph(m)
            elif typ==1:H=nx.cycle_graph(m)
            elif typ==2:
                k=rng.randrange(2,m+1);sizes=[1]*k
                for i in range(m-k):sizes[rng.randrange(k)]+=1
                H=nx.complete_multipartite_graph(*sizes)
            else:
                s=rng.randrange(1,m);H=nx.complete_bipartite_graph(s,m-s)
                for e in list(H.edges()):
                    if rng.random()<.25:H.remove_edge(*e)
                if not nx.is_connected(H):H=nx.complete_bipartite_graph(s,m-s)
            r=rng.choice(list(G));f={0:r,**{j:len(G)+j-1 for j in range(1,m)}};G.add_edges_from((f[u],f[v]) for u,v in H.edges())
        check(G)
    print(f'PASS local flagged instances {loc}; universal-root flags {universal}; graphs {graphs}; all roots {root_count}')
if __name__=='__main__':run()
