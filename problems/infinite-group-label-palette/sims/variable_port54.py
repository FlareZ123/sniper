"""Variable-kind two-port support constructor; Python 3 + networkx.
Path tuples (u,v,L), with v=None for private pendant arms, L>=2 for
hub paths, L>=1 for arms. Separate direct edges (u,v). Hub IDs 0..n-1.
Returning paths have L>=3. Each represented path has fresh interiors.
"""
from itertools import product, combinations
from random import Random
import networkx as nx

C = range(3)

def pair(k):
    return [c for c in C if c != k]

def marker(k,a,b):
    return any(abs(int(x!=k)-int(x==a)-int(x==b))==1 for x in (0,1))

def rel2(k,j,a,b):
    return a==b or (a==j and b==k)

def support(n, paths):
    mandatory = {i for i,(u,v,L) in enumerate(paths) if v is not None and L==3}
    r = [2]*n
    for i in mandatory:
        u,v,_=paths[i];r[u]-=1;r[v]-=1
    if min(r,default=0)<0:return None
    M=nx.Graph(); req=set(); slots=[]
    for u in range(n):
        s=[('s',u,j) for j in range(r[u])];slots.append(s);req.update(s)
    M.add_nodes_from(req)
    def edge(a,b):M.add_edge(a,b,weight=int(a in req)+int(b in req))
    for i,(u,v,L) in enumerate(paths):
        if i in mandatory or L==1:continue
        a=('p',i,0)
        if v is not None:
            b=('p',i,1);req.update((a,b));edge(a,b)
            for s in slots[v]:edge(b,s)
        for s in slots[u]:edge(a,s)
    mat=nx.max_weight_matching(M); mate={a:b for u,v in mat for a,b in ((u,v),(v,u))}
    if not req<=mate.keys():return None
    return mandatory|{i for i,(u,v,L) in enumerate(paths) if mate.get(('p',i,0),('x',))[0]=='s'}

def brute_support(n, paths):
    for bits in product((0,1),repeat=len(paths)):
        deg=[0]*n
        for i,(u,v,L) in enumerate(paths):
            if (v is not None and L==3 and not bits[i]) or (L==1 and bits[i]):break
            if bits[i]:
                deg[u]+=1
                if v is not None:deg[v]+=1
        else:
            if deg==[2]*n:return {i for i,b in enumerate(bits) if b}
    return None

def coloring(H):
    """Linear-size greedy 2-degeneracy coloring (graph assumed 2-degenerate)."""
    adj={u:set(H[u]) for u in H};stack=[u for u in adj if len(adj[u])<=2];order=[]
    while stack:
        u=stack.pop()
        if u not in adj:continue
        nbr=adj.pop(u);order.append((u,nbr))
        for v in nbr:
            adj[v].remove(u)
            if len(adj[v])==2:stack.append(v)
    if adj:raise ValueError('supply a proper 3-coloring for a non-2-degenerate core')
    k={}
    for u,nbr in reversed(order):k[u]=next(c for c in C if c not in {k[v] for v in nbr})
    return k

def sat(n, constraints):
    D=nx.DiGraph();D.add_nodes_from(product(range(n),(0,1)))
    for u,a,v,b in constraints:
        D.add_edge((u,a),(v,1-b));D.add_edge((v,b),(u,1-a))
    Q=nx.condensation(D);cm=Q.graph['mapping'];rank={c:i for i,c in enumerate(nx.topological_sort(Q))}
    assert all(cm[u,0]!=cm[u,1] for u in range(n))
    x=[int(rank[cm[u,1]]>rank[cm[u,0]]) for u in range(n)]
    assert all(not(x[u]==a and x[v]==b) for u,a,v,b in constraints)
    return x

def word(k,j,L,a,b):
    """At hub k fix first edge a; if j!=None, fix last b at hub j."""
    if L==1:return [a]
    states={(None,a):[a]}
    for i in range(1,L):
        new={}
        for (z,w),s in states.items():
            for c in C:
                if c==z or (i==1 and not marker(k,a,c)):continue
                if j is not None and i==L-1 and (c!=b or not marker(j,b,w)):continue
                new[w,c]=s+[c]
        states=new
    assert states,(k,j,L,a,b)
    return next(iter(states.values()))

