"""Independent exact planar cubic spectrum review.
GF(2) cycle-space counts; isomorphism via verified VF2 mappings; explicit
Euler rotation / K3,3 subdivision planarity certificates; 2-pole scalar
fixed point; different ladder seed recurrence.
"""
from ear42 import *
from math import comb
import time
B=213
MISSING={1,2,3,4,5,6,8,9,10,11,12,13,15,16,17,18,19,20,21,23,24,25,27,29,31,32,33,34,35,36,37,40,42,43,44,45,48,51,54,56,58,59,62,64,67,68,70,75,78,86,90,107,112,115,123,131}

def check_planar(n,es):
    g=nx_weighted(n,es);ok,cert=nx.check_planarity(g,counterexample=True)
    if ok:
        rot={v:tuple(cert.neighbors_cw_order(v)) for v in g}
        assert all(len(rot[v])==len(set(rot[v])) and set(rot[v])==set(g[v]) for v in g)
        seen=set();faces=0
        for u,v in [(a,b) for a,b in g.edges()]+[(b,a) for a,b in g.edges()]:
            if (u,v) in seen:continue
            start=(u,v);faces+=1
            while (u,v) not in seen:
                seen.add((u,v));u,v=v,rot[v][(rot[v].index(u)+1)%len(rot[v])]
            assert (u,v)==start
        assert n-g.number_of_edges()+faces==2
    else:
        H=nx.Graph(cert)
        assert set(H.nodes())<=set(g.nodes()) and all(g.has_edge(u,v) for u,v in H.edges())
        assert all(d in (2,3) for _,d in H.degree())
        branch={u for u,d in H.degree() if d==3};assert len(branch)==6
        # Trace from each branch until next branch. The internal sets
        # of the nine paths must partition the degree-two vertices.
        paths={}
        for u in branch:
            for v in H[u]:
                route=[u,v]
                while route[-1] not in branch:
                    assert route[-1]!=u
                    w=next(w for w in H[route[-1]] if w!=route[-2]);assert w not in route
                    route.append(w)
                if u<route[-1]:
                    k=(u,route[-1]);assert k not in paths;paths[k]=route
        assert len(paths)==9
        interior=[v for p in paths.values() for v in p[1:-1]];assert len(interior)==len(set(interior)) and set(interior)==set(H)-branch
        K=nx.Graph();K.add_nodes_from(branch);K.add_edges_from(paths)
        assert nx.is_bipartite(K) and all(d==3 for _,d in K.degree())
    return ok

def prime_list(cap):
    L=[key(4,combinations(range(4),2))];out=[];counts=[]
    while L:
        counts.append(len(L));seen=set();buckets=defaultdict(list)
        for n,E in L:
            C=cycle_masks(n,E);assert len(C)<=cap
            G=nx_weighted(n,E);assert len(E)==len(set(E)) and nx.node_connectivity(G)>=3 and check_planar(n,E)
            out.append((n,E,C))
            for h in children(n,E,False):
                if h in seen:continue
                seen.add(h)
                cs=cycle_masks(*h,cap)
                if len(cs)>cap:continue
                # Cycle-length histogram, and rooted distance profile
                # are exact isomorphism invariants; use only for buckets.
                G=nx_weighted(*h)
                sig=(tuple(sorted(Counter(z.bit_count() for z in cs).items())),tuple(sorted(tuple(sorted(Counter(ds.values()).items())) for _,ds in nx.all_pairs_shortest_path_length(G))))
                b=buckets[sig]
                same=False
                for H,_ in b:
                    gm=nx.algorithms.isomorphism.GraphMatcher(G,H)
                    if gm.is_isomorphic():
                        mp=gm.mapping
                        assert len(set(mp.values()))==len(G) and {tuple(sorted((mp[u],mp[v]))) for u,v in G.edges()}=={tuple(sorted(e)) for e in H.edges()}
                        same=True;break
                if not same:b.append((G,h))
        L2=[h for b in buckets.values() for _,h in b]
        # Only planar retained. Since each next graph contains a
        # subdivision of its parent, cannot lose a planar descendant.
        L=[h for h in L2 if check_planar(*h)]
        print('prime classes',counts[-1],'next',len(L),flush=True)
    assert counts==[1,1,2,5,14,50],counts
    return out

