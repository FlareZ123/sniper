#!/usr/bin/env python3
"""Constructive square-covered (1,2)-domination proof replay.
Uses networkx; all verification is integer/combinatorial. No -O."""
import itertools as it
import random
import networkx as nx

def templates():
    sq=nx.cycle_graph(4)
    k=nx.complete_bipartite_graph(2,3)
    cube=nx.convert_node_labels_to_integers(nx.hypercube_graph(3))
    q=nx.convert_node_labels_to_integers(cube.subgraph(range(1,8)))
    ce=cube.copy();ce.remove_edge(0,1)
    b=nx.complete_bipartite_graph(3,3);b.remove_edge(0,3)
    d=nx.convert_node_labels_to_integers(nx.grid_2d_graph(2,3))
    return {'S':sq,'K':k,'Q':q,'B':b,'C':ce,'L':d,'K33':nx.complete_bipartite_graph(3,3),'Cube':cube}

B=templates()
def local_table(H):
    V=sorted(H);P=tuple(v for v in V if H.degree(v)==2);A=[sum(1<<w for w in H[v]) for v in V];tab={}
    for t in range(1<<len(H)):
        p=sum((t>>v&1)<<i for i,v in enumerate(P))
        for e in range(1<<len(P)):
            if all((t&A[v]).bit_count()+(e>>P.index(v)&1 if v in P else 0)<=1+(t>>v&1) for v in V):
                if (p,e) not in tab or tab[p,e].bit_count()<t.bit_count():tab[p,e]=t
    return P,tab
TABLES={k:local_table(H) for k,H in B.items()}
def check_local():
    P,T=TABLES['Q']
    for e in range(8):
      if e.bit_count()<=1:assert T[0,e].bit_count()>=2
      for p in (3,5,6):assert T[p,e].bit_count()>=3
    for k,target in [('B',2),('C',3),('L',2)]:
        P,T=TABLES[k]
        for e in range(1<<len(P)):
            assert any(p&~e==0 and ex==e and t.bit_count()>=target for (p,ex),t in T.items())
    P,T=TABLES['B'];assert max(t.bit_count() for t in T.values())==2
    for k in ('K33','Cube'):
        assert TABLES[k][1][0,0].bit_count()*3>=len(B[k])
def matching(H):return nx.max_weight_matching(H,maxcardinality=True)
def prioritized_matching(H,R):
    """Maximum matching missing as few I=V-R vertices as possible via GE."""
    nu=len(matching(H));D={v for v in H if len(matching(H.subgraph(set(H)-{v})))==nu}
    A=set(w for v in D for w in H[v])-D;C=set(H)-D-A
    comps=list(nx.connected_components(H.subgraph(D)));ci={v:i for i,S in enumerate(comps)for v in S}
    F=nx.Graph();F.add_nodes_from(('A',a)for a in A);F.add_nodes_from(('D',i)for i in range(len(comps)))
    J={i for i,S in enumerate(comps)if not S&R}
    for a in A:
        for v in H[a]:
            if v in D:F.add_edge(('A',a),('D',ci[v]),weight=int(ci[v] in J))
    M=nx.max_weight_matching(F,maxcardinality=True);assert len(M)==len(A)
    matchedD={};out=set(matching(H.subgraph(C)))
    for (x,a),(y,i) in M:
        if x=='D':a,i=i,a
        v=next(v for v in H[a]if ci.get(v)==i);out.add((a,v));matchedD[i]=v
    for i,S in enumerate(comps):
        v=matchedD.get(i,next(iter(S&R or S)))
        M=matching(H.subgraph(S-{v}));assert len(M)*2==len(S)-1;out.update(M)
    assert len(out)==nu
    return out
