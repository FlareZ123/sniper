"""Finite cut profiles and witness construction for the unrestricted 3-edge-connected theorem.
Finite check: standard library. Witness construction: networkx, deterministic seed.
"""
from itertools import product, combinations
from collections import Counter
from functools import lru_cache
import random

SECTORS = [
    [0,0], [0,0,1], [0,0,1,1], [0,0,2,1,1], [0,0,2,1,1,1],
    [0,0,2,2,1,1,1], [0,0,0,2,2,1,1,1], [0,0,0,2,2,1,1,1,1],
    [0,0,0,0,2,2,1,1,1,1], [0,0,0,0,0,2,1,1,1,1,1],
    [0,0,0,0,0,2,1,1,1,1,1,1]]

def sector(h,k):
    return SECTORS[h-1][k] if h<=11 else int(2*k>h)

def D(h,c,p,a,z):
    return c*(h-p) + a*max(h-z,0) + p*max(h-a-c,1-c) + (z-p)*max(h-a,0)

@lru_cache(None)
def lower(h,c,p,f,sec):
    # Independently enumerate the entire affine breakpoint domain plus one point
    # beyond the last breakpoint. The proof shows the tail slope is nonnegative.
    if sec==2:
        val=min(D(h,c,p,a,p+f) for a in range(h+2))
        assert val==min(D(h,c,p,a,p+f) for a in [0,h-1,h])
    else:
        val=min(D(h,c,p,f,z) for z in range(p,max(p,h)+2))
        assert val==min(D(h,c,p,f,z) for z in [p,max(p,h)])
    return val

def splits(n):
    return [(x,y) for x in range(n+1) for y in range(n-x+1)]

