"""Finite diagnostics for forest-span templates and nested sparse-port lifts.
No finite computation is a premise of the analytic theorem.
"""
from collections import defaultdict
from dataclasses import dataclass
import random
import networkx as nx


def tree_from_degrees(left, right):
    """Positive bipartite tree degree sequences, via deterministic leaf removal."""
    L, R = dict(left), dict(right)
    edges = []
    assert sum(L.values()) == sum(R.values()) == len(L)+len(R)-1
    while len(L) > 1 and len(R) > 1:
        if any(d == 1 for d in L.values()):
            x = next(x for x in L if L[x] == 1)
            y = next(y for y in R if R[y] > 1)
            del L[x]; R[y] -= 1
        else:
            y = next(y for y in R if R[y] == 1)
            x = next(x for x in L if L[x] > 1)
            del R[y]; L[x] -= 1
        edges.append((x, y))
    if len(L) == 1:
        x = next(iter(L)); assert L[x] == len(R) and set(R.values()) == {1}
        edges.extend((x, y) for y in R)
    else:
        y = next(iter(R)); assert R[y] == len(L) and set(L.values()) == {1}
        edges.extend((x, y) for x in L)
    T = nx.Graph(edges)
    assert nx.is_tree(T) and dict(T.degree()) == (dict(left) | dict(right))
    return edges


def layered_base(a, b):
    sizes = {3: [2,5,5,2], 4: [4,9,16,9,4], 5: [10,21,55,36,55,21,10]}[b]
    assert a == 3
    levels, k = [], 0
    for n in sizes:
        levels.append(list(range(k, k+n))); k += n
    layer = {v: i for i, V in enumerate(levels) for v in V}
    cap = [a if i % 2 == 0 else b for i in range(len(sizes))]
    right, left = [], []
    for i, V in enumerate(levels):
        c, n = cap[i], len(V)
        if i == 0:
            left.append(dict.fromkeys(V,0)); right.append(dict.fromkeys(V,c))
        elif i == len(levels)-1:
            left.append(dict.fromkeys(V,c)); right.append(dict.fromkeys(V,0))
        else:
            extra = sizes[i-1]-1
            ds = {}
            for v in V:
                x = min(extra,c-2); extra -= x; ds[v] = 1+x
            assert extra == 0
            left.append(ds); right.append({v:c-d for v,d in ds.items()})
    T = nx.Graph(); T.add_nodes_from(layer)
    for i in range(len(levels)-1):
        T.add_edges_from(tree_from_degrees(right[i], left[i+1]))
    assert nx.is_connected(T) and all(T.degree(v) == cap[layer[v]] for v in T)
    assert_forest(T, layer, 2)
    return T, layer


def assert_forest(G, layer, m):
    assert all(abs(layer[u]-layer[v]) <= 1 for u,v in G.edges)
    for lo in range(min(layer.values())-m+1,max(layer.values())+1):
        V = [v for v in G if lo <= layer[v] < lo+m]
        assert not V or nx.is_forest(G.subgraph(V)), (m,lo,len(G))


def random_lift(T, lam, n, rng):
    G=nx.Graph(); layer={v*n+j:lam[v] for v in T for j in range(n)}
    G.add_nodes_from(layer)
    for u,v in T.edges:
        p=list(range(n)); rng.shuffle(p)
        G.add_edges_from((u*n+j,v*n+p[j]) for j in range(n))
    V=max(nx.connected_components(G),key=len)
    return G.subgraph(V).copy(), {v:layer[v] for v in V}