def networks(primes,cap):
    # p,c states carry flags for terminal adjacency: bit1=nonadjacent,
    # bit2=adjacent. Replacements can use either; closure is simple for
    # bit1. All cores use a direct closing edge.
    S={};round=0
    def add(p,c,a):
        if p+c<=cap:S[p,c]=S.get((p,c),0)|a
    # all states with both flags distinguished
    start=time.monotonic()
    while True:
        before=sum(x.bit_count() for x in S.values());old=sorted(S)
        for p,c in old:
            for q,d in old:
                if p*q>cap-c:break
                if p*q+c+d<=cap:add(p*q,c+d,1)
        # a non-direct connection at each side; direct allowed on one.
        for p,c in old:
            add(p+1,c+p,2)
            for q,d in old:
                if p+q+c+p*q>cap:break
                add(p+q,c+d+p*q,1)
        # Mark a root edge FIRST. Branch over substitutions of other
        # edges, never replacing root. Count every lifted core cycle
        # by its multiplicative weight. Use monotonic pruning.
        for n,E,cycles in primes:
            m=len(E);T0=len(cycles);idxs=[[i for i,z in enumerate(cycles) if z>>e&1] for e in range(m)]
            # every rooted assignment (including no replacements)
            for root in range(m):
                def go(lo,ws,T):
                    p=sum(ws[i] for i in idxs[root]);add(p,T-p,1)
                    for e in range(lo,m):
                        if e==root:continue
                        js=idxs[e];P=sum(ws[i] for i in js)
                        for q,c in old:
                            T2=T+(q-1)*P+c
                            if (q-1)*P>cap-T:break
                            if T2>cap:continue
                            w2=ws.copy()
                            for i in js:w2[i]*=q
                            go(e+1,w2,T2)
                go(0,[1]*T0,T0)
        after=sum(x.bit_count() for x in S.values());round+=1
        print('network round',round,'states',after,'time',round_fn(time.monotonic()-start),flush=True)
        if before==after:break
    assert after==5885,after
    values={p+c for (p,c),a in S.items() if a&1}
    assert set(range(1,cap+1))-values==MISSING
    print('network spectrum PASS',len(values),flush=True)
    return values,S

def round_fn(t):return int(t*100)/100

def ladder(primes,cap=2498):
    # First choose two genuine end connections, then two arbitrary
    # end connections. Fill with any number of interior connections.
    opts=set()
    for n,E,Z in primes:
        if len(Z)>131:continue
        for i in range(len(E)):
            p=sum(bool(z>>i&1) for z in Z);c=len(Z)-p
            opts.add((p,comb(p,2)-c))
    assert len(opts)==68 and all(p>=2 and w>=0 for p,w in opts)
    MAX=150;P=[0]*(MAX+1);P[0]=1
    for k in range(4):
        Q=[0]*(MAX+1)
        for s,bits in enumerate(P):
            if not bits:continue
            for p,w in opts if k<2 else opts|{(1,0)}:
                if s+p<=MAX:Q[s+p]|=bits<<w
        P=Q
    for s in range(MAX+1):
        if not P[s]:continue
        for p,w in opts|{(1,0)}:
            if s+p<=MAX:P[s+p]|=P[s]<<w
    cov=set()
    for s,b in enumerate(P):
        while b:
            x=b&-b;b^=x;c=comb(s,2)-(x.bit_length()-1)
            if 1<=c<=cap:cov.add(c)
    print('ladder covered',len(cov),flush=True);assert len(cov)==2383
    return cov

if __name__=='__main__':
    primes=prime_list(B);V,S=networks(primes,B);L=ladder(primes)
    assert V|L==set(range(1,2499))-MISSING
    print('PASS exact finite spectrum',len(V|L),flush=True)
