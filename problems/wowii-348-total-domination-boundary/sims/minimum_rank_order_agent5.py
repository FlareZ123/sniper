"""All-cycle-rank minimum-order extremizers for WOWII 348.

Uses a colored incidence-port assignment and switches between components.
The theorem proves minimality; the finite census and witnesses are checks.
"""
from collections import Counter
from random import Random
import networkx as nx
from boundary_templates_agent5 import gamma_brute, gamma_tree, envelope, inspect_grammar
from minimum_tree_order_agent5 import small_tree, minimum


def minimum_rank(s, mu):
    m, eps = divmod(s, 2)
    h = m-1+mu
    b, eta = divmod(2*h, 3)
    if (s,mu) == (2,0): return 3
    if (s,mu) == (2,2): return 6
    if m == 1 and eta == 2 and b == 0: return s+3
    if eta == 0:
        extra = max(0, 3*m-2*b, s-b)
    elif eta == 1:
        extra = max(0, 3*m-2*b-1, 2*m-b)
    else:
        extra = max(0, 3*m-3-2*b, 2*m-1+eps-b, int(b<s))
    return s+2*b+extra


def attach(G, v, label):
    G.add_edge(v, label)


def small_rank(s, mu):
    if mu == 0 and s <= 5:
        G=small_tree(s); return G, gamma_tree(G)[1]
    if s == 2 and mu == 1:
        # A-B with leaf at A, and a triangle on B.
        G=nx.Graph([(0,1),(0,2),(1,3),(3,4),(4,1)])
        return G, {0,1}
    if s == 3 and mu == 1:
        # A-B-B with degree-two bridge on the selected B edge.
        G=nx.Graph([(0,1),(1,2),(0,3),(2,4),(1,5),(2,5)])
        return G, {0,1,2}
    if s == 2 and mu == 2:
        # A-B with a leaf at A; one H and two satellites at B.
        G=nx.Graph([(0,1),(0,2),(1,3),(1,4),(1,5),(3,4),(3,5)])
        return G, {0,1}
    return None


