"""Exact root-pool matching oracle and independent regressions. Python 3 + NetworkX.
The generic counting algorithm is polynomial in the union-lattice size, not in N alone.
"""
from itertools import combinations
import random
import networkx as nx


def gadget(G, optional, forced=()):
    optional, forced = set(optional), set(forced)
    assert forced <= optional
    H = nx.Graph()
    port = {}
    for v in G:
        if v not in optional:
            H.add_node((v, None))
            for u in G[v]: port[v,u] = (v, None)
        else:
            T = [(v,u) for u in G[v]]
            H.add_nodes_from(T)
            for u in G[v]: port[v,u] = (v,u)
            if v not in forced:
                H.add_edges_from((x,y,{'external':0}) for x,y in combinations(T,2))
    H.add_edges_from((port[v,u],port[u,v],{'external':1}) for u,v in G.edges())
    return H


def pfaff(A):
    # Fraction-free skew elimination, including sign-changing pivot swaps.
    A = [r[:] for r in A]; n = len(A); assert n%2==0
    if not n: return 1
    d=sign=1
    for k in range(0,n-1,2):
        j=next((j for j in range(k+1,n) if A[k][j]),None)
        if j is None: return 0
        if j!=k+1:
            A[j],A[k+1]=A[k+1],A[j]
            for row in A: row[j],row[k+1]=row[k+1],row[j]
            sign=-sign
        p=A[k][k+1]
        for i in range(k+2,n):
            for j in range(i+1,n):
                b=p*A[i][j]-A[k][i]*A[k+1][j]+A[k][j]*A[k+1][i]
                q,r=divmod(b,d); assert r==0
                A[i][j]=q; A[j][i]=-q
        d=p
    return sign*d


def weighted_planar_matchings(H, base):
    value=1
    for C in nx.connected_components(H):
        if len(C)%2: return 0
        J=H.subgraph(C); ok,E=nx.check_planarity(J); assert ok
        if not J.number_of_edges(): return 0
        idx={v:i for i,v in enumerate(J)}
        ori={(u,v): int(idx[u]<idx[v]) for u,v in E.edges()}
        # NetworkX embedding lists each undirected edge twice.
        assert len(ori)==2*J.number_of_edges()
        face={}; walks=[]
        for u,v in E.edges():
            if (u,v) in face: continue
            F=E.traverse_face(u,v)
            walk=list(zip(F,F[1:]+F[:1])); walks.append(walk)
            for e in walk: face[e]=len(walks)-1
        D=nx.Graph(); D.add_nodes_from(range(len(walks)))
        for u,v in J.edges():
            f,g=face[u,v],face[v,u]
            if f!=g: D.add_edge(f,g,edge=(u,v))
        assert nx.is_connected(D)
        for f,g in reversed(list(nx.bfs_edges(D,0))):
            if sum(ori[e] for e in walks[g])%2==0:
                u,v=D[f][g]['edge']; ori[u,v]^=1; ori[v,u]^=1
        assert all(sum(ori[e] for e in w)%2==1 for w in walks[1:])
        A=[[0]*len(J) for _ in J]
        for u,v,data in J.edges(data=True):
            x=(1 if ori[u,v] else -1)*(base if data['external'] else 1)
            A[idx[u]][idx[v]]=x; A[idx[v]][idx[u]]=-x
        value*=abs(pfaff(A))
    return value


