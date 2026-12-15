"""Finite diagnostics for Agent42's analytic square-cluster repair.
No finite sample is asserted to prove the general theorem or the external
Cheng-Shen-Zhang Proposition 2.1. NetworkX is used for independent
isomorphism checks; the reduction witnesses and weight sums are explicit.
"""
from fractions import Fraction
from itertools import combinations, product
import random
import networkx as nx

W = (12, 8, 5, 4)

def weight(g, marks=()):
    marks = set(marks)
    return sum(4 if v in marks else W[d] for v, d in g.degree())

def squares(g):
    found = set()
    for u in g:
        for a,b in combinations(g[u],2):
            for v in (set(g[a]) & set(g[b])) - {u}:
                found.add(frozenset(frozenset(e) for e in [(u,a),(a,v),(v,b),(b,u)]))
    return found

def square_graph(g):
    q = nx.Graph()
    for sq in squares(g):
        q.add_edges_from(tuple(e) for e in sq)
    return q

def cube():
    g = nx.Graph()
    g.add_nodes_from(range(8))
    g.add_edges_from((x,x^(1<<i)) for x in range(8) for i in range(3))
    return g

def ladder(r):
    return nx.grid_2d_graph(2,r)

def closed_ladder(r, twist):
    g=ladder(r)
    g.add_edges_from(((i,r-1),(i^twist,0)) for i in range(2))
    return g

K23=nx.complete_bipartite_graph(2,3)
K33=nx.complete_bipartite_graph(3,3)
K33e=K33.copy(); K33e.remove_edge(0,3)
Q3=cube()
Q3e=Q3.copy(); Q3e.remove_edge(0,1)
Q3v=Q3.copy(); Q3v.remove_node(0)
SMALL=[("K23",K23),("K33",K33),("K33e",K33e),
       ("cube",Q3),("cube_e",Q3e),("cube_v",Q3v)]

def isomap(c,t):
    if len(c)!=len(t) or c.number_of_edges()!=t.number_of_edges():
        return None
    gm=nx.algorithms.isomorphism.GraphMatcher(t,c)
    return dict(gm.mapping) if gm.is_isomorphic() else None

def identify(c):
    for typ,t in SMALL:
        m=isomap(c,t)
        if m is not None:
            return typ,0,m
    r=len(c)//2
    if len(c)%2==0 and r>=2:
        m=isomap(c,ladder(r))
        if m is not None:
            return "ladder",r,m
        if r>=5:
            for twist in (0,1):
                m=isomap(c,closed_ladder(r,twist))
                if m is not None:
                    return "closed",r,m
    raise AssertionError(("unclassified",list(c.edges())))

