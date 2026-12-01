from pathlib import Path
from runpy import run_path
from itertools import product
import networkx as nx
phase = run_path(str(Path(__file__).with_name("check-cycle-phase-agent39.py")))
construct,distances,mincovers,codes = (phase[k] for k in ("construct","distances","mincovers","codes"))

def incidence(n,C):
    H=nx.Graph();H.add_nodes_from(('v',i) for i in range(n));H.add_nodes_from(('c',j) for j in range(len(C)))
    for j,c in enumerate(C):
        for k,(i,b) in enumerate(c):
            H.add_edge(('v',i),('e',j,k));H.add_edge(('e',j,k),('c',j))
    return H

def connect_augment(n,C,exact):
    C=list(C)
    def connect(x,y):
        nonlocal n
        if x==y:return
        if exact:
            z=n;n+=1
            C.extend([((x,1),(x,0),(z,1)),((y,1),(y,0),(z,1))])
        else:C.append(((x,1),(x,0),(y,1)))
    H=incidence(n,C)
    comps=list(nx.connected_components(H));ports=[next(v[1] for v in comp if v[0]=='v') for comp in comps]
    for x,y in zip(ports,ports[1:]):connect(x,y)
    H=incidence(n,C);ok,emb=nx.check_planarity(H);assert ok
    original=list(C)
    for j,c in enumerate(original):
        order=list(emb.neighbors_cw_order(('c',j)))
        vs=[c[e[2]][0] for e in order]
        for x,y in zip(vs,vs[1:]):connect(x,y)
    H=incidence(n,C);ok,emb=nx.check_planarity(H);assert ok
    return n,C

def build_embedded(n,C,d,gap):
    H=incidence(n,C);ok,E=nx.check_planarity(H);assert ok
    C=list(C)+[((i,1),(i,0)) for i in range(n)]
    L=2*d+1;G=[]
    def v():G.append(set());return len(G)-1
    def e(a,b):G[a].add(b);G[b].add(a)
    cvs=[v() for c in C];cycs=[]
    for i in range(n):
        order=[(j,k) for _,j,k in E.neighbors_cw_order(('v',i))]+[(len(C)-n+i,0),(len(C)-n+i,1)]
        last=-gap;ports=[]
        for j,k in order:
            pos=last+gap;b=C[j][k][1]
            while pos%L!=1-b or pos%2:pos+=1
            ports.append((pos,j));last=pos
        size=max(2*L,((last+gap+2*L-1)//(2*L))*(2*L))
        cyc=[v() for _ in range(size)];cycs.append(cyc)
        for a,b in zip(cyc,cyc[1:]+cyc[:1]):e(a,b)
        for pos,j in ports:
            a=cyc[pos]
            for _ in range(d-1):b=v();e(a,b);a=b
            e(a,cvs[j])
    return G,cycs,C

def test():
    tests=[(2,[((0,1),(1,0))]),(3,[((0,1),(1,1),(2,1))]),(2,[])]
    total=0
    for n,C in tests:
        for exact in (False,True):
            N,F=connect_augment(n,C,exact)
            if N>8:continue
            valid=lambda bits,cl: (sum(bits[i]==b for i,b in cl)==1 if exact else any(bits[i]==b for i,b in cl))
            expected={bits for bits in product((0,1),repeat=n) if all(valid(bits,cl) for cl in C)}
            ext=[bits for bits in product((0,1),repeat=N) if all(valid(bits,cl) for cl in F)]
            assert {b[:n] for b in ext}==expected and len(ext)==len(expected)
            for d in (1,2,3):
                G,cycs,FC=build_embedded(N,F,d,9)
                H=nx.Graph();H.add_nodes_from(range(len(G)));H.add_edges_from((i,j) for i,a in enumerate(G) for j in a)
                assert nx.is_biconnected(H) and nx.is_bipartite(H) and nx.check_planarity(H)[0]
                assert max(dict(H.degree()).values())<=3 and min(dict(H.degree()).values())>=2
                expected_sets={frozenset(v for i,cyc in enumerate(cycs) for j,v in enumerate(cyc) if j%(2*d+1)==1-bits[i]) for bits in ext}
                if exact:
                    assert codes(G,d)==expected_sets
                else:
                    D=distances(G,2*d-1);V=set(range(len(G)));L=2*d+1
                    actual=set()
                    for phases in product(range(L),repeat=N):
                        S=frozenset(v for i,cyc in enumerate(cycs) for j,v in enumerate(cyc) if j%L==phases[i])
                        if set().union(*(set(v for v,k in D[s].items() if k<=d) for s in S))==V:actual.add(S)
                    assert actual==expected_sets
                print(n,N,len(F),exact,d,len(G),len(expected),flush=True);total+=1
    print(total,'biconnected cases passed')
if __name__=='__main__':test()