def pool_count(G,h,C,forced=()):
    N=len(G); unit=6*h+2
    if N%unit: return 0
    a=N//unit; H=gadget(G,C,forced)
    base=1<<(3*N+1); d=N//2+2*a
    return (weighted_planar_matchings(H,base)//pow(base,d))%base


def pool_max(G,C,forced=()):
    H=gadget(G,C,forced)
    P=nx.max_weight_matching(H,maxcardinality=True,weight='external')
    if 2*len(P)!=len(H): return -1
    return sum(H[u][v]['external'] for u,v in P)-len(G)//2


def conflict_data(G,h,C):
    color=nx.bipartite.color(G); C=set(C)
    A={v for v in C if color[v]==0}; B=C-A
    dist=dict(nx.all_pairs_shortest_path_length(G))
    return A,B,{u:frozenset(v for v in B if dist[u][v]<2*h+1) for u in A}


def lattice_count(G,h,C):
    A,B,nb=conflict_data(G,h,C)
    L={frozenset()}
    for v in A: L |= {U|nb[v] for U in L}
    order=sorted(L,key=lambda U:(len(U),tuple(sorted(U))))
    mu={}; total=0; calls=0
    for U in order:
        for V in order:
            if not V<=U: continue
            mu[V,U]=1 if V==U else -sum(mu[V,W] for W in order if V<=W<U)
            if mu[V,U]:
                pool={v for v in A if nb[v]<=V}|(B-U)
                total+=mu[V,U]*pool_count(G,h,pool); calls+=1
    return total,len(L),calls


def sharp(h,a):
    m=3*a; G=nx.Graph()
    for i in range(m):
        for k in range(h):
            G.add_edge(2*(k*m+i),2*(k*m+i)+1)
            G.add_edge(2*(k*m+i)+1,2*(k*m+(i+1)%m))
        for k in range(h-1): G.add_edge(2*(k*m+i)+1,2*((k+1)*m+i))
    word=[i for i in range(a-1) for _ in range(2)]+[a-1]*3+list(range(a-2,-1,-1))
    for i,j in enumerate(word):
        G.add_edge(2*h*m+j,2*i); G.add_edge(2*h*m+a+j,2*((h-1)*m+i)+1)
    return G


def two_state(k=1):
    m=24*k; G=nx.Graph()
    for s in range(2):
        for i in range(m): G.add_edge(s*m+i,s*m+(i+1)%m)
    for i in range(m):
        if i%4!=2: G.add_edge(i,m+i)
    for s in range(2):
        for g in range(k):
            root=2*m+4*(s*k+g)+3
            for j in range(3):
                p=root-3+j
                G.add_edge(p,root); G.add_edge(p,s*m+24*g+8*j+2); G.add_edge(p,s*m+24*g+8*j+6)
    return G


def literal_states(G,h):
    a=len(G)//(6*h+2); assert a*(6*h+2)==len(G)
    col=nx.bipartite.color(G); A=[v for v in G if col[v]==0]; dist=dict(nx.all_pairs_shortest_path_length(G)); ans=[]
    M=2*h+1
    for X in combinations(A,a):
        i={v:min(dist[v][x] for x in X) for v in G}
        if max(i.values())!=M: continue
        if all(all(abs(i[v]-i[w])==1 for w in G[v]) and
            sum(i[w]==i[v]+1 for w in G[v])==(3 if i[v]==0 else 0 if i[v]==M else 2 if i[v]%2 else 1)
            for v in G): ans.append(set(X)|{v for v in G if i[v]==M})
    return ans


def odd_factor_polynomial(G,C,F,b):
    # Independent exhaustive enumeration of all original-edge subsets.
    edges=list(G.edges()); total=0
    for mask in range(1<<len(edges)):
        deg=dict.fromkeys(G,0)
        for i,(u,v) in enumerate(edges):
            if mask>>i&1: deg[u]+=1; deg[v]+=1
        if not all(d in (1,3) for d in deg.values()): continue
        R={v for v in G if deg[v]==3}
        if set(F)<=R<=set(C): total+=b**mask.bit_count()
    return total


def regressions():
    rng=random.Random(219); tests=forced_tests=0
    for G,h,k in [(sharp(2,1),2,1),(sharp(3,1),3,1),(sharp(2,2),2,1),(nx.circular_ladder_graph(14),2,0),(two_state(),2,2)]:
        states=literal_states(G,h); assert len(states)==k
        A,B,nb=conflict_data(G,h,G); a=len(G)//(6*h+2)
        pools=[set()]
        for R in states:
            pools.extend([R,R-{min(R)}])
            C=set(R)
            for v in rng.sample(list(G),len(G)):
                if (v in A and not nb[v]&C) or (v in B and not any(v in nb[u] for u in A&C)): C.add(v)
            pools.append(C)
        for _ in range(3):
            X={v for v in A if rng.randrange(3)==0}; Y=B-set().union(*(nb[v] for v in X)); pools.append(X|Y)
        for C in pools:
            assert all(not nb[v]&C for v in A&C)
            expect=sum(R<=C for R in states)
            assert (pool_max(G,C)==2*a)==bool(expect)
            assert pool_count(G,h,C)==expect
            if C:
                F={min(C)}; assert pool_count(G,h,C,F)==sum(F<=R<=C for R in states)
                forced_tests+=1
            tests+=1
        print('literal states',len(G),h,k,'pools',len(pools),flush=True)
    G=sharp(2,1); states=literal_states(G,2)
    for C in [set(G),set(G)-{min(states[0])},set(states[0]),set(range(7))]:
        got,L,calls=lattice_count(G,2,C)
        assert got==sum(R<=C for R in states)
        print('lattice',len(C),L,calls,got,flush=True)
    G=nx.convert_node_labels_to_integers(nx.cubical_graph()); b=17
    for t in range(40):
        C={v for v in G if rng.randrange(3)!=0}; F={v for v in C if rng.randrange(4)==0}
        assert weighted_planar_matchings(gadget(G,C,F),b)==odd_factor_polynomial(G,C,F,b)
    print('all checks passed:',tests,'pool decisions and counts,',forced_tests,'compulsory counts, four union-lattice counts, 40 literal factor polynomials',flush=True)


if __name__=='__main__': regressions()
