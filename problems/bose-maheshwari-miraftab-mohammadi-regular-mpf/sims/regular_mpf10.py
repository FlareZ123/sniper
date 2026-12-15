"""Exact regression of the OP2 reduction, networkx 3.6.1.
Large fixed-degree blow-ups are established by the proof, not fully expanded.
"""
from itertools import combinations, permutations, product
import networkx as nx


def layers(G, tag, ports):
    m=4+len(ports)
    for i,x in product(range(m),range(4)):
        v=('L',tag,i,x); G.add_node(v,color=v[:-1])
    for i,x in product(range(m),range(4)):
        G.add_edge(('L',tag,i,x),('L',tag,(i+1)%m,x))
    for i,j,bit in ((0,2,1),(1,3,2)):
        for x in range(4): G.add_edge(('L',tag,i,x),('L',tag,j,x^bit))
    return {p:i+4 for i,p in enumerate(ports)}


def colored(X):
    assert nx.is_connected(X) and len(X)>=2
    H=nx.Graph(); ports={v:layers(H,('V',v),sorted(X[v])) for v in X}
    for e in map(lambda e:tuple(sorted(e)),X.edges()):
        u,v=e; layer=layers(H,('E',e),[0])[0]
        for a,b in product(range(4),repeat=2):
            j=('J',e,a,b); H.add_node(j,color=j[:2])
        for t,tag,i in ((0,('V',u),ports[u][v]),(1,('V',v),ports[v][u]),(2,('E',e),layer)):
            for x in range(4):
                r=('R',e,t,x); H.add_node(r,color=r[:-1]); H.add_edge(r,('L',tag,i,x))
                for bit in (0,1):
                    b=('B',e,t,x,bit); H.add_node(b,color=b[:-2]); H.add_edge(r,b)
            for a,b in product(range(4),repeat=2):
                x=(a,b,a^b)[t]; bit=((b if t==0 else a)>>1)&1
                H.add_edge(('B',e,t,x,bit),('J',e,a,b))
    assert all(d==3 for _,d in H.degree())
    assert nx.is_connected(H) and not list(nx.bridges(H))
    assert all(H.nodes[u]['color']!=H.nodes[v]['color'] for u,v in H.edges())
    assert all(len({H.nodes[w]['color'] for w in H[v]})>=2 for v in H)
    return H


def translations(H,assignment):
    def image(v):
        kind=v[0]
        if kind=='L':
            _,tag,i,x=v
            shift=assignment[tag[1]] if tag[0]=='V' else assignment[tag[1][0]]^assignment[tag[1][1]]
            return kind,tag,i,x^shift
        e=v[1]; a,b=map(assignment.get,e)
        if kind=='J': return kind,e,v[2]^a,v[3]^b
        t,x=v[2:4]; shift=(a,b,a^b)[t]
        if kind=='R': return kind,e,t,x^shift
        assert kind=='B'
        return kind,e,t,x^shift,v[4]^(((b if t==0 else a)>>1)&1)
    return {v:image(v) for v in H}


def assert_automorphism(G,p,free=False):
    assert set(p)==set(G)==set(p.values()) and all(p[p[v]]==v for v in G)
    assert all(G.has_edge(p[u],p[v]) for u,v in G.edges())
    if free: assert all(v!=p[v] and not G.has_edge(v,p[v]) for v in G)


def check_colored(X):
    H=colored(X)
    for tag in {v[1] for v in H if v[0]=='L'}:
        possible=[]
        for p in permutations(range(4)):
            if all(H.has_edge(('L',tag,i,p[x]),('L',tag,j,p[y]))
                   for i,j in ((0,2),(1,3)) for x,y in product(range(4),repeat=2)
                   if H.has_edge(('L',tag,i,x),('L',tag,j,y))): possible.append(p)
        assert set(possible)=={tuple(x^a for x in range(4)) for a in range(4)}
    for j in [v for v in H if v[0]=='J']:
        _,e,a,b=j; found={}
        for br in H[j]:
            r=next(r for r in H[br] if r[0]=='R'); l=next(l for l in H[r] if l[0]=='L'); found[r[2]]=l[-1]
        assert found=={0:a,1:b,2:a^b}
    count=0; witness=None
    for a in product(range(4),repeat=len(X)):
        assignment=dict(zip(X,a)); p=translations(H,assignment); assert_automorphism(H,p)
        assert all(H.nodes[v]['color']==H.nodes[p[v]]['color'] for v in H)
        truth=all(a!=0 for a in assignment.values()) and all(assignment[u]!=assignment[v] for u,v in X.edges())
        assert all(p[v]!=v for v in H)==truth
        if truth: assert_automorphism(H,p,True); count+=1; witness=p
    return H,count,witness


