#!/usr/bin/env python3
"""Exact regression for branching_phase_agent18.md (Python 3 + NetworkX).
Uses the companion nine_block_agent18 host generator. Finite tests, not premises.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from functools import lru_cache
import random
import networkx as nx
from nine_block_agent18 import make_host, add_center

SEED = 18116329
rng = random.Random(SEED)


def girth8(g):
    assert nx.check_planarity(g)[0]
    for a,b in list(g.edges):
        g.remove_edge(a,b)
        assert not nx.has_path(g,a,b) or nx.shortest_path_length(g,a,b)>=7
        g.add_edge(a,b)


def add_mark_edge(g,a,b):
    if a==b or g.has_edge(a,b):
        return False
    if nx.has_path(g,a,b) and nx.shortest_path_length(g,a,b)<7:
        return False
    g.add_edge(a,b)
    if not nx.check_planarity(g)[0]:
        g.remove_edge(a,b)
        return False
    return True


def check(g, x0, blocks0, cycles0, rank2=False):
    girth8(g)
    x=set(x0); blocks=list(blocks0); cycbl=[blocks0[i] for i in cycles0]
    allconf={a:set(nx.single_source_shortest_path_length(g,a,cutoff=2))-{a} for a in x}
    peeled=[]
    def ext():
        return {j:set(g[j]) & x for j in g if j not in x
                and len(set(g[j]) & x)>=2}
    while True:
        centers=ext(); ports=defaultdict(list)
        for j,ns in centers.items():
            for w in ns:
                ports[w].append(j)
        iso=[bl for bl in blocks if len(bl)==3 and
             not any((set(g[w])&x)-set(bl) for w in bl)]
        free=next(((bl,w) for bl in iso for w in bl if not ports[w]),None)
        if free is None or rank2:
            break
        bl,w=free; peeled.append(w); x.difference_update(bl); blocks.remove(bl)
    assert all(not ((set(peeled)-{a})|x)&allconf[a] for a in peeled)
    st=Counter(models=1,peeled=len(peeled))
    if len(x)<5:
        st['small residuals']+=1
        return st
    centers=ext(); pos={w:(i,k) for i,bl in enumerate(blocks) for k,w in enumerate(bl)}
    cy={blocks.index(bl) for bl in cycbl}
    I={blocks.index(bl) for bl in iso} if not rank2 else set()
    F={i for i in I if all(len(ports[w])==1 for w in blocks[i])}
    C=I-F; s=len(I); U=len(blocks); n=len(x)
    st['flexible triples']+=len(F); st['complex triples']+=len(C)
    gx=g.subgraph(x); em=gx.number_of_edges()
    B=sum(pos[a][0]!=pos[b][0] for a,b in gx.edges)
    assert B==em-n+U-len(cy)
    wc=wr=0; mconf=[]
    for a,b in combinations(sorted(x),2):
        middles=set(gx[a])&set(gx[b])
        assert len(middles)<=1
        if gx.has_edge(a,b) or middles:
            mconf.append((a,b))
            if pos[a][0]!=pos[b][0]:
                wc+=1
            elif middles and pos[next(iter(middles))][0]!=pos[a][0]:
                wr+=1
    db={a:sum(pos[b][0]==pos[a][0] for b in gx[a]) for a in x}
    tx={a:gx.degree(a)-db[a] for a in x}
    delta=wc+3*wr-3*B
    assert delta==sum(db[a]+db[b]-2 for a,b in gx.edges if pos[a][0]!=pos[b][0])+sum(t*(t-1)//2 for t in tx.values())+2*wr
    st.update({'boundary edges':B,'return conflicts':wr,'positive delta models':delta>0,
               'negative delta models':delta<0,'branching marks':sum(gx.degree(w)>=3 for w in x)})
    D=sum(3*len(ns)-4 for ns in centers.values())
    assert D<=4*n-3*em-8
    local=Counter(); cross=[]; diff=0
    for j,ns in centers.items():
        units={pos[w][0] for w in ns}
        if len(units)>1:
            cross.append(j)
        else:
            assert len(ns)==2
            i=next(iter(units))
            if len({pos[w][1]%3 for w in ns})==1:
                local[i]+=1
            else:
                diff+=1
    eta=sum(t==2 for t in local.values()); ell=sum(t==1 for t in local.values())
    assert max(local.values(),default=0)<=2
    beta=sum(7<=len(bl)<=9 and i not in cy for i,bl in enumerate(blocks))
    assert ell<=beta
    units=sorted(set(range(U))-F)
    phases={i:[{w for k,w in enumerate(blocks[i]) if k%3==(2-a if local[i]==2 and k>=6 else a)}
               for a in range(3)] for i in units}
    ABC={j:(sum(pos[w][0] in F for w in ns),sum(pos[w][0] in C for w in ns),
            sum(pos[w][0] not in F|C for w in ns)) for j,ns in centers.items()}
    p={}; wgt={}
    for j,ns in centers.items():
        p[j]=Q(1)
        for i in units:
            p[j]*=Q(sum(not (ns&part) for part in phases[i]),3)
        a=ABC[j][0]; wgt[j]=min(Q(1,3),Q(1,a)) if a else Q(0)
    pure={j for j,t in ABC.items() if t==(1,1,0)}
    mixed={j for j,(a,b,k) in ABC.items() if a==1 and b==0 and p[j]>Q(4,9)}
    bad=pure|mixed
    FP={i:{ports[w][0]:w for w in blocks[i]} for i in F}
    setaside={i for i in F if len(set(FP[i])&mixed)>=2}
    baseweight=sum(ABC[j][0]*wgt[j]*p[j] for j in centers)
    saves=sum(Q(5,9)-(1-ABC[j][0]*wgt[j])*p[j] for j in cross)
    weight=Q(0); packs=0; raw=Q(0); cases=0
    for assignment in product(range(3),repeat=len(units)):
        selected=set().union(*(phases[i][a] for i,a in zip(units,assignment)))
        avail={j for j,ns in centers.items() if not (ns&selected)}
        cw=defaultdict(Q)
        for i in F:
            P=set(FP[i]); t=len(P&bad); available=P&avail
            if i not in setaside and t and available&bad:
                f={min(available&bad):Q(1)}
            elif i not in setaside and t:
                f={j:min(Q(1,3-t),Q(1,ABC[j][0])) for j in available} if t<3 else {}
            else:
                f={j:wgt[j] for j in available}
            assert sum(f.values())<=1
            for j,a in f.items():
                cw[j]+=a
        assert all(a<=1 for a in cw.values())
        fw=sum(cw.values()); weight+=fw
        bg=nx.Graph(); left={('f',i) for i in F}; bg.add_nodes_from(left)
        bg.add_edges_from((('f',i),j) for i in F for j in FP[i] if j in avail)
        match=nx.algorithms.bipartite.maximum_matching(bg,top_nodes=left) if left else {}
        flexpack={FP[i][match[('f',i)]] for i in F if ('f',i) in match}
        assert len(flexpack)>=fw
        deleted=set(); loss=0
        for a,b in mconf:
            if a in selected and b in selected:
                deleted.add(b); loss+=1
        for j,ns in centers.items():
            hit=sorted(ns&selected); deleted.update(hit[1:]); loss+=max(0,len(hit)-1)
        packed=selected-deleted|flexpack|set(peeled)
        assert all(not (packed-{a})&allconf[a] for a in packed)
        packs+=len(packed)-len(peeled); raw+=len(selected)-loss+fw; cases+=1
    gain=weight/cases-baseweight
    if rank2:
        assert all(len(ns)==2 for ns in centers.values())
        lower=Q(8*n-3*em-6*U+6*len(cy)+8-2*delta-4*ell-2*eta+2*diff,18)
        rawbound=Q(n,3)-Q(3*B+delta,9)-Q(len(centers),9)-Q(2*ell+eta-diff,9)
        st['rank-two models']+=1
    else:
        assert saves+gain>=Q(s,6)
        lower=Q(2*n-3*U-beta+3*len(cy)+8-delta,9)+Q(s,6)
        rawbound=Q(n,3)-Q(3*B+delta,9)-Q(D,9)+saves+gain+Q(-ell+eta+2*diff,9)
    assert rawbound>=lower and raw/cases>=rawbound and Q(packs,cases)>=lower
    st['phase assignments']+=cases
    st['double local bad blocks']+=eta
    st['set-aside triples']+=len(setaside)
    return st


def random_centers(g,x,rank2=False,attempts=25):
    if len(x)<2:
        return
    for _ in range(attempts):
        rank=2 if rank2 else rng.randint(2,min(len(x),7))
        add_center(g,rng.sample(sorted(x),rank))


def blocks_for(l,cycle=False):
    if not cycle and l<=7:
        return [l]
    q,r=divmod(l,6)
    if r==1:
        return [6]*(q-1)+[5,2]
    return [6]*q+([r] if r else [])


def exact_cover(g,x):
    x=sorted(x,key=str); m={w:1<<i for i,w in enumerate(x)}
    opts={sum(m[w] for w in set(g[v])|{v} if w in m) for v in g}-{0}
    opts=list(opts)
    bybit=[[o for o in opts if o&(1<<i)] for i in range(len(x))]
    @lru_cache(None)
    def f(mask):
        if not mask:
            return 0
        i=min((i for i in range(len(x)) if mask&(1<<i)),key=lambda i:len(bybit[i]))
        return 1+min(f(mask&~o) for o in bybit[i])
    return f((1<<len(x))-1)


def subdivided_witness(H,A):
    G=nx.Graph(); G.add_nodes_from(H); Y=set(); groups={d:set() for d in A}
    for i,(a,b) in enumerate(H.edges):
        assert (a in A)!=(b in A)
        if b in A:
            a,b=b,a
        y=('w',i); Y.add(y); groups[a].add(y); G.add_edges_from([(a,y),(y,b)])
    return G,Y,groups


def witness_checks():
    st=Counter()
    for r in [3,4,5]:
        for _ in range(12):
            A=set(range(rng.randint(2,4))); H=nx.Graph(); H.add_nodes_from(A)
            b=100
            for a in A:
                for _ in range(r):
                    H.add_edge(a,b); b+=1
            # Merge distinct B vertices, preserving a forest at r=3, planarity otherwise.
            for _ in range(12):
                B=list(set(H)-A)
                if len(B)<2:
                    break
                b,c=rng.sample(B,2)
                if set(H[b])&set(H[c]):
                    continue
                K=nx.contracted_nodes(H,b,c,self_loops=False)
                if nx.check_planarity(K)[0] and (r!=3 or nx.is_forest(K)):
                    H=K
            assert all(H.degree(a)==r for a in A)
            G,Y,groups=subdivided_witness(H,A); girth8(G)
            assert exact_cover(G,Y)==len(A)
            assert exact_cover(G,Y|A)==len(A)
            st['private witness models']+=1
    # Sharp planar r=3 failure: radial graph of triangular bipyramid.
    triangles=[(3,0,1),(3,1,2),(3,2,0),(4,1,0),(4,2,1),(4,0,2)]
    A=set(range(5,11)); H=nx.Graph()
    for a,tri in zip(sorted(A),triangles):
        H.add_edges_from((a,b) for b in tri)
    G,Y,groups=subdivided_witness(H,A); girth8(G)
    assert exact_cover(G,Y)<len(A)==exact_cover(G,Y|A)
    st['sharp planar examples']+=1
    # Published K5-free r=4 counterexample construction, k=4.
    k=4; A={(i,j) for i in range(k) for j in range(3)}; H=nx.Graph()
    for i,j in A:
        H.add_edges_from(((i,j),('shared',t)) for t in range(3) if t!=j)
        H.add_edges_from(((i,j),('local',i,t)) for t in range(2))
    assert len(set(H)-A)==2*k+3<len(A) and all(H.degree(a)==4 for a in A)
    G,Y,groups=subdivided_witness(H,A)
    assert all(nx.shortest_path_length(G,a,b)>=3 for a,b in combinations(A,2))
    assert all(set(G[y])&A for y in Y)
    st['sharp K5-free examples']+=1
    # Orientation certificate with distinct cross witnesses (forest of private stars).
    for _ in range(12):
        k=rng.randint(2,5); A=set(range(k)); H=nx.Graph(); H.add_nodes_from(A)
        for a in A:
            H.add_edges_from((a,('b',a,t)) for t in range(5))
        G,Y,groups=subdivided_witness(H,A); T=nx.random_labeled_tree(k,seed=rng.randrange(1<<32))
        parent=dict(nx.bfs_predecessors(T,0)); deleted=set()
        for a,b in T.edges:
            ya=rng.choice(sorted(groups[a],key=str)); yb=rng.choice(sorted(groups[b],key=str))
            G.add_edge(ya,yb); deleted.add(ya if parent.get(a)==b else yb)
        girth8(G); Z=Y-deleted
        assert all(len(groups[a]&Z)>=4 for a in A)
        assert G.subgraph(Z).number_of_edges()==0
        assert exact_cover(G,Z)==k
        st['orientation models']+=1
    return st


def main():
    total=Counter()
    # Genuine boundary returns, including singleton and double-bad block.
    for spec,edges,centers in [
        ([([7],False),([1],False)],[(0,7),(6,7)],[]),
        ([([9],False),([1],False),([3],False)],[(0,9),(8,9)],[[0,6],[2,8],[10,1],[11,4],[12,7]]),
        ([([9],False),([9],False),([3],False)],[(2,9),(7,17)],[[18,0],[19,4],[20,15]]),
        ([([6],False),([6],False),([6],False)],[(3,6),(3,12)],[]),
        ([([9],False),([6],False)],[(4,9)],[[0,6],[2,8]]),
        ([([6],False),([1],False),([3],False)],[(5,6)],[]),
    ]:
        g,x,bl,cy=make_host(spec)
        for a,b in edges:
            assert add_mark_edge(g,a,b),(spec,a,b)
        for ns in centers:
            add_center(g,ns)
        total.update(check(g,x,bl,cy))
    for _ in range(45):
        k=rng.randint(2,5); T=nx.random_labeled_tree(k,seed=rng.randrange(1<<32))
        if max(dict(T.degree()).values())>3:
            continue
        spec=[([9],False) for _ in range(k)]+[([3],False) for _ in range(rng.randint(0,2))]
        g,x,bl,cy=make_host(spec); ports={i:iter([bl[i][0],bl[i][-1],bl[i][rng.randint(1,7)]]) for i in T}
        for a,b in T.edges:
            assert add_mark_edge(g,next(ports[a]),next(ports[b]))
        for p in bl[k:]:
            for w in p:
                for z in rng.sample(sorted(x-set(p)),min(12,len(x)-len(p))):
                    if add_center(g,[w,z]):
                        break
        random_centers(g,x,attempts=14)
        total.update(check(g,x,bl,cy))
    for _ in range(50):
        spec=[]
        for _ in range(rng.randint(1,4)):
            cycle=rng.randrange(4)==0
            l=rng.choice([8,9,10,11,12,13,14,17,19]) if cycle else rng.randint(1,19)
            spec.append((blocks_for(l,cycle),cycle))
        if sum(len(p) for p,_ in spec)>7:
            continue
        g,x,bl,cy=make_host(spec); random_centers(g,x,True,attempts=18)
        total.update(check(g,x,bl,cy,rank2=True))
    total.update(witness_checks())
    print('seed',SEED,dict(sorted(total.items())),'PASS')

if __name__=='__main__':
    main()