def ladder_selection(r):
    d={(i%2,2*i) for i in range((r+1)//2)}
    if r%2==0: d.add((0,r-1))
    return d

def plan(typ,r,m):
    """Return local removal options, hitting edges, deterministic overhead."""
    if typ=="K23":
        return [],[(m[0],m[2]),(m[1],m[3])],8
    if typ=="ladder" and r in (2,3,4,6):
        if r==2: e=[((0,0),(1,0))]
        elif r==3: e=[((0,1),(1,1))]
        elif r==4: e=[((0,1),(1,1)),((0,2),(0,3))]
        else: e=[((0,1),(1,1)),((0,3),(1,3)),((0,4),(0,5))]
        return [],[(m[a],m[b]) for a,b in e],{2:6,3:2,4:6,6:8}[r]
    if typ in ("ladder","closed"):
        d=ladder_selection(r)
        opts=[d,{(1-a,b) for a,b in d}]
        cost=4 if typ=="ladder" and r in (5,8) else 0
    elif typ=="K33e": opts=[{0,3}];cost=0
    elif typ=="K33": opts=[{0,3}];cost=0
    elif typ=="cube": opts=[{0,7}];cost=0
    elif typ=="cube_e": opts=[{2,5}];cost=0
    elif typ=="cube_v": opts=[{a,a^7} for a in (1,2,4)];cost=4
    else: raise AssertionError(typ)
    return [{m[a] for a in d} for d in opts],[],cost

def domination_number(g):
    vertices=list(g); n=len(vertices)
    ix={v:i for i,v in enumerate(vertices)}
    N=[sum(1<<ix[u] for u in set(g[v])|{v}) for v in vertices]
    full=(1<<n)-1
    for d in range(n+1):
        for choice in combinations(N,d):
            cov=0
            for z in choice: cov|=z
            if cov==full: return d
    assert False

def verify(g, exact=False):
    assert nx.is_bipartite(g) and max(dict(g.degree()).values(),default=0)<=3
    q=square_graph(g)
    R=set(); D=set(); hard=[]; B=0; hardcost=0; allopts=[]; owner={}
    for vertices in nx.connected_components(q):
        c=q.subgraph(vertices)
        typ,r,m=identify(c)
        opts,edges,cost=plan(typ,r,m)
        B+=cost
        if opts:
            for d in opts:
                assert d<=vertices
                assert all(v in d or set(g[v])&d for v in vertices)
            owner.update((v,len(allopts)) for v in vertices)
            allopts.append(opts)
            R.update(vertices);D.update(opts[0])
        else:
            assert len({v for e in edges for v in e})==2*len(edges)
            hard+=edges;hardcost+=cost
            left=c.copy();left.remove_edges_from(edges)
            assert not squares(left)
    rem=g.subgraph(set(g)-R).copy()
    marks={v for v in rem if set(g[v])&D}
    assert all(rem.degree(v)<=2 for v in marks)
    rem.remove_edges_from(hard)
    assert not squares(rem)
    assert 12*len(D)+weight(rem,marks)<=weight(g)+B, (list(g.edges()),B)
    if exact:
        gamma=domination_number(g)
        assert 12*gamma<=weight(g)+B
    if all(d==3 for _,d in g.degree()):
        # Exact expectation of weight immediately after the vertex deletions.
        pre=g.subgraph(set(g)-R)
        expectation=Fraction(12*sum(len(opts[0]) for opts in allopts))
        for v in pre:
            ids=sorted({owner[u] for u in g[v] if u in R})
            subtotal=0;n=0
            for choices in product(*(allopts[i] for i in ids)):
                chosen=set().union(*choices)
                subtotal+=4 if set(g[v])&chosen else W[pre.degree(v)]
                n+=1
            expectation+=Fraction(subtotal,n)
        assert expectation<=4*len(g), (list(g.edges()),expectation)
        if exact:
            assert 12*gamma<=4*len(g)+hardcost
    return len(squares(g)),len(list(nx.connected_components(q)))

def clean_extension(c):
    g=c.copy()
    front=list(c); first={}; seq=0
    # Degree-three through depth 3; actual leaves are at depth 4.
    for depth in range(4):
        new=[]
        for v in front:
            for j in range(3-g.degree(v)):
                u=("tree_branch",seq);seq+=1
                g.add_edge(v,u);new.append(u)
                if depth==0:
                    assert v not in first
                    first[v]=u
        front=new
    return g,first

def verify_clean(c,typ,r=0):
    g,first=clean_extension(c)
    if typ=="ladder":
        d={(i%2,2*i) for i in range((r+1)//2)}
        if r%2==0:
            last=((r//2-1)%2,r-2)
            d.add(first[(1-last[0],r-1)])
    elif typ=="K23": d={2,first[3],first[4]}
    elif typ=="cube_v": d={1,6}
    elif typ=="cube_e": d={2,5}
    elif typ=="K33e": d={0,3}
    else: raise AssertionError(typ)
    R=set().union(*({v}|set(g[v]) for v in d))
    assert set(c)<=R
    assert all(g.degree(v)==3 for v in R)
    rem=g.subgraph(set(g)-R)
    assert not squares(rem)
    b=[v for u in R for v in g[u] if v not in R]
    assert len(b)==len(set(b)) and all(g.degree(v)==3 for v in b)
    score=len(R)+2*g.subgraph(R).number_of_edges()-12*len(d)
    assert score>=0
    assert weight(g)-weight(rem)==12*len(d)+score
    if typ=="ladder": assert score==2*r-4
    if typ=="K23": assert score==2
    if typ=="cube_v": assert score==4

def random_cubic_bip(n,rng):
    while True:
        perms=[]
        for k in range(3):
            p=list(range(n));rng.shuffle(p)
            if any(p[i]==q[i] for q in perms for i in range(n)): break
            perms.append(p)
        if len(perms)==3: break
    g=nx.Graph();g.add_nodes_from(range(2*n))
    g.add_edges_from((i,n+p[i]) for p in perms for i in range(n))
    return g

def mixed(rng):
    templates=[K23,K33e,Q3e,Q3v]+[ladder(r) for r in range(2,16)]
    chosen=[rng.choice(templates) for _ in range(rng.randint(1,8))]
    g=nx.disjoint_union_all(chosen)
    sides=nx.bipartite.color(g)
    for _ in range(rng.randint(0,len(g)*2)):
        a=[v for v in g if g.degree(v)<3 and sides[v]==0]
        b=[v for v in g if g.degree(v)<3 and sides[v]==1]
        if not a or not b: break
        u=rng.choice(a);v=rng.choice(b)
        if not g.has_edge(u,v):g.add_edge(u,v)
    return g

def main():
    cnt=nsq=ncomp=0
    rows=[x for x in range(16) if x.bit_count()<=3]
    for matrix in product(rows,repeat=4):
        if any(sum((x>>j)&1 for x in matrix)>3 for j in range(4)):continue
        g=nx.Graph();g.add_nodes_from(range(8))
        g.add_edges_from((i,4+j) for i,x in enumerate(matrix) for j in range(4) if (x>>j)&1)
        a,b=verify(g,exact=True);cnt+=1;nsq+=a;ncomp+=b
    print("EXHAUSTIVE_4x4",cnt,"squares",nsq,"clusters",ncomp,flush=True)
    rng=random.Random(421215)
    for n in range(3,41):
        for _ in range(12):
            g=random_cubic_bip(n,rng);verify(g)
            g.remove_edges_from([e for e in list(g.edges()) if rng.random()<0.17]);verify(g)
    for _ in range(500): verify(mixed(rng))
    print("SEEDED_CUBIC_SUBCUBIC_MIXED",2*38*12+500,flush=True)
    for r in range(2,101): verify_clean(ladder(r),"ladder",r)
    for typ,g in [("K23",K23),("cube_v",Q3v),("cube_e",Q3e),("K33e",K33e)]:
        verify_clean(g,typ)
    print("CLEAN_PATCHES",103,flush=True)
    print("AGENT42_SQUARE_CLUSTER_EXACT_OK",flush=True)

if __name__=="__main__":main()