def allocate_shapes(s, b, eta):
    """Return (core path sizes, A endpoint counts, number of 3-port blocks)."""
    m, eps = divmod(s,2)
    if eta in (0,1):
        sizes=[2]*(m-eps)+[3]*eps
        ac=[p-1 for p in sizes]
        if b>=s: y=sum(ac)
        else: y=max(0,b-m+(eta+eps)//2)
        special=eta
    elif m==1:
        sizes=[s]; ac=[int(s==3 and b==2)]; return sizes,ac,2
    elif m==2 and s==4:
        return [4],[int(b==2)],0
    elif m==2 and s==5:
        return [5],[2 if b==2 else int(b==4)],0
    elif m==3 and s==7:
        return [4,3], ([2,2] if b==2 else [2,0] if b==4 else [1,0] if b==6 else [0,0]),0
    else:
        c=m-1; t=2+eps
        sizes=[2]*(c-t)+[3]*t
        ac=[p-1 for p in sizes]
        if b>=s: y=sum(ac)
        else: y=min(sum(ac)-1,max(0,b-m+2))
        special=0
    # First flip one A endpoint in each triple: one newly required satellite.
    for i,p in enumerate(sizes):
        if p==3 and y:
            ac[i]-=1; y-=1
    # Other flips cost two satellite ports per removed A.
    for i,p in enumerate(sizes):
        while ac[i] and y:
            ac[i]-=1; y-=1
    assert y==0
    return sizes,ac,special


def witness(s, mu, rng):
    small=small_rank(s,mu)
    if small is not None: return small
    m,eps=divmod(s,2); h=m-1+mu; b,eta=divmod(2*h,3)
    sizes,ac,k=allocate_shapes(s,b,eta)
    P=2*b+k
    G=nx.Graph(); D=set(); A=set(); ci={}; count={}; req={}; mandatory=[]
    cores=[]; at=0
    for i,(p,a) in enumerate(zip(sizes,ac)):
        C=list(range(at,at+p)); at+=p; cores.append(C)
        G.add_nodes_from(C); G.add_edges_from(zip(C,C[1:])); D.update(C)
        if a>=1: A.add(C[0])
        if a>=2: A.add(C[-1])
        for v in C: ci[v]=i
    assert len(D)==s
    for v in D-A:
        req[v]=3-G.degree(v)
        if not (set(G[v])&A): mandatory.append(v)
    assert len(mandatory)<=b
    R=sum(req.values())
    if P>=R:
        count=req.copy()
        B=sorted(D-A)
        for i in range(P-R): count[B[i%len(B)]]+=1
    else:
        # This sparse regime has all original A endpoints; one B per core.
        assert not mandatory
        count={v:0 for v in req}
        for C in cores:
            v=next(v for v in C if v not in A); count[v]=1
        for v in count:
            a=min(req[v]-count[v],P-sum(count.values())); count[v]+=a
        assert sum(count.values())==P
    for v in A: attach(G,v,('leafA',v))
    for v in count:
        for j in range(max(0,req[v]-count[v])): attach(G,v,('leafB',v,j))
    free=count.copy(); sat=mandatory.copy()
    for v in mandatory: free[v]-=1
    pairs=[]
    for i in range(k):
        vs=sorted((v for v in free if free[v]>0), key=lambda v:(-free[v],v))
        assert len(vs)>=2,(s,mu,free)
        u,v=vs[:2]; pairs.extend([u,v]); free[u]-=1; free[v]-=1
    rem=[v for v,z in free.items() for _ in range(z)]; rng.shuffle(rem)
    sat+=rem[:b-len(sat)]; hp=pairs+rem[b-len(mandatory):]
    assert len(sat)==b and len(hp)==b+k
    rng.shuffle(sat)
    # Each connector has ports (U endpoint, color, selected endpoint).
    ports=[]; group=[]; si=0; hi=0
    def port(u,col,v,g):
        ports.append([u,col,v,g]); group.append(g)
    for g in range(k):
        x,z=('x',g),('z',g); G.add_edge(x,z)
        port(x,'H',hp[hi],g); port(x,'H',hp[hi+1],g); hi+=2
        port(z,'Z',sat[si],g); si+=1
    for g in range(k,k+(b-k)//2):
        z,x,y,w=('z',g),('x',g),('y',g),('w',g)
        G.add_edges_from([(z,x),(x,y),(y,w)])
        port(x,'H',hp[hi],g); port(y,'H',hp[hi+1],g); hi+=2
        port(z,'Z',sat[si],g); port(w,'Z',sat[si+1],g); si+=2
    assert si==b and hi==b+k and len(ports)==P
    def incidence():
        I=nx.MultiGraph(); I.add_nodes_from(('c',i) for i in range(len(cores)))
        for j,(_,_,v,g) in enumerate(ports):
            I.add_edge(('c',ci[v]),('g',g),key=j)
        return I
    switches=0
    while True:
        I=incidence(); cc=list(nx.connected_components(I))
        if len(cc)==1: break
        cyc=next(C for C in cc if I.subgraph(C).number_of_edges()>=len(C))
        i=nx.find_cycle(I.subgraph(cyc))[0][2]
        other=next(C for C in cc if C!=cyc)
        j=next(j for j,p in enumerate(ports) if p[1]==ports[i][1] and ('g',p[3]) in other)
        ports[i][2],ports[j][2]=ports[j][2],ports[i][2]
        assert nx.number_connected_components(incidence())==len(cc)-1
        switches+=1
    for u,col,v,g in ports:
        assert not G.has_edge(u,v)
        G.add_edge(u,v)
    G.graph['switches']=switches
    return G,D


def validate(G,D,s,mu):
    assert nx.is_connected(G) and nx.number_of_selfloops(G)==0
    assert G.number_of_edges()-len(G)+1==mu
    assert len(D)==s and all(set(G[v])&D for v in G)
    d2={v for v in G if G.degree(v)==2}
    X={v for v in G if v not in d2 and set(G[v])&d2}
    assert len(X)==envelope(s,mu),(s,mu,len(X),envelope(s,mu))
    assert len(G)==minimum_rank(s,mu),(s,mu,len(G),minimum_rank(s,mu))
    # Envelope strict monotonicity certifies D minimum; also compare exact small cases.
    if len(G)<=13: assert gamma_brute(G)[0]==s
    if mu==0: assert gamma_tree(G)[0]==s
    mapping={v:i for i,v in enumerate(G)}
    inspect_grammar(nx.relabel_nodes(G,mapping),{mapping[v] for v in D})


def main():
    rng=Random(3815); counts=Counter(); mincounts=Counter(); total=0
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G): continue
        total+=1; s,ds=gamma_brute(G); mu=G.number_of_edges()-len(G)+1
        d2={v for v in G if G.degree(v)==2}
        X={v for v in G if v not in d2 and set(G[v])&d2}
        if len(X)==envelope(s,mu):
            assert len(G)>=minimum_rank(s,mu),(s,mu,len(G),minimum_rank(s,mu))
            counts[(s,mu)]+=1
            if len(G)==minimum_rank(s,mu): mincounts[(s,mu)]+=1
    print('atlas',total,'extremal',sum(counts.values()),'minimum',sum(mincounts.values()),'minimum counts',sorted(mincounts.items()),flush=True)
    count=0; switches=0; switched=0
    for s in range(2,81):
        assert minimum_rank(s,0)==minimum(s)
        for mu in range(81):
            G,D=witness(s,mu,rng);validate(G,D,s,mu)
            count+=1; n=G.graph.get('switches',0); switches+=n; switched+=(n>0)
    print('sharp rank witnesses',count,'switches',switches,'instances requiring switches',switched,'PASS')

if __name__=='__main__': main()
