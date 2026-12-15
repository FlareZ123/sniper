"""Parallel quotient certificates; all even subdivisions via kernel profiles."""
import argparse, itertools as it, random, collections
import networkx as nx
from relative_port2 import metric, exact


def data(K, matching, length):
    pairs = [tuple(sorted(e)) for e in matching]
    used = {u for e in pairs for u in e}
    assert len(used) == 2*len(pairs)
    ports = pairs + [(u,) for u in sorted(set(K)-used)]
    idx = {u:i for i,A in enumerate(ports) for u in A}
    W=K.copy()
    for u,v in W.edges(): W[u][v]['weight']=length[tuple(sorted((u,v))) ]
    dist=dict(nx.all_pairs_dijkstra_path_length(W,weight='weight'))
    if any(dist[u][v]!=length[u,v] for u,v in pairs): return None
    Q=nx.MultiGraph();Q.add_nodes_from(range(len(ports)));arcs=[]
    for u,v in K.edges():
        A,B=idx[u],idx[v]
        if A==B:continue
        L=length[tuple(sorted((u,v)))];Q.add_edge(A,B)
        arcs.extend([(A,B,u,v,L),(B,A,v,u,L)])
    if any(not any(A==i and u==w for A,B,u,v,L in arcs) for i,ps in enumerate(ports) if len(ps)==2 for w in ps):return None
    ls=[length[e] for e in pairs]+[0]*(len(ports)-len(pairs))
    return ports,idx,dist,Q,arcs,ls


def equal_interval(a,b,c,d):
    # None denotes empty; None as an endpoint denotes infinity.
    if a==c and b==d:return (None,None)
    if a==c:return (a-min(b,d),None)
    if b==d:return (None,min(a,c)-b)
    if (a<c)==(b<d):return None
    q=a-d if a<c else c-b
    return q,q


def collide(e,L,rows):
    low,high=e-2*(L-1),e-2
    for a,b,c,d in rows:
        I=equal_interval(a,b,c,d)
        if I is None:return False
        l,h=I
        if l is not None:low=max(low,l)
        if h is not None:high=min(high,h)
        if low>high:return False
    return low+(e-low)%2<=high


def criterion(D,positions, skip_parallel=False):
    ports,idx,dist,Q,arcs,ls=D
    a,shift,beta,F=metric(D,positions)
    E={u:[F[u][B]-beta[u] for B in range(len(ports))] for u in idx}
    if any(E[u][B]<=0 for u,A in idx.items() for B in range(len(ports)) if B!=A):return False
    if not all(E[w][B]>=L+beta[v]-beta[u]-1 for A,B,u,v,L in arcs for w in ports[A]):return False
    for A,ps in enumerate(ports):
        if len(ps)==1:continue
        near,far=sorted(ps,key=lambda u:a[u]);D0=a[far]-a[near]
        if D0:
            if not any(E[near][B]-E[far][B]>=2*D0-1 for B in range(len(ports)) if B!=A):return False
        elif E[near]==E[far]:return False
    groups=collections.defaultdict(list)
    for A,B,u,v,L in arcs:
        if A<B:groups[A,B].append((u,v,L,L+beta[v]-beta[u]))
    for (A,B),es in groups.items():
        for (u,v,L,e),(x,y,L2,f) in it.combinations(es,2):
            assert abs(e-f)<=1
            if (e-f)%2:continue
            assert e==f and L==L2
            rows=[(E[u][C],E[v][C],E[x][C],E[y][C]) for C in range(len(ports)) if C not in (A,B)]
            if not skip_parallel and collide(e,L,rows):return False
    return True


def uniform_profile(K,M):
    M=[tuple(sorted(e)) for e in M];used={u for e in M for u in e}
    ports=M+[(u,) for u in sorted(set(K)-used)];idx={u:A for A,P in enumerate(ports) for u in P}
    D=dict(nx.all_pairs_shortest_path_length(K));F={u:tuple(min(D[u][v] for v in P) for P in ports) for u in K}
    if any(F[u]==F[v] for u,v in M):return False
    groups=collections.defaultdict(set)
    for u,v in K.edges():
        A,B=idx[u],idx[v]
        if A==B:continue
        p=tuple(min(x,y) for x,y in zip(F[u],F[v]));key=tuple(sorted((A,B)))
        if p in groups[key]:return False
        groups[key].add(p)
    return True


def brute(K,M,length,positions):
    pairs=[tuple(sorted(e)) for e in M];used={u for e in pairs for u in e}
    G=nx.Graph();G.add_nodes_from(K);nextv=max(K)+1;marks={}
    for u,v in K.edges():
        u,v=sorted((u,v));L=length[u,v];path=[u]+list(range(nextv,nextv+L-1))+[v];nextv+=L-1;G.add_edges_from(zip(path,path[1:]))
        if (u,v) in pairs:
            j=pairs.index((u,v));marks[j]=path[positions[j]]
    for j,u in enumerate(sorted(set(K)-used),len(pairs)):marks[j]=u
    ds=[nx.single_source_shortest_path_length(G,marks[j]) for j in sorted(marks)]
    codes=set()
    for x in G:
        a=[d[x] for d in ds];z=tuple(t-min(a) for t in a)
        if z in codes:return False,len(G)
        codes.add(z)
    return True,len(G)