def no_c4(G):
    seen=set()
    for v in G:
        for u,w in combinations(G[v],2):
            key=frozenset((u,w))
            if key in seen: return False
            seen.add(key)
    return True


def tag_graph():
    F=nx.Graph(); F.add_edges_from((x,7+i) for i in range(7) for x in (i,(i+1)%7,(i+3)%7))
    ns=list(F[0]); F.remove_node(0); F.add_edge(ns[0],ns[1]); port=ns[2]
    assert nx.is_connected(F) and not list(nx.bridges(F))
    assert all(F.degree(v)==(2 if v==port else 3) for v in F) and no_c4(F)
    return F,port


def cubic_uncolored(H,p):
    colors={v:H.nodes[v]['color'] for v in H}
    pairs=sorted({frozenset((colors[u],colors[v])) for u,v in H.edges()},key=lambda p:repr(sorted(p)))
    length={p:i+2 for i,p in enumerate(pairs)}
    num={v:i for i,v in enumerate(H)}; G=nx.Graph(); G.add_nodes_from(range(len(H)))
    F,port=tag_graph(); paths={}; tags={}; idx=len(H)
    for u,v in H.edges():
        n=length[frozenset((colors[u],colors[v]))]; path=[num[u],*range(idx,idx+n-1),num[v]]; idx+=n-1
        nx.add_path(G,path); paths[(u,v)]=path; paths[(v,u)]=path[::-1]
        for w in path[1:-1]:
            tag={z:idx+i for i,z in enumerate(F)}; idx+=len(F); tags[w]=tag
            G.add_edges_from((tag[a],tag[b]) for a,b in F.edges()); G.add_edge(w,tag[port])
    assert all(d==3 for _,d in G.degree()) and nx.is_connected(G) and no_c4(G)
    D=G.copy(); D.remove_edges_from(list(nx.bridges(G))); components=list(nx.connected_components(D)); core=max(components,key=len)
    assert len(components)==len(tags)+1 and all(len(c)==13 for c in components if c!=core)
    original={v for v in core if D.degree(v)==3}; assert original==set(num.values())
    recovered=nx.Graph(); recovered.add_nodes_from(original); labels={v:[] for v in original}; inv={n:p for p,n in length.items()}
    for u in original:
        for w in D[u]:
            dist=1; prev=u
            while w not in original:
                nxt=next(z for z in D[w] if z!=prev); prev,w=w,nxt; dist+=1
            recovered.add_edge(u,w); labels[u].append(inv[dist])
    assert {frozenset(e) for e in recovered.edges()}=={frozenset((num[u],num[v])) for u,v in H.edges()}
    assert all(set.intersection(*(set(p) for p in labels[num[v]]))=={colors[v]} for v in H)
    q={num[u]:num[p[u]] for u in H}
    for (u,v),path in paths.items():
        dest=paths[(p[u],p[v])]; assert len(path)==len(dest)
        for a,b in zip(path[1:-1],dest[1:-1]):
            q[a]=b
            for z in F: q[tags[a][z]]=tags[b][z]
    assert_automorphism(G,q,True)
    C={u:set(G[q[u]]) for u in G}
    assert all(u not in C[u] for u in G) and all(u in C[v] for u in G for v in C[u])
    assert all(C[q[u]]==set(G[u]) for u in G)
    return G


def add(a,b,N): return tuple((x+y)%N for x,y in zip(a,b))
def sub(a,b,N): return tuple((x-y)%N for x,y in zip(a,b))


def base_params(k):
    m=(k-1)//2 if k%2 else (k-2)//2; M=8; A=3**max(0,k-4); N=2*max(M*m,2*A)+1
    S=[(0,0,0),(1,0,0),(0,1,0),(0,0,1)]+[(3**j,)*3 for j in range(1,k-3)]
    assert len(S)==k and len(set(S))==k
    diffs=[sub(a,b,N) for a,b in permutations(S,2)]; assert len(set(diffs))==k*(k-1)
    return m,M,N,S