def finite_check():
    counts=Counter(); minima=[10**9]*4; special=[]
    for h in range(1,12):
        for k in range(h+1):
            sec=sector(h,k); high=h-k if sec==1 else k
            for (cx,cy),(hx,hy),(lx,ly) in product([(0,0),(1,0),(0,1)],splits(high),splits(h-high)):
                cpin = (2*(cx-cy)+2*(hx-hy)-2*(lx-ly)) if sec==2 else (4 if sec==1 else 0)*(cx-cy)-4*(hx-hy)
                if cpin>=-3: continue
                for fx,fy in splits((-4-cpin)//2):
                    e=cx*(hy+ly)+cy*(hx+lx)
                    dd=lower(h,cx,hx+lx,fx,sec)+lower(h,cy,hy+ly,fy,sec)
                    C=cpin+2*(fx+fy)
                    q3=max(dd,2*e+3)+4*e+3*C
                    q4=max(dd,2*e+4)+2*e+2*C
                    assert q3>-15
                    if q4<=-8:
                        prof=(h,k,sec,cx,cy,hx,hy,lx,ly,fx,fy,q4)
                        assert prof==(3,2,1,0,1,1,0,0,0,0,0,-8),prof
                        special.append(prof)
                    counts['proper']+=1
                    minima[0]=min(minima[0],q3); minima[1]=min(minima[1],q4)
                    full = cx+cy==1 and hx+hy==high and lx+ly==h-high and (sec==2 or fx+fy>=h-1)
                    if full:
                        q3f=max(dd,2*e)+4*e+3*C
                        assert q3f>-18
                        counts['full with odd']+=1; minima[2]=min(minima[2],q3f)
                        if h%2==0 and h>=4:
                            q4f=max(dd,2*e)+2*e+2*C
                            assert q4f>-8
                            counts['full no odd']+=1; minima[3]=min(minima[3],q4f)
    assert len(special)==1
    print('finite profiles PASS',dict(counts),'minima',minima,'special',special,flush=True)
    print('zero-cost minimizations',lower.cache_info(),flush=True)

def factor(G,g,f):
    import networkx as nx
    K=nx.Graph()
    for u,v in G.edges():
        K.add_edge(('i',u,v),('i',v,u))
    for v in G:
        I=[('i',v,u) for u in G[v]]
        M=[('m',v,j) for j in range(G.degree(v)-f[v])]
        O=[('o',v,j) for j in range(f[v]-g[v])]
        K.add_nodes_from(M+O)
        K.add_edges_from(product(I,M+O)); K.add_edges_from(combinations(O,2))
    M=nx.max_weight_matching(K,maxcardinality=True)
    assert 2*len(M)==len(K)
    red={tuple(sorted((a[1],b[1]))) for a,b in M if a[0]==b[0]=='i'}
    r=Counter(v for e in red for v in e)
    assert all(g[v]<=r[v]<=f[v] and (r[v]-g[v])%2==0 for v in G)
    return red

def data(G):
    import networkx as nx
    H=nx.Graph(); H.add_nodes_from(G); H.add_edges_from((u,v) for u,v in G.edges() if G.degree(u)%2==G.degree(v)%2)
    if not nx.is_bipartite(H):return None
    c=nx.bipartite.color(H)
    comps=list(nx.connected_components(H))
    if any(len(C)%2 for C in comps) or sum(c.values())%2 or sum(G.degree(u)//2 for u in G)%2==0:return None
    return H,c,comps

def construct(G, dat=None, v=None):
    import networkx as nx
    if dat is None:dat=data(G)
    H,c,comps=dat
    if v is None:
        K=next(C for C in comps if G.degree(next(iter(C)))%2==0)
        v=min(K,key=lambda u:H.degree(u))
    K=nx.node_connected_component(H,v)
    h=H.degree(v); assert h==min(H.degree(u) for u in K) and G.degree(v)%2==0
    k=sum(G.degree(w)%4==G.degree(v)%4 for w in H[v]); sec=sector(h,k)
    target=0 if sec==2 else 1
    if c[v]!=target:
        for u in K:c[u]^=1
    assert sum(c.values())%2==0
    c[v]^=1
    g={};f={}
    for u in G:
        d=G.degree(u)
        if u==v: spins=[0,4,2][sec:sec+1]
        elif u in H[v]:
            same=d%4==G.degree(v)%4
            spins=[([4,0, -2] if same else [0,4,2])[sec]]
        elif d%2==0:spins=[-2,2] if c[u] else [0]
        else:spins=[-3,1] if c[u] else [-1,3]
        assert all((d+s)%2==0 and -d<=s<=d for s in spins)
        rs=[(d+s)//2 for s in spins]; g[u]=min(rs);f[u]=max(rs)
    assert sum(g.values())%2==0
    red=factor(G,g,f); r=Counter(u for e in red for u in e)
    W={u:(G.degree(u)+2*r[u])%8 for u in G}
    assert all(W[u]!=W[w] for u,w in G.edges())
    return h,k,sec,len(red)

def cross_parity(G,A,B,rng,prob):
    row=[G.degree(u)%2 for u in A]; col=[1-G.degree(v)%2 for v in B]
    for i,u in enumerate(A[:-1]):
        parity=0
        for v in B[:-1]:
            if rng.random()<prob:G.add_edge(u,v);parity^=1
        if parity!=row[i]:G.add_edge(u,B[-1])
    for j,v in enumerate(B[:-1]):
        if sum(G.has_edge(u,v) for u in A[:-1])%2!=col[j]:G.add_edge(A[-1],v)
    if sum(G.has_edge(A[-1],v) for v in B[:-1])%2!=row[-1]:G.add_edge(A[-1],B[-1])
    assert all(G.degree(u)%2==0 for u in A) and all(G.degree(u)%2==1 for u in B)

def gen(h,rng,mixed=True):
    import networkx as nx
    # Ensure h minimum in the even component by choosing complete bipartite shores
    # and optionally removing edges while retaining the designated minimum h.
    a=h+rng.randrange(0,3); b=h+rng.randrange(0,3)
    if (a+b)%2:a+=1
    G=nx.complete_bipartite_graph(a,b)
    if min(a,b)>h:
        u=0 if b<=a else a
        vs=list(G[u]); rng.shuffle(vs)
        G.remove_edges_from((u,w) for w in vs[h:])
    assert min(dict(G.degree()).values())==h
    E=list(G.edges());rng.shuffle(E)
    for u,v in E:
        if G.degree(u)>h and G.degree(v)>h and rng.random()<.30:G.remove_edge(u,v)
    if not nx.is_connected(G):return None
    if mixed:
        a2=rng.randrange(2,7); b2=rng.randrange(2,7)
        if (a2+b2)%2:a2+=1
        K=nx.complete_bipartite_graph(a2,b2)
        E2=list(K.edges());rng.shuffle(E2)
        for u,v in E2:
            if K.degree(u)>1 and K.degree(v)>1 and rng.random()<.25:K.remove_edge(u,v)
        if not nx.is_connected(K):return None
        G=nx.disjoint_union(G,K)
        cross_parity(G,list(range(a+b)),list(range(a+b,a+b+a2+b2)),rng,rng.uniform(.25,.85))
    elif any(G.degree(u)%2 for u in G):return None
    return G

def witness_check():
    import networkx as nx
    rng=random.Random(360411236); ct=Counter();n=0;bad3=0
    for h in range(1,16):
        found=0
        for _ in range(400):
            G=gen(h,rng)
            if G is None:continue
            dat=data(G)
            if dat is None or min(dict(G.degree()).values())<3 or nx.edge_connectivity(G)<3:continue
            H,c,comps=dat
            vs=[v for v in G if G.degree(v)%2==0 and H.degree(v)==h]
            if not vs:continue
            # Prefer previously untested sectors and the exceptional h=3,k=2 case.
            key=lambda v:(sum(G.degree(w)%4==G.degree(v)%4 for w in H[v]))
            v=min(vs,key=lambda v:ct[(h,key(v),sector(h,key(v)))])
            hh,k,sec,nred=construct(G,dat,v);assert hh==h
            ct[(h,k,sec)]+=1;found+=1;n+=1;bad3+=(h,k)==(3,2)
            if found>=6:break
        print('constructed h',h,'count',found,flush=True)
    # All-even literal parity-bad cases: even K4,6 has 24 edges even, so use
    # connected even-degree bipartite graphs obtained from even complete shores
    # by toggling a 4/6-cycle; removing a 4-cycle preserves |E| parity; odd |E|
    # impossible when all degrees even and bipartite. Thus the parity-bad case
    # with only even degrees cannot occur! The analytic proof allows it anyway.
    print('literal PASS',n,'distinct profiles',len(ct),'special',bad3,'sectors',sorted(set(s for _,_,s in ct)),flush=True)
    print(sorted(ct.items()),flush=True)

if __name__=='__main__':
    finite_check(); witness_check()