def perfect(K):
    def rec(U,M):
        if not U:yield tuple(M);return
        u=min(U,key=lambda x:(len(set(K[x])&U),x))
        for v in sorted(set(K[u])&U):yield from rec(U-{u,v},M+[tuple(sorted((u,v)))])
    yield from rec(set(K),[])


def trials(seed,n):
    rng=random.Random(seed)
    I=0
    for a,b,c,d in it.product(range(-3,4),repeat=4):
        r=equal_interval(a,b,c,d)
        for p in range(-10,11):
            expect=r is not None and (r[0] is None or p>=r[0]) and (r[1] is None or p<=r[1])
            assert expect==(min(a,p+b)==min(c,p+d));I+=1
    print('PASS',I,'scalar interval checks',flush=True)
    uniform=good=par_good=even_codes=0;examples=[]
    atlas=[G for G in nx.graph_atlas_g() if len(G)>=3 and nx.is_biconnected(G)]
    for G in atlas:
        for _ in range(3):
            for u,v in G.edges():G[u][v]['rw']=rng.randrange(1000)
            M=sorted(tuple(sorted(e)) for e in nx.max_weight_matching(G,weight='rw',maxcardinality=True))
            # a partial matching as well as a maximum one
            if M and rng.randrange(3)==0:M=M[:-1]
            expect=uniform_profile(G,M);uniform+=1;good+=expect
            for L in (2,4,8):
                ls={tuple(sorted(e)):L for e in G.edges()};D=data(G,M,ls);assert D is not None
                pos=[L//2]*len(M)+[0]*(len(G)-2*len(M));assert criterion(D,pos)==expect
                ans,sz=brute(G,M,ls,pos);assert ans==expect,(G.edges(),M,L,expect,ans);even_codes+=sz
            par_good+=expect and any(D[3].number_of_edges(A,B)>1 for A,B in D[3].edges())
    print('PASS',uniform,'atlas matching cases;',good,'certified;',par_good,'certified with parallels;',even_codes,'expanded vertices',flush=True)
    for G in (nx.cubical_graph(),nx.circular_ladder_graph(5),nx.circular_ladder_graph(6)):
        Mlist=list(perfect(G));goodM=[M for M in Mlist if uniform_profile(G,M)]
        ps=[sum(k-1 for k in collections.Counter(tuple(sorted((idx[u],idx[v]))) for u,v in G.edges() if idx[u]!=idx[v]).values()) for M in Mlist for idx in [{u:A for A,e in enumerate(M) for u in e}]]
        print('EXAMPLE',len(G),'vertices;',len(Mlist),'perfect matchings;',len(goodM),'certified; min parallel surplus',min(ps),'one good',goodM[0] if goodM else None,flush=True)
    eligible=passed=parpass=skewpass=rejectpar=checked=0
    for k in range(n):
        G=nx.circular_ladder_graph(rng.randint(3,8)) if k%3==0 else nx.random_regular_graph(3,rng.choice([6,8,10,12,14,16]),seed=rng.randrange(2**32))
        if not nx.is_biconnected(G):continue
        for u,v in G.edges():G[u][v]['rw']=rng.randrange(1000)
        M=sorted(tuple(sorted(e)) for e in nx.max_weight_matching(G,weight='rw',maxcardinality=True))
        base=rng.choice([2,4,6]);ls={tuple(sorted(e)):base+rng.choice([0,0,0,1,-1]) for e in G.edges()}
        if k%5==0:ls={tuple(sorted(e)):base for e in G.edges()}
        D=data(G,M,ls)
        if D is None:continue
        eligible+=1;L=D[-1];parallel=any(D[3].number_of_edges(A,B)>1 for A,B in D[3].edges())
        opts=[sorted({l//2,(l+1)//2}) for l in L]
        candidates=list(it.product(*opts))
        candidates+= [tuple(rng.randint(max(0,l//2-1),min(l,(l+1)//2+1)) if l else 0 for l in L) for _ in range(16)]
        for pos in candidates:
            if criterion(D,pos):
                passed+=1;parpass+=parallel;skewpass+=any(abs(l-2*t)>1 for l,t in zip(L,pos));checked+=exact(G,ls,D,pos)
            elif criterion(D,pos,skip_parallel=True):
                rejectpar+=1;ans,sz=brute(G,M,ls,pos);assert not ans;checked+=sz
    print('PASS',eligible,'weighted kernels;',passed,'certified placements;',parpass,'parallel;',skewpass,'skew;',rejectpar,'parallel collision rejections;',checked,'checked vertices',flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=20261215);ap.add_argument('--trials',type=int,default=400);a=ap.parse_args();trials(a.seed,a.trials)