def local_cycle(x,a,b,c,N):
    xs=[(0,x),(1,add(x,a,N)),(0,sub(add(x,a,N),b,N)),(1,add(sub(add(x,a,N),b,N),c,N)),(0,add(sub(x,b,N),c,N)),(1,add(x,c,N))]
    assert len(set(xs))==6
    return {frozenset((u,v)) for u,v in zip(xs,xs[1:]+xs[:1])}


def regular_gadgets(k,materialize=False):
    m,M,N,S=base_params(k); zero=(0,0,0)
    positions=[tuple(M*t if j==i else 0 for j in range(3)) for i in range(3) for t in range(1,m+1)]
    edgepos=[(M,0,0),(2*M%N,0,0)]
    def dc(x,i,j): return (x[i]-x[j])%N
    for pos in (positions,edgepos):
        for x,y in combinations(pos,2):
            assert max(min(d,N-d) for i,j in combinations(range(3),2) for d in [(dc(x,i,j)-dc(y,i,j))%N])>=M
    for a,b,c in permutations(S,3):
        c1=local_cycle(zero,a,b,c,N); c2=local_cycle(zero,a,c,b,N)
        assert c1&c2=={frozenset(((0,zero),(1,a)))}
    if not materialize: return
    F=nx.Graph()
    for x in product(range(N),repeat=3):
        for s in S: F.add_edge((0,x),(1,add(x,s,N)))
    assert nx.is_connected(F) and all(d==k for _,d in F.degree()) and no_c4(F)
    V=F.copy(); centers=[('port',i) for i in range(3)]
    for i in range(3):
        for x in positions[i*m:(i+1)*m]:
            V.remove_edge((0,x),(1,x)); V.add_edge(centers[i],(0,x)); V.add_edge(centers[i],(1,x))
    E=F.copy()
    for x in edgepos: E.remove_edge((0,x),(1,x))
    assert nx.is_connected(V) and nx.is_connected(E) and len(V)%2==1
    assert all(V.degree(u)==(2*m if u in centers else k) for u in V)
    assert all(E.degree(u)==(k-1 if u[1] in edgepos else k) for u in E) and no_c4(V) and no_c4(E)
    vc=set(); ec=set(); vremoved={frozenset(((0,x),(1,x))):centers[i] for i in range(3) for x in positions[i*m:(i+1)*m]}; eremoved={frozenset(((0,x),(1,x))) for x in edgepos}
    for x in product(range(N),repeat=3):
        for a in S:
            b,c=[s for s in S if s!=a][:2]
            for cycle in (local_cycle(x,a,b,c,N),local_cycle(x,a,c,b,N)):
                hit=cycle&vremoved.keys(); assert len(hit)<=1
                if hit:
                    e=next(iter(hit)); z=vremoved[e]; vc.update(cycle-{e}); vc.update(frozenset((u,z)) for u in e)
                else: vc.update(cycle)
                if not cycle&eremoved: ec.update(cycle)
    assert vc=={frozenset(e) for e in V.edges()} and ec=={frozenset(e) for e in E.edges()}
    for perm in permutations(range(3)):
        def move(v):
            if v in centers: return centers[perm[v[1]]]
            x=v[1]; y=[0]*3
            for i in range(3): y[perm[i]]=x[i]
            return v[0],tuple(y)
        assert all(V.has_edge(move(u),move(v)) for u,v in V.edges())
    a=add(*edgepos,N)
    def reflect(v): return 1-v[0],sub(a,v[1],N)
    assert all(E.has_edge(reflect(u),reflect(v)) for u,v in E.edges())
    print('degree',k,'actual vertex gadget',len(V),'edge gadget',len(E),'PASS',flush=True)


def main():
    for X in (nx.path_graph(2),nx.path_graph(3),nx.cycle_graph(3),nx.complete_graph(4)):
        H,count,p=check_colored(X); assert bool(count)==(len(X)!=4)
        print('coloring reduction',len(X),X.number_of_edges(),'H order',len(H),'FPF witnesses',count,flush=True)
        if len(X)==2:
            G=cubic_uncolored(H,p); print('uncolored cubic graph',len(G),'literal product PASS',flush=True)
    for k in range(4,21): regular_gadgets(k)
    print('symbolic shift / port separation checks: k=4..20 PASS',flush=True)
    regular_gadgets(4,True)
    print('PASS',flush=True)


if __name__=='__main__': main()
