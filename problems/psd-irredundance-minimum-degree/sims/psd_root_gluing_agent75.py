"""Literal bitset fort / rank formula diagnostic for one-point gluing."""
import itertools as it
import networkx as nx
from collections import Counter
from psd_endpoint_contraction_agent75 import model, components

def mask_neighbors(g):
    return [sum(1<<j for j in g[i]) for i in range(len(g))]

def comps(N,W):
    while W:
        C=W&-W; F=C
        while F:
            x=F&-F; F-=x; Q=N[x.bit_length()-1]&W&~C; F|=Q; C|=Q
        yield C
        W&=~C

def fort(N,W):
    outside=((1<<len(N))-1)^W
    for C in comps(N,W):
        Z=outside
        while Z:
            x=Z&-Z; Z-=x; Q=N[x.bit_length()-1]&C
            if Q and not Q&(Q-1):
                return False
    return True

def root_data(g,u,rk,cyc):
    V=set(g); r=lambda S:rk[frozenset(S)]
    U={x for x in V if r({u,x})==1}; J=V-U; B=set(g[u])&J; H=J-B
    if not J or r(H)!=r(V)-1:
        return None
    if len(components(V,lambda S:r(set(S)|{u})-1))!=1:
        return None
    order=sorted(U)+sorted(J); ren={v:i for i,v in enumerate(order)}
    h=nx.relabel_nodes(g,ren,copy=True); p=len(U); m=len(J)
    proj=[]; sp=[]; bad=False; connector=False
    for W in range(1<<m):
        S={order[p+i] for i in range(m) if W>>i&1}
        a=r(S); b=r(S|{u})-1
        proj.append(b); sp.append(a-b)
        if not S or sp[-1]:
            continue
        if any(not C&B for C in nx.connected_components(g.subgraph(S))):
            continue
        if any(len(set(g[z])&S)==1 for z in H-S):
            continue
        if cyc[frozenset(S)]==S:
            connector=True
        else:
            bad=True
    # Confirm literal parallel-twin inflation in every eligible root.
    inf=h.copy(); inf.add_edges_from((len(h),v) for v in set(h[0])|{0})
    N=mask_neighbors(inf); R=[]
    for W in range(1<<len(inf)):
        w=W>>p & ((1<<m)-1); root=bool(W&((1<<p)-1) or W>>len(h)&1)
        R.append(proj[w]+bool(root or sp[w]))
    exact=all(fort(N,W)==all(R[W^(1<<i)]==R[W] for i in range(len(N)) if W>>i&1)
              for W in range(1<<len(N)))
    assert exact==(not bad)
    return dict(g=h,p=p,m=m,B={ren[x] for x in B},proj=proj,sp=sp,bad=bad,connector=connector)

def glue(a,b):
    p=a['p']; assert p==b['p']; m=a['m']; n=b['m']
    g=a['g'].copy(); shift={i:i if i<p else i+m for i in b['g']}
    g.add_edges_from((shift[x],shift[y]) for x,y in b['g'].edges())
    g.add_edges_from(it.product(a['B'],[shift[x] for x in b['B']]))
    N=mask_neighbors(g); R=[]
    for W in range(1<<len(g)):
        A=(W>>p)&((1<<m)-1); B=W>>(p+m)
        q=bool(W&((1<<p)-1) or a['sp'][A] or b['sp'][B])
        R.append(a['proj'][A]+b['proj'][B]+q)
    expected=not (a['bad'] or b['bad'] or (a['connector'] and b['connector'])
                  or (a['connector'] and len(b['B'])>1)
                  or (b['connector'] and len(a['B'])>1))
    extra=[]
    for W in range(1<<len(g)):
        cyc=all(R[W^(1<<i)]==R[W] for i in range(len(g)) if W>>i&1)
        f=fort(N,W)
        assert not cyc or f
        if f and not cyc:
            extra.append(W)
    assert expected==(not extra),(a,b,extra)
    return expected,g

def main():
    C=Counter(); roots=[]; seen=set()
    for g in nx.graph_atlas_g():
        if len(g)<2 or not nx.is_connected(g):
            continue
        rk,cyc=model(g)
        if rk is None:
            continue
        for u in g:
            h=g.copy(); nx.set_node_attributes(h,{v:str(int(v==u)) for v in h},'root')
            key=nx.weisfeiler_lehman_graph_hash(h,node_attr='root')
            if key in seen:
                continue
            seen.add(key)
            z=root_data(g,u,rk,cyc)
            if z is None:
                continue
            roots.append(z); C['roots']+=1
            C['inflation_negative']+=z['bad']; C['connectors']+=z['connector']
    for i,a in enumerate(roots):
        candidates=[b for b in roots[i:] if a['p']==b['p'] and a['p']+a['m']+b['m']<=8]
        small=[b for b in roots if a['p']==b['p'] and a['p']+a['m']+b['m']>8 and b['m']<=3][:2]
        for b in candidates+small:
            expected,g=glue(a,b)
            C['glues']+=1; C['positive']+=expected; C['negative']+=not expected
            if C['glues']%67==0:
                r,c=model(g)
                assert (r is not None)==expected
                C['full_models']+=1
    print(dict(C),'PASS')

if __name__=='__main__':
    main()