def make_template(a,b,base_kind,L,m,rng):
    if base_kind == 'tree_pairs':
        T,lam=layered_base(a,b)
    else:
        T=nx.complete_bipartite_graph(a,a); lam={v:int(v>=a) for v in T}
    J,lam=random_lift(T,lam,2,rng)
    # Odd subdivisions keep original colors and all old cycle spans.
    G=J.copy(); nxt=max(G)+1
    P=2*((m+2*L-1)//(2*L))  # smallest positive even branch length with L*P>=m
    assert P>=2 and L*P>=m
    def new(val):
        nonlocal nxt
        v=nxt; nxt+=1; lam[v]=val; G.add_node(v); return v
    def grow(v,n):
        walk=[v]
        for _ in range(n): walk.append(new(lam[walk[-1]]+1))
        nx.add_path(G,walk); return walk
    tpaths=[]; epath=None
    for j,(u,v) in enumerate(list(J.edges)[:3]):
        s1,s2=new(lam[v]),new(lam[u]); G.remove_edge(u,v)
        nx.add_path(G,[u,s1,s2,v]); s=s1 if lam[s1]%2==0 else s2
        t=grow(s,2)[-1]; qpath=grow(t,P)
        if j==0: epath=qpath
        else: tpaths.append(qpath)
    e,p=epath[0],epath[-1]
    # Uniform subdivision, with exact integer interpolation of every label.
    B=nx.Graph(); B.add_nodes_from(G); lay={v:L*lam[v] for v in G}; paths={}
    for u,v in G.edges:
        assert abs(lam[u]-lam[v])==1
        q=[u,*range(nxt,nxt+L-1),v]; nxt+=L-1; nx.add_path(B,q)
        paths[u,v]=q; paths[v,u]=q[::-1]
        for j,w in enumerate(q[1:-1],1): lay[w]=L*lam[u]+j*(lam[v]-lam[u])
    def expand(walk):
        out=[walk[0]]
        for u,v in zip(walk,walk[1:]): out+=paths[u,v][1:]
        return out
    parent=expand(epath[::-1]); bridge=expand(epath+epath[-2::-1]); ts=[q[0] for q in tpaths]
    terms={q[0]:expand(q+q[-2::-1]) for q in tpaths}
    cap={v:(a if lam[v]%2==0 else b) if L%2 else a for v in G}
    cap.update({v:2 for v in B if v not in G})
    for walk in [parent,bridge,*terms.values()]:
        assert max(lay[v] for v in walk)-min(lay[v] for v in walk)>=m
        for i,v in enumerate(walk[1:-1],1):
            assert set(B[v]) <= {walk[i-1],walk[i+1]}
            assert v not in ts
    assert cap[p]-B.degree(p)>=2 and cap[e]-B.degree(e)>=1
    assert all(cap[t]-B.degree(t)>=1 for t in ts)
    assert_forest(B,lay,m)
    return B,lay,cap,p,e,ts,parent,terms,bridge


@dataclass
class Cert:
    core:set; region:set; cells:list; children:list


def certs(c):
    yield c
    for ch in c.children: yield from certs(ch)


def prefix(strings):
    p=strings[0]
    for s in strings[1:]:
        while not s.startswith(p): p=p[:-1]
    return p


def amplify(G,label,code,c,B,p,e,t,parent,term,bridge):
    H=len(next(iter(code.values()))); N=nx.Graph(); labs={}; addr={}; maps=[]; trees=[]; parents=[]; terms=[]
    def new(l,cat,local):
        v=len(labs); N.add_node(v); labs[v]=l; addr[v]=(cat,local); return v
    def connect(u,v,walk,cat,local):
        inn=[new(l,cat+(j,),local) for j,l in enumerate(walk[1:-1],1)]
        nx.add_path(N,[u,*inn,v]); return inn
    for side in range(2):
        mp={v:new(label[v],('old',side),code[v]) for v in G}; maps.append(mp)
        N.add_edges_from((mp[u],mp[v]) for u,v in G.edges)
        leaves={code[v]:v for v in G if label[v]==t}
        prefs=sorted({s[:i] for s in leaves for i in range(H+1)},key=lambda s:(len(s),s))
        blocks={s:{l:new(l,('block',side,len(s)),s) for l in B} for s in prefs}
        for q in blocks.values(): N.add_edges_from((q[u],q[v]) for u,v in B.edges)
        P={s:connect(blocks[s[:-1]][p],blocks[s][e],parent,('parent',side,len(s)),s) for s in prefs if s}
        T={s:connect(blocks[s][t],mp[v],term,('term',side),s) for s,v in leaves.items()}
        trees.append(blocks); parents.append(P); terms.append(T)
    connect(trees[0][''][e],trees[1][''][e],bridge,('bridge',),'')
    cats=defaultdict(dict); bylabel=defaultdict(list)
    for v,(cat,loc) in addr.items():
        assert cats[labs[v]].setdefault(cat,len(loc))==len(loc); bylabel[labs[v]].append(v)
    W=(max(sum(1<<d for d in x.values()) for x in cats.values())-1).bit_length(); newcode={}
    for l,D in cats.items():
        start=0; pref={}
        for cat,d in sorted(D.items(),key=lambda x:(-x[1],x[0])):
            assert start%(1<<d)==0
            pref[cat]=format(start>>d,f'0{W-d}b') if W>d else ''
            start+=1<<d
        for v in bylabel[l]:
            cat,loc=addr[v]; newcode[v]=pref[cat]+loc
    def extend(c,side):
        mp=maps[side]; C=[{mp[v] for v in S} for S in c.cells]; R={mp[v] for v in c.region}
        for S in c.cells:
            if label[next(iter(S))]!=t: continue
            q=prefix([code[v] for v in S]); groups=defaultdict(set)
            for s,block in trees[side].items():
                if s.startswith(q):
                    for l,v in block.items(): groups['B',len(s),l].add(v)
            for s,inn in parents[side].items():
                if len(s)>len(q) and s.startswith(q):
                    for j,v in enumerate(inn): groups['P',len(s),j].add(v)
            for s,inn in terms[side].items():
                if s.startswith(q):
                    for j,v in enumerate(inn): groups['T',j].add(v)
            C+=list(groups.values())
            if S<=c.region:
                for X in groups.values(): R|=X
        used=set().union(*C); assert sum(map(len,C))==len(used)
        C.extend({v} for v in N if v not in used)
        return Cert({mp[v] for v in c.core},R,C,[extend(ch,side) for ch in c.children])
    root=Cert(set(N),set(N),[set(vs) for vs in bylabel.values()],[extend(c,i) for i in range(2)])
    return N,labs,newcode,root


def validate(G,lab,code,c,B,cap,full=True):
    assert len({(lab[v],code[v]) for v in G})==len(G)
    assert nx.is_connected(G) and all(G.degree(v)<=cap[lab[v]] for v in G)
    if full:
        assert all(set(B[lab[v]]) <= {lab[w] for w in G[v]} for v in G)
    bylabel=defaultdict(set)
    for v in G: bylabel[lab[v]].add(v)
    count=0
    for q in certs(c):
        count+=1; idx={v:i for i,S in enumerate(q.cells) for v in S}; sig={}
        assert len(idx)==sum(map(len,q.cells))==len(G)
        assert q.core<=q.region<=set(G) and nx.is_connected(G.subgraph(q.core))
        for i,S in enumerate(q.cells):
            l=lab[next(iter(S))]; assert all(lab[v]==l for v in S)
            s=prefix([code[v] for v in S]); assert {v for v in bylabel[l] if code[v].startswith(s)}==S
            assert S<=q.region or (len(S)==1 and not S&q.region)
        for v in G:
            i=idx[v]; g={idx[w] for w in G[v] if idx[w]!=i}; assert sig.setdefault(i,g)==g
        for l in B:
            S={v for v in q.core if lab[v]==l}; assert S and q.cells[idx[next(iter(S))]]==S
        if q.children:
            u,v=q.children; assert not u.region&v.region
            for child in q.children:
                assert child.core<=q.core and child.region<=q.region
                assert all(len({idx[x] for x in S})==1 for S in child.cells)
    return count


def restrict(c,V):
    return Cert(c.core,c.region&V,[S&V for S in c.cells if S&V],[restrict(ch,V) for ch in c.children])


def check_children(G,lab,code,c,B,cap,rng):
    w=nx.diameter(B)+1; checks=0
    for x in rng.sample(list(G),min(5,len(G))):
        q=next(ch for ch in c.children if x not in ch.region)
        D=nx.single_source_shortest_path_length(G,x); ds=[D[v] for v in q.core]
        assert 0<min(ds) and max(ds)-min(ds)<w
        assert all(len({D[v] for v in S})==1 for S in q.cells)
        sets=[set(G)-{x}]
        if max(D.values())>=w:  # only legal BFS root moves
            sets.append({v for v in G if min(ds)<=D[v]<min(ds)+w})
        for V in sets:
            C=nx.node_connected_component(G.subgraph(V),next(iter(q.core)))
            assert q.core<=C and x not in C
            validate(G.subgraph(C),{v:lab[v] for v in C},{v:code[v] for v in C},restrict(q,C),B,cap,False)
            checks+=1
    return checks


def main():
    rng=random.Random(9920261207); lift_checks=parts=child_checks=0
    for b in (3,4,5):
        T,lam=layered_base(3,b)
        for n in (1,2,4,7,13):
            for _ in range(5):
                J,layer=random_lift(T,lam,n,rng); assert_forest(J,layer,2); lift_checks+=1
    cases=[(3,3,'bipartite',2,2),(5,5,'bipartite',4,3),
           (3,3,'tree_pairs',2,4),(3,3,'tree_pairs',4,7),
           (3,3,'tree_pairs',1,2),(3,4,'tree_pairs',1,2),(3,5,'tree_pairs',1,2),
           (3,4,'tree_pairs',3,5)]
    for a,b,kind,L,m in cases:
        B,lay,cap,p,e,ts,parent,terms,bridge=make_template(a,b,kind,L,m,rng)
        G=B.copy(); lab={v:v for v in B}; code=dict.fromkeys(B,''); c=Cert(set(B),set(B),[{v} for v in B],[])
        parts+=validate(G,lab,code,c,B,cap)
        for t in ts[:2]:
            G,lab,code,c=amplify(G,lab,code,c,B,p,e,t,parent,terms[t],bridge)
            parts+=validate(G,lab,code,c,B,cap)
            assert nx.is_bipartite(G)
            assert_forest(G,{v:lay[lab[v]] for v in G},m)
            child_checks+=check_children(G,lab,code,c,B,cap,rng)
        print('case',a,b,kind,'L',L,'m',m,'order',len(G),flush=True)
    print('PASS',lift_checks,'random lifts,',parts,'partition certificates,',child_checks,'actual legal recursive restrictions')

if __name__=='__main__': main()