def construct(G,blocks):
    ports={};groups={};pv={};P=set();Q=set();N=set();bid={};T=set();internal=set()
    for b,(k,V) in enumerate(blocks):
        assert len(V)==len(B[k]);assert all(G.has_edge(V[x],V[y])for x,y in B[k].edges())
        for v in V:assert v not in bid;bid[v]=b
        internal.update(frozenset((V[x],V[y]))for x,y in B[k].edges())
        ps=TABLES[k][0];ports[b]=[V[v]for v in ps]
        if k=='S':
            for i,ls in enumerate(((0,2),(1,3))):
                g=(b,i);P.add(g);groups[g]=[V[v]for v in ls]
        elif k in ('K','Q'):
            g=(b,0);(P if k=='K' else Q).add(g);groups[g]=ports[b]
            if k=='K':T.add(V[0])
        else:N.add(b)
    assert set(bid)==set(G)
    for g,ls in groups.items():
        for v in ls:pv[v]=g
    ext={}
    for u,v in G.edges():
        if frozenset((u,v)) not in internal:
            assert u not in ext and v not in ext
            ext[u]=v;ext[v]=u
    assert set(ext)=={v for ps in ports.values()for v in ps}
    def dest(v):return pv.get(ext[v])
    def free(v):return dest(v) not in P
    U=set();good=set();chosen={}
    for g in sorted(Q):
        ps=groups[g];F=[v for v in ps if free(v)]
        X={}
        for v in ps:
            a=dest(v)
            if a in P-U:X[a]=v
        if len(F)+len(X)>=2:
            sel=F[:2];need=2-len(sel);sel+=list(X.values())[:need]
            good.add(g);chosen[g]=sel
            for v in sel:
                a=dest(v)
                if a in P:assert a not in U;U.add(a);T.add(ext[v])
    for g in Q-good:
        assert sum(free(v)for v in groups[g])+len({dest(v)for v in groups[g]if dest(v) in P-U})<2
    R={g for g in P-U if any(free(v)for v in groups[g])};I=(P-U)-R
    H=nx.Graph();H.add_nodes_from(P-U)
    for a in P-U:
        for v in groups[a]:
            b=dest(v)
            if b in P-U:H.add_edge(a,b)
    M=prioritized_matching(H,R);covered=set()
    for a,b in M:
        v=next(v for v in groups[a]if dest(v)==b);T.update((v,ext[v]));covered.update((a,b))
    for a in R-covered:T.add(next(v for v in groups[a]if free(v)))
    for g in good:T.update(chosen[g])
    pbits={v:int(v in T)for v in ext}
    for b in sorted(N):
        k,V=blocks[b];P0,tab=TABLES[k];ps=ports[b]
        e=sum((0 if bid[ext[v]] in N else pbits[ext[v]])<<i for i,v in enumerate(ps))
        opts=[t for (p,ee),t in tab.items()if ee==e and p&~e==0]
        t=max(opts,key=int.bit_count);T.update(V[v]for v in range(len(V))if t>>v&1)
        assert t.bit_count()*3>=len(V)
    for g in Q:
        b=g[0];k,V=blocks[b];ps=ports[b];P0,tab=TABLES[k]
        e=sum(int(ext[v]in T)<<i for i,v in enumerate(ps));p=sum(int(v in T)<<i for i,v in enumerate(ps))
        assert (g in good and p.bit_count()==2) or (g not in good and p==0 and e.bit_count()<=1)
        t=tab[p,e];assert t.bit_count()>=2+int(g in good)
        T.update(V[v]for v in range(len(V))if t>>v&1)
    L=sum(dest(v)in I for a in U for v in groups[a]);bad=Q-good
    bU=sum(sum(dest(v)in U for v in groups[q])>=2 for q in bad);bR=len(bad)-bU
    assert 2*bU+L<=2*len(U) and bR<=len(R)
    assert len(I-covered)*3<=len(I)+L
    assert 3*(len(U)+len(covered|R)+len(good))>=2*len(P)+len(Q)
    assert all(sum(w in T for w in G[v])<=1+int(v in T)for v in G),(G.edges(),blocks,T)
    assert 3*len(T)>=len(G),(G.edges(),blocks,T)
    return T
def square_union(G):
    F=nx.Graph();F.add_nodes_from(G)
    for u in G:
        for v,w in it.combinations(G[u],2):
            for z in set(G[v])&set(G[w])-{u}:
                F.add_edges_from(((u,v),(v,z),(z,w),(w,u)))
    return F
def decompose(G):
    F=square_union(G);assert min(dict(F.degree()).values())>=2
    blocks=[]
    for S in nx.connected_components(F):
        H=F.subgraph(S);found=False
        for k in ('K','Q','B','C','K33','Cube','S','L'):
            if len(H)!=len(B[k]):continue
            gm=nx.algorithms.isomorphism.GraphMatcher(B[k],H)
            if gm.is_isomorphic():blocks.append((k,tuple(gm.mapping[i]for i in range(len(B[k])))));found=True;break
        if found:continue
        assert len(H)%2==0
        m=len(H)//2
        for twist in (None,False,True):
            K=nx.Graph();K.add_nodes_from(range(2*m))
            K.add_edges_from((i,m+i)for i in range(m));K.add_edges_from((i,i+1)for i in range(m-1));K.add_edges_from((m+i,m+i+1)for i in range(m-1))
            if twist is not None:K.add_edges_from(((0,2*m-1),(m-1,m)) if twist else ((0,m-1),(m,2*m-1)))
            gm=nx.algorithms.isomorphism.GraphMatcher(K,H)
            if not gm.is_isomorphic():continue
            M=gm.mapping;start=0
            if m%2:blocks.append(('L',tuple(M[i]for i in (0,1,2,m,m+1,m+2))));start=3
            for i in range(start,m,2):blocks.append(('S',tuple(M[j]for j in (i,i+1,m+i+1,m+i))))
            found=True;break
        assert found,('unclassified',list(H.edges()))
    return blocks
def random_blocks(rng,nblocks):
    while True:
        kinds=[rng.choice(('S','K','Q','B','C','L'))for _ in range(nblocks)]
        if sum(len(TABLES[k][0])for k in kinds)%2:continue
        G=nx.Graph();blocks=[];ps=[]
        for k in kinds:
            m=len(G);V=tuple(range(m,m+len(B[k])));G.add_nodes_from(V);G.add_edges_from((V[x],V[y])for x,y in B[k].edges());blocks.append((k,V));ps.extend(V[v]for v in TABLES[k][0])
        rng.shuffle(ps);E=list(zip(ps[::2],ps[1::2]));valid=True
        for u,v in E:
            if G.has_edge(u,v) or set(G[u])&set(G[v]):valid=False;break
        if not valid:continue
        G.add_edges_from(E);assert all(d==3 for _,d in G.degree())
        return G,blocks
if __name__=='__main__':
    check_local();print('PASS exact local Q7 and three neutral block tables',flush=True)
    rng=random.Random(582253)
    counts={}
    for rep in range(1000):
        G,bl=random_blocks(rng,rng.randrange(2,15));T=construct(G,bl)
        bl2=decompose(G);T2=construct(G,bl2)
        for k,V in bl2:counts[k]=counts.get(k,0)+1
    print('PASS 1000 seeded block mixtures, both supplied and recovered decomposition',counts,flush=True)
    num=0
    for n in range(6,25,2):
      for rep in range(1000):
        G=nx.random_regular_graph(3,n,seed=rng.randrange(1<<32))
        if any(nx.triangles(G).values()):continue
        if min(dict(square_union(G).degree()).values())<2:continue
        T=construct(G,decompose(G));num+=1
    print('PASS random triangle-free square-covered cubic graphs:',num,flush=True)
