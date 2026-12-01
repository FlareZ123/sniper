"""Independent atlas partition/forced-cut regression and exact local-block examples."""
from itertools import combinations
from collections import Counter
import networkx as nx

def is_cactus(G):
    return all(len(B)==1 or len(B)==len({v for e in B for v in e}) for B in nx.biconnected_component_edges(G))

def partitions(n):
    if n==0:
        yield (); return
    def rec(a,m):
        if len(a)==n:
            yield tuple(a); return
        for c in range(m+2): yield from rec(a+[c],max(m,c))
    yield from rec([0],0)

def atlas():
    counts=Counter(); cases=0
    for G in nx.graph_atlas_g():
        if not is_cactus(G): continue
        E=list(G.edges()); n=len(G); m=len(E)
        inc=[sum(1<<j for j,(u,v) in enumerate(E) if u==w or v==w) for w in range(n)]
        deg=[a.bit_count() for a in inc]
        P=[]
        for p in partitions(n):
            x=sum(1<<j for j,(u,v) in enumerate(E) if p[u]!=p[v])
            P.append((len(set(p)),x))
        P.sort(reverse=True)
        C=[]
        for T in range(1<<m):
            H=G.copy()
            H.remove_edges_from([e for j,e in enumerate(E) if T>>j&1])
            C.append((nx.number_connected_components(H),T))
        C.sort(reverse=True)
        vals={}
        for k in range(min(m,3)+1):
            for ds in combinations(range(m),k):
                D=sum(1<<i for i in ds); d=[(a&D).bit_count() for a in inc]
                b=[(x-y)//2 for x,y in zip(deg,d)]
                c=[(x+y)//2 for x,y in zip(deg,d)]
                v=next(x for x,p in P if all((p&a&~D).bit_count()<=z for a,z in zip(inc,b)))
                w=next(x for x,T in C if T&D==D and all((T&a).bit_count()<=z for a,z in zip(inc,c)))
                assert v==w,(G.edges(),ds,v,w)
                vals[ds]=v; cases+=1
        counts['cacti']+=1
        if m:
            counts['stability '+str(min((len(ds) for ds,v in vals.items() if v!=vals[()]),default=4))]+=1
    print('atlas',dict(counts),'deletion checks',cases,flush=True)
    assert counts=={'cacti':221,'stability 1':173,'stability 2':35,'stability 3':5} and cases==8418

def data(G):
    edges=list(G.edges()); idx={frozenset(e):i for i,e in enumerate(edges)}
    Bs=[tuple(idx[frozenset(e)] for e in B) for B in nx.biconnected_component_edges(G)]
    V=[set(v for i in B for v in edges[i]) for B in Bs]
    inc={v:[i for i,W in enumerate(V) if v in W] for v in G}; order=[]
    def dfs(v,p):
        children=[]
        for i in inc[v]:
            if i==p: continue
            for w in V[i]-{v}: dfs(w,i)
            order.append((1,i,v)); children.append(i)
        order.append((0,v,children))
    dfs(next(iter(G)),None)
    return edges,Bs,V,order,dict(G.degree())

def mcs(d,D=()):
    E,Bs,V,order,deg=d; D=set(D); b=deg.copy()
    for i in D:
        u,v=E[i]; b[u]-=1; b[v]-=1
    b={v:t//2 for v,t in b.items()}; A={}; C={}; inf=-10**9
    for typ,i,par in order:
        if typ==0:
            v=i; arr=[0]+[inf]*b[v]
            for j in par:
                nxt=[inf]*len(arr)
                for t,x in enumerate(arr):
                    for u,y in enumerate(C[j]):
                        if t+u<len(arr): nxt[t+u]=max(nxt[t+u],x+y)
                arr=nxt
            A[v]=[max(arr[:b[v]-t+1]) if t<=b[v] else inf for t in range(3)]
        else:
            B=Bs[i]; v=par; W=V[i]; D0=[e for e in B if e in D]
            K=[e for e in B if e not in D]; arr=[inf]*3
            for bits in range(1<<len(K)):
                S=[e for k,e in enumerate(K) if bits>>k&1]
                cnt=Counter(w for e in S for w in E[e]); num=len(S)+len(D0)
                val=(num if len(B)==1 else max(0,num-1))+sum(A[w][cnt[w]] for w in W-{v})
                arr[cnt[v]]=max(arr[cnt[v]],val)
            C[i]=arr
    return 1+A[order[-1][1]][0]

def es(G):
    d=data(G); base=mcs(d)
    for h in (1,2):
        for D in combinations(range(len(d[0])),h):
            if mcs(d,D)!=base: return h
    return 3 # upper bound es<=3 for nonempty cacti

def add_cycle(G,v,L):
    W=[v]+list(range(len(G),len(G)+L-1))
    G.add_edges_from(zip(W,W[1:]+W[:1]))
    return W

def neutral(G,v,L,t):
    W=add_cycle(G,v,L)
    for w in W[1:]:
        for _ in range(t): add_cycle(G,w,3)
    return W

def make(k,L,t):
    G=nx.Graph(); G.add_node(0)
    for _ in range(k): neutral(G,0,L,t)
    return G

def ext(H):
    G=H.copy()
    for v,d in H.degree():
        for _ in range((d+1)//2+4): neutral(G,v,3,3)
    return G

def triple_witness(G):
    d=data(G); base=mcs(d)
    for B in d[1]:
        if len(B)==3:
            W={v for i in B for v in d[0][i]}
            if sum(G.degree(v)==2 for v in W)==2:
                if mcs(d,B)>base: return
    raise AssertionError('no increasing triple')

def main():
    atlas()
    for k,L,t in [(1,3,1),(1,5,3),(2,3,3),(3,4,3),(4,3,1),(4,3,3),(4,5,3),(5,3,3)]:
        G=make(k,L,t); got=es(G); want=1 if k==1 else 2 if k<4 or t==1 else 3
        assert got==want,(k,L,t,got,want)
        if got==3: triple_witness(G)
        print('bouquet',k,L,t,len(G),got,flush=True)
    G=nx.cycle_graph(4)
    for v in (1,3,5): add_cycle(G,v,4)
    for v in (0,4):
        for _ in range(4): add_cycle(G,v,3)
    assert es(G)==3
    triple_witness(G)
    print('square skeleton with triangle bundles PASS',len(G),flush=True)
    for H in [nx.path_graph(2),nx.path_graph(3),nx.cycle_graph(4)]:
        G=ext(H); d=data(G); v=mcs(d); z=sum((x+1)//2+4 for _,x in H.degree())
        assert v==len(H)+4*z and es(G)==3
        triple_witness(G)
        print('core',list(H.edges()),'size',len(G),'M',v,'PASS all 1/2 deletions',flush=True)
if __name__=='__main__': main()