def construct(n,direct,paths,S=None,k=None):
    if S is None:S=support(n,paths)
    if S is None:return None
    deg=[0]*n; ports=[[] for _ in range(n)];H=nx.Graph();H.add_nodes_from(range(n))
    for u,v in direct:deg[u]+=1;deg[v]+=1
    for i,(u,v,L) in enumerate(paths):
        deg[u]+=1
        if v is not None:deg[v]+=1
        if i in S:
            assert L>=2;ports[u].append((i,0))
            if v is not None:
                ports[v].append((i,1))
                if u!=v:H.add_edge(u,v)
        elif v is not None:assert L!=3
    for u,v in direct:
        if abs(deg[u]-deg[v])!=1:H.add_edge(u,v)
    assert all(len(p)==2 for p in ports)
    if k is None:k=coloring(H)
    assert all(k[u]!=k[v] for u,v in H.edges)
    def pc(u,p,bit):return pair(k[u])[bit^ports[u].index(p)]
    constraints=[]
    for i,(u,v,L) in enumerate(paths):
        if i not in S or v is None or L>=4:continue
        for a,b in product((0,1),repeat=2):
            p,q=pc(u,(i,0),a),pc(v,(i,1),b)
            if not (rel2(k[u],k[v],p,q) if L==2 else p!=q):constraints.append((u,a,v,b))
    bits=sat(n,constraints);edges=[(u,v,2) for u,v in direct];nv=n
    for i,(u,v,L) in enumerate(paths):
        a=pc(u,(i,0),bits[u]) if i in S else 2
        b=pc(v,(i,1),bits[v]) if i in S and v is not None else 2
        w=word(k[u],None if v is None else k[v],L,a,b)
        cur=u
        for h,c in enumerate(w):
            if h==L-1 and v is not None:nxt=v
            else:nxt=nv;nv+=1
            edges.append((cur,nxt,c));cur=nxt
    sums=[[0,0,0] for _ in range(nv)]
    assert len({tuple(sorted((u,v))) for u,v,c in edges})==len(edges)
    for u,v,c in edges:sums[u][c]+=1;sums[v][c]+=1
    assert all(any(abs(a-b)==1 for a,b in zip(sums[u],sums[v])) for u,v,c in edges)
    return edges

def test():
    local=0
    for k,j in product(C,repeat=2):
        for a,b in product(pair(k),pair(j)):
            if rel2(k,j,a,b):assert marker(k,a,b) and marker(j,a,b)
            if a!=b:assert any(marker(k,a,c) and marker(j,b,c) for c in C)
            if k!=j:assert rel2(k,j,(k+1)%3,(j+2)%3)
            for L in range(4,21):word(k,j,L,a,b);local+=1
    # Old support hypotheses both fail: three degree-4 hubs form a direct
    # triangle and a selected odd length-two triangle with fresh interiors.
    D=[(0,1),(1,2),(2,0)];P=[(u,v,2) for u,v in D]
    assert len(construct(3,D,P))==9
    rng=Random(5414);checks=0;good=0;ec=0
    for _ in range(1500):
        n=rng.randrange(1,7);poss=list(combinations(range(n),2))
        P=[]
        for i in range(rng.randrange(0,11)):
            u=rng.randrange(n);v=rng.choice([None,*range(n)]);L=rng.randrange(1 if v is None else 3 if u==v else 2,7);P.append((u,v,L))
        a=support(n,P);b=brute_support(n,P);assert (a is None)==(b is None);checks+=1
        if a is not None:
            # arbitrary 3-colorable augmented skeleton; add only cross-type direct edges.
            H=nx.Graph();H.add_nodes_from(range(n));H.add_edges_from((u,v) for i,(u,v,L) in enumerate(P) if i in a and v is not None and u!=v)
            k=coloring(H);D=[(u,v) for u,v in poss if k[u]!=k[v] and rng.random()<.5];e=construct(n,D,P,a,k);good+=1;ec+=len(e)
    for _ in range(200):
        n=rng.randrange(2,31);T=[(0,1)]
        for u in range(2,n):
            a,b=rng.choice(T);T.extend(((u,a),(u,b)))
        D=[e for e in T if rng.random()<.65];P=[]
        for u,v in T:
            for _ in range(rng.randrange(3)):
                P.append((u,v,rng.choice((2,4,5,6))))
        # Reserve two private arms at every hub; random mandatory L3 paths
        # can consume at most two ports at each hub.
        for u in range(n):P.extend(((u,None,rng.randrange(2,7)),(u,None,rng.randrange(2,7))))
        d=[0]*n
        for u,v in T:
            if d[u]<2 and d[v]<2 and rng.random()<.5:P.append((u,v,3));d[u]+=1;d[v]+=1
        for u in range(n):
            if rng.random()<.3:P.append((u,u,rng.randrange(4,7)))
            if rng.random()<.4:P.append((u,None,1))
        S=support(n,P);assert S is not None;e=construct(n,D,P,S);good+=1;ec+=len(e)
    print(f'PASS local words {local}, matching vs brute {checks}, literal networks {good+1}, edges {ec+9}')
if __name__=='__main__':test()
