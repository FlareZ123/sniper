#!/usr/bin/env python3
"""Direct integral Smith tests of the all-m K2,k and block attachment theorem.
Uses original monic F_m matrices, not the proof's module splitting.
"""
from collections import Counter, defaultdict
from itertools import product
import random, time, argparse
import networkx as nx
from cone_four_general import snf, add, elementary

def calc(G,m):
    G=nx.convert_node_labels_to_integers(G);n=len(G);d=m-1
    basis=defaultdict(list)
    for ex in product(range(d),repeat=n):
        for h in range(m):basis[sum(ex)+h].append((h,ex))
    loc={g:{s:i for i,s in enumerate(L)} for g,L in basis.items()};cols=defaultdict(list)
    def red(a):
        if a<d:return [(0,a,1)]
        if a==d:return [(d-i,i,-1) for i in range(d)]
        return []
    for u,v in G.edges():
        other=[i for i in range(n) if i not in (u,v)]
        for z in product(range(d),repeat=n-2):
            ex=[0]*n
            for i,k in zip(other,z):ex[i]=k
            for a in range(d):
                for h in range(m):
                    g=sum(z)+a+h+d
                    if g not in loc:continue
                    c={}
                    for k in range(m):
                        for hu,eu,cu in red(a+k):
                            for hv,ev,cv in red(d-k):
                                if h+hu+hv>=m:continue
                                ex[u]=eu;ex[v]=ev
                                add(c,loc[g][(h+hu+hv,tuple(ex))],cu*cv)
                    if c:cols[g].append(c)
    return {g:snf(len(L),cols[g]) for g,L in sorted(basis.items())}

# Sparse integer polynomials, with subtraction preserving negative entries.
def plus(*args):
    out={}
    for c,P in args:
        for i,v in P.items():add(out,i,c*v)
    return out

def mul(P,Q):
    out={}
    for i,x in P.items():
        for j,y in Q.items():add(out,i+j,x*y)
    return out

def power(P,n):
    out={0:1}
    for i in range(n):out=mul(out,P)
    return out

def polys(m):
    L={i:1 for i in range(m-3)};s={m-3:1};V=plus((1,L),(1,s));T={m-2:1};W=plus((1,V),(1,T))
    return L,s,V,T,W

def bundle(m,k):
    L,s,V,T,W=polys(m);D=plus((1,power(V,k)),(-1,power(L,k)))
    Q=plus((1,power(W,k)),(-1,mul({0:1,1:1},power(V,k))),(1,mul({1:1},power(L,k))))
    assert all(v>=0 for v in D.values()) and all(v>=0 for v in Q.values())
    return D,Q

def rooted(m,k,root_on_two_side):
    L,s,V,T,W=polys(m)
    if root_on_two_side:
        D,Q=bundle(m,k)
        F=plus((1,mul(power(L,k),W)),(1,D))
        G=mul({1:1},D);K=plus((1,mul(mul({1:1},V),D)),(1,Q))
    else:
        r=k-1;D,Q=bundle(m,r)
        F=plus((1,mul(power(L,r),power(V,2))),(1,mul(D,V)))
        G=plus((1,mul(mul({1:1},plus((2,L),(1,s))),D)),(1,Q))
        K=plus((1,mul(power(L,r),plus((2,mul(V,T)),(1,power(T,2))))),(1,mul(mul(s,{1:2,2:1}),D)))
    assert all(v>=0 for P in [F,G,K] for v in P.values())
    return F,G,K

def block_uv(H,m,prefer_two=True):
    if not H:return {0:1},{}
    L,s,V,T,W=polys(m)
    iso=next((v for v in H if H.degree(v)==0),None)
    if iso is not None:
        H0=H.copy();H0.remove_node(iso);U,Z=block_uv(H0,m,prefer_two)
        return mul(W,U),mul(W,Z)
    cuts=set(nx.articulation_points(H));B=next(S for S in nx.biconnected_components(H) if len(S&cuts)<=1)
    y=next(iter(B&cuts)) if B&cuts else (min(B) if prefer_two else max(B))
    Kb=H.subgraph(B)
    if len(B)==2:F,G,K=V,{},T
    else:
        color=nx.bipartite.color(Kb);C={v for v in B if color[v]==color[y]};O=B-C
        assert min(len(C),len(O))==2 and Kb.number_of_edges()==len(C)*len(O)
        k=max(len(C),len(O));F,G,K=rooted(m,k,len(C)==2)
    H0=H.copy();H0.remove_nodes_from(B-{y});U0,Z0=block_uv(H0,m,prefer_two)
    H0.remove_node(y);U1,Z1=block_uv(H0,m,prefer_two)
    return mul(F,U0),plus((1,mul(F,Z0)),(1,mul(G,plus((1,U0),(1,Z0)))),(1,mul(K,plus((1,U1),(1,Z1)))))

def check(H,m):
    U,Z=block_uv(H,m,True);assert (U,Z)==block_uv(H,m,False)
    free=plus((1,mul(U,{i:1 for i in range(m)})),(1,mul(Z,{i:1 for i in range(m-1)})))
    tor=mul(Z,{m-1:1});R=calc(H,m)
    for g,(f,ds,r) in R.items():
        assert f==free.get(g,0),(m,H.edges(),g,'free',f,free)
        assert ds==[m]*tor.get(g,0),(m,H.edges(),g,'torsion',ds,tor)
    assert not (set(free)|set(tor))-set(R)
    return len(R)

def attach(H,B,y,z):
    G=H.copy();maps={z:y};n=max(G.nodes,default=-1)+1
    for w in B:
        if w!=z:maps[w]=n;n+=1
    G.add_edges_from((maps[u],maps[v]) for u,v in B.edges());return G

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-states',type=int,default=20000);ap.add_argument('--max-m',type=int,default=8);args=ap.parse_args()
    t0=time.monotonic();cases=[]
    for k in range(1,7):cases.append(('K2,k',nx.complete_bipartite_graph(2,k)))
    for k in range(2,5):
        for root in [0,2]:cases.append(('leaf-at-root',attach(nx.complete_bipartite_graph(2,k),nx.path_graph(2),root,0)))
    cases += [('two-blocks',attach(nx.cycle_graph(4),nx.cycle_graph(4),0,0)),('two-blocks',attach(nx.complete_bipartite_graph(2,3),nx.cycle_graph(4),2,0))]
    # all atlas graphs through six vertices in the claimed block class
    for H in nx.graph_atlas_g():
        if len(H)>6:break
        ok=True
        for S in nx.biconnected_components(H):
            G=H.subgraph(S)
            if len(S)==2:continue
            if not nx.is_bipartite(G):ok=False;break
            color=nx.bipartite.color(G);a=sum(color.values());b=len(S)-a
            if min(a,b)!=2 or G.number_of_edges()!=a*b:ok=False;break
        if ok:cases.append(('atlas',H))
    totals=Counter()
    for m in range(3,args.max_m+1):
        for tag,H in cases:
            if m*(m-1)**len(H)>args.max_states:continue
            g=check(H,m);totals[tag]+=1;totals['grades']+=g;totals['cases']+=1
        print('m',m,dict(totals),'seconds',round(time.monotonic()-t0,2),flush=True)
    print('PASS',dict(totals),flush=True)
if __name__=='__main__':main()
