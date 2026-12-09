"""Exact diagnostics for the absolute DD2 order-gap frontier (Agent 37)."""
import itertools
import math
import random
import networkx as nx


def minimum_order(d):
    return min(4*d+3, (7*d+11)//2) if d else 3


def residual_values(G):
    L = {v for v in G if G.degree(v) == 1}
    S = {next(iter(G[v])) for v in L}
    W = {s for s in S if len(set(G[s]) & L) == 1}
    R = sorted(set(G)-S-L)
    U = [u for u in R if not (set(G[u]) & S)]
    index = {v:i for i,v in enumerate(R)}
    def mask(vs):
        return sum(1 << index[v] for v in vs if v in index)
    F = [mask(G[w]) for w in W]
    if not all(F):
        return None
    E = [mask(set(G[u]) | {u}) for u in U]
    g = c = len(G)+1
    for M in range(1 << len(R)):
        k = M.bit_count()
        if k >= c or any(not M & e for e in E):
            continue
        g = min(g, k)
        c = min(c, k+sum((M & f)==f for f in F))
    return len(S)+g, len(S)+c


def direct_values(G):
    V = list(G)
    ix = {v:i for i,v in enumerate(V)}
    N = [sum(1 << ix[w] for w in G[v]) for v in V]
    allmask = (1 << len(V))-1
    g = c = len(V)+1
    dd2 = False
    for M in range(1 << len(V)):
        if M.bit_count() >= c and dd2:
            continue
        outside = allmask ^ M
        if any((outside >> i)&1 and not (N[i]&M) for i in range(len(V))):
            continue
        k = M.bit_count()
        g = min(g,k)
        counts = [(N[i]&outside).bit_count() for i in range(len(V)) if (M>>i)&1]
        if all(x!=1 for x in counts):
            c=min(c,k)
        if all(x>=2 for x in counts):
            dd2=True
    return (g,c) if dd2 else None


def fan(d, pad=0):
    G=nx.Graph(); G.add_node(0)
    for i in range(d):
        s=G.number_of_nodes(); G.add_edges_from([(0,s),(s,s+1)])
    for i in range(d+1):
        a=G.number_of_nodes(); h=2+(pad if i==0 else 0)
        G.add_edges_from((0,j) for j in range(a,a+h))
        G.add_edges_from(itertools.combinations(range(a,a+h),2))
    return G


def two_hubs(d, pad=0):
    G=nx.Graph(); G.add_nodes_from((0,1))
    for a,b in [(0,d//2),(1,(d+1)//2)]:
        for _ in range(b):
            s=G.number_of_nodes(); G.add_edges_from([(a,s),(s,s+1)])
    j=(d+1)//2+1; i=d+2-j
    for _ in range(i+pad):
        y=G.number_of_nodes(); G.add_edges_from([(0,y),(1,y)])
    for _ in range(j):
        y=G.number_of_nodes(); G.add_edges_from([(0,y),(y,y+1),(y+1,1)])
    return G


def construction_values(d, pad=0):
    # Exact four center states, all remaining vertices belong to disjoint
    # one- or two-demand gadgets; no subset of a gadget can do better.
    b=[d//2,(d+1)//2]; j=(d+1)//2+1; i=d+2-j+pad
    plain=[]; marked=[]
    for M in range(4):
        a=M.bit_count(); r=(i if M==0 else 0)+(j if M!=3 else 0)
        plain.append(a+r); marked.append(a+r+sum(b[t] for t in range(2) if (M>>t)&1))
    return d+min(plain), d+min(marked)


def check(G, direct=False):
    val=residual_values(G)
    if direct:
        assert direct_values(G)==val,(G.edges(),val,direct_values(G))
    if val:
        d=val[1]-val[0]
        assert len(G)>=minimum_order(d),(len(G),d,list(G.edges()))
        if d and not any(nx.triangles(G).values()):
            assert len(G)>=(8 if d==1 else (7*d+11)//2)
        if d and nx.is_bipartite(G):
            # Exact integer check of n >= 7d/2 + sqrt(5(2d-1)/4) - 1.
            q=2*len(G)-7*d+2
            assert q>=0 and q*q>=5*(2*d-1)
    return val


def bipartite_family(h):
    G=nx.Graph(); G.add_nodes_from(range(2*h))
    for a in range(2*h):
        for _ in range(h-1 if a<h else h-2):
            s=len(G); G.add_edges_from([(a,s),(s,s+1)])
    for side in (range(h),range(h,2*h)):
        for a,b in itertools.combinations(side,2):
            v=len(G); G.add_edges_from([(a,v),(b,v)])
    for a in range(h):
        for b in range(h,2*h):
            v=len(G); G.add_edges_from([(a,v),(v,v+1),(v+1,b)])
    return G


def bipartite_states(h):
    plain=[]; marked=[]
    for x in range(h+1):
        for y in range(h+1):
            r=math.comb(h-x,2)+math.comb(h-y,2)+h*h-x*y
            plain.append(x+y+r)
            cost=h*x+(h-1)*y+r
            assert cost==2*h*h-h+(x-y)*(x-y+1)//2
            marked.append(cost)
    return min(plain),min(marked)


def direct_residual_milp(G):
    # Independent integer optimization of every demand and weak attachment.
    import numpy as np
    from scipy.optimize import Bounds, LinearConstraint, milp
    L={v for v in G if G.degree(v)==1}; S={next(iter(G[v])) for v in L}
    W=sorted(w for w in S if len(set(G[w])&L)==1)
    R=sorted(set(G)-L-S); ix={v:i for i,v in enumerate(R)}
    U=[v for v in R if not set(G[v])&S]; z=len(R)+len(W)
    rows=[]; lo=[]
    for u in U:
        a=np.zeros(z)
        for v in set(G[u])|{u}: a[ix[v]]=1
        rows.append(a); lo.append(1)
    for j,w in enumerate(W):
        F=set(G[w])&set(R); a=np.zeros(z)
        for v in F: a[ix[v]]=-1
        a[len(R)+j]=1; rows.append(a); lo.append(1-len(F))
    C=LinearConstraint(np.array(rows),np.array(lo),np.full(len(rows),np.inf))
    ans=[]
    for penalized in (False,True):
        obj=np.array([1]*len(R)+[int(penalized)]*len(W))
        res=milp(obj,integrality=np.ones(z),bounds=Bounds(0,1),constraints=C,options={'mip_rel_gap':0.0})
        assert res.success and abs(res.fun-round(res.fun))<1e-6
        ans.append(len(S)+round(res.fun))
    return tuple(ans)


def main():
    atlas=[G for G in nx.graph_atlas_g() if len(G)>=3 and nx.is_connected(G)]
    for G in atlas: check(G,True)
    rng=random.Random(37020261202)
    rc=0; dd=0
    for _ in range(2500):
        r=rng.randint(2,12); G=nx.Graph(); G.add_nodes_from(range(r))
        for i,j in itertools.combinations(range(r),2):
            if rng.random()<rng.uniform(.08,.75): G.add_edge(i,j)
        for _ in range(rng.randint(1,8)):
            s=len(G); G.add_node(s); F=rng.sample(range(r),rng.randint(1,min(3,r)))
            G.add_edges_from((s,v) for v in F)
            for k in range(1+(rng.random()<.2)):
                G.add_edge(s,len(G))
        if not nx.is_connected(G): continue
        val=check(G,len(G)<=12); rc+=1; dd+=val is not None
    # Small graph subset checks for both extremal constructions, plus padding.
    cases=0
    for d in range(1,7):
        for p in range(3):
            if 2*(d+1)+1+p<=19:
                G=fan(d,p); val=check(G,len(G)<=15)
                assert val[1]-val[0]==d
                assert len(G)==4*d+3+p
                cases+=1
            G=two_hubs(d,p); val=check(G,len(G)<=15)
            assert val==construction_values(d,p)==(d+2,2*d+2)
            assert len(G)==(7*d+11)//2+p
            cases+=1
    for d in range(1,501):
        for p in range(4):
            assert construction_values(d,p)==(d+2,2*d+2)
            assert len(two_hubs(d,p))==(7*d+11)//2+p
    for h in range(3,101):
        assert bipartite_states(h)==(2*h,2*h*h-h)
        G=bipartite_family(h)
        assert len(G)==7*h*h-5*h
        assert nx.is_bipartite(G)
        # No 4-cycle iff no two vertices have two common neighbors.
        if h<=12:
            pairs=set()
            for v in G:
                for pair in itertools.combinations(sorted(G[v]),2):
                    assert pair not in pairs
                    pairs.add(pair)
        if h<=6:
            b=2*h*h-3*h
            assert direct_residual_milp(G)==(b+2*h,b+2*h*h-h)
    # First triangle-free extremizer, the C4 fan.
    G=nx.Graph([(0,1),(1,2),(0,3),(0,4),(3,5),(4,5),(5,6),(6,7)])
    assert check(G,True)==(3,4)
    print(f'PASS {len(atlas)} direct atlas graphs; {rc} connected seeded graphs ({dd} DD2); {cases} explicit residual gadget cases; 2000 exact four-state constructions; 98 bipartite family state checks (4 MILPs); triangle-free C4 fan')

if __name__=='__main__': main()
