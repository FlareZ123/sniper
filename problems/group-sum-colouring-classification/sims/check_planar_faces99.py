#!/usr/bin/env python3
"""Independent diagnostic of the face-local cubic completion architecture.
Requires NetworkX. Does not verify inherited rational transfer identities.
Every input edge is stretched by a two-relay opposite-colour pair, with
optional pendant-tree branches. We assign stubs in the actual face walks,
then group them by a noncrossing pair/triple deletion procedure.
"""
import itertools
import random
from collections import defaultdict
import networkx as nx


def groups(word):
    """word = list of (boundary-position, sign, vertex)."""
    todo = list(word)
    out = []
    while todo:
        i = next((i for i in range(len(todo)-1)
                  if todo[i][1] != todo[i+1][1]), None)
        if i is not None:
            out.append(todo[i:i+2]); del todo[i:i+2]
        else:
            assert len(todo) % 3 == 0
            out.extend(todo[j:j+3] for j in range(0, len(todo), 3))
            break
    return out


def noncrossing(blocks):
    # Two distinct blocks cross iff two elements from each alternate on circle.
    for i, a in enumerate(blocks):
        for b in blocks[i+1:]:
            for x, y in itertools.combinations(sorted(t[0] for t in a), 2):
                inside = [x < t[0] < y for t in b]
                assert not (any(inside) and not all(inside))


def complete(G, rng, pendant):
    G = nx.convert_node_labels_to_integers(G)
    H = nx.Graph(); H.add_nodes_from(G)
    pairs = []
    for u,v in G.edges():
        x,y = len(H),len(H)+1
        H.add_edges_from([(u,x),(x,y)])
        pairs.append((x,y))
        if pendant and rng.randrange(3)==0:
            # Two additional relays keep the original parity. One gets a
            # one- or two-edge pendant path, as in the actual J relay.
            a,b = len(H),len(H)+1
            H.add_edges_from([(y,a),(a,b),(b,v)])
            t=len(H); H.add_edge(a,t)
            if rng.randrange(2): H.add_edge(t,len(H))
        else:
            H.add_edge(y,v)
    colour = nx.bipartite.color(H)
    sign = {v: 2*colour[v]-1 for v in H}
    planar, emb = nx.check_planarity(H)
    assert planar
    face_of = {}; faces=[]; seen=set(); slots=defaultdict(list)
    for u,v in emb.edges():
        if (u,v) in seen: continue
        face = emb.traverse_face(u,v,seen)
        f=len(faces); faces.append(face)
        for i,a in enumerate(face):
            b=face[(i+1)%len(face)]
            face_of[a,b]=f
            slots[a].append((f,i))
    assert len(face_of)==2*H.number_of_edges()
    assert len(faces)==2-len(H)+H.number_of_edges()
    # Each edge between x,y is in the interior of an original-edge corridor.
    # Its two incident faces are shared by both degree-two relays x,y.
    dual=nx.Graph(); dual.add_nodes_from(range(len(faces)))
    dual_pair={}
    for x,y in pairs:
        f,g=face_of[x,y],face_of[y,x]
        if f==g: continue
        dual.add_edge(f,g); dual_pair[frozenset((f,g))]=(x,y)
        assert {k for k,i in slots[x]}=={f,g}
        assert {k for k,i in slots[y]}=={f,g}
        assert sign[x]==-sign[y]
    assert nx.is_connected(dual)
    tree=nx.bfs_tree(dual,0)
    assign={}
    for v in H:
        assert 1 <= H.degree(v) <= 3
        for k in range(3-H.degree(v)):
            assign[v,k]=slots[v][0]
    for f,g in tree.edges():
        for v in dual_pair[frozenset((f,g))]:
            assign[v,0]=next(s for s in slots[v] if s[0]==f)
    balance=[0]*len(faces)
    for (v,k),(f,i) in assign.items(): balance[f]+=sign[v]
    assert sum(balance)%3==0
    for g in reversed(list(tree.nodes())[1:]):
        f=next(tree.predecessors(g)); residue=balance[g]%3
        if residue:
            delta=-1 if residue==1 else 1
            v=next(v for v in dual_pair[frozenset((f,g))] if sign[v]==delta)
            assert assign[v,0][0]==f
            assign[v,0]=next(s for s in slots[v] if s[0]==g)
            balance[g]+=delta; balance[f]-=delta
        assert balance[g]%3==0
    assert balance[0]%3==0
    words=defaultdict(list)
    for (v,k),(f,i) in assign.items(): words[f].append((3*i+k,sign[v],v))
    C=nx.MultiGraph(H)
    pair_count=triple_count=0
    for f,word in words.items():
        word.sort(); assert sum(t[1] for t in word)%3==0
        blocks=groups(word); noncrossing(blocks)
        assert sorted(t for b in blocks for t in b)==word
        for block in blocks:
            if len(block)==2:
                (_,s,u),(_,t,v)=block
                assert s==-t and u!=v
                C.add_edge(u,v); pair_count+=1
            else:
                assert len(block)==3 and len({t[1] for t in block})==1
                d=len(C); C.add_node(d)
                sign[d]=-block[0][1]
                for _,_,u in block: C.add_edge(u,d)
                triple_count+=1
    assert nx.is_connected(C)
    assert all(d==3 for _,d in C.degree())
    assert all(sign[u]==-sign[v] for u,v in C.edges())
    # Subdividing EVERY multiedge once gives a simple graph with equivalent
    # planarity. Do not rely on a library silently collapsing parallel edges.
    S=nx.Graph(); S.add_nodes_from(C)
    for u,v in C.edges():
        z=len(S); S.add_edges_from([(u,z),(z,v)])
    assert nx.check_planarity(S)[0]
    assert 2*pair_count+3*triple_count==len(assign)
    assert len(C)==len(H)+triple_count
    return len(H),len(C),len(faces),pair_count,triple_count


def main():
    cases=0
    for n in range(17):
        for signs in itertools.product((-1,1),repeat=n):
            if sum(signs)%3: continue
            word=[(i,s,i) for i,s in enumerate(signs)]
            g=groups(word); noncrossing(g)
            assert sorted(t for b in g for t in b)==word
            for b in g:
                assert (len(b)==2 and sum(t[1] for t in b)==0) or (len(b)==3 and abs(sum(t[1] for t in b))==3)
            cases+=1
    rng=random.Random(408599)
    inputs=[]
    for G in nx.graph_atlas_g():
        if len(G)>=2 and nx.is_connected(G) and max(dict(G.degree()).values())<=3 and nx.is_bipartite(G) and nx.check_planarity(G)[0]:
            inputs.append(G)
    # Stress non-outerplanar inputs, bridges, theta paths and several faces.
    inputs += [nx.cubical_graph(), nx.dodecahedral_graph(), nx.hexagonal_lattice_graph(3,5),nx.circular_ladder_graph(12),nx.ladder_graph(40),nx.path_graph(31),nx.balanced_tree(2,5)]
    inputs=[G for G in inputs if nx.is_bipartite(G) and max(dict(G.degree()).values())<=3]
    for _ in range(80):
        G=nx.hexagonal_lattice_graph(rng.randrange(2,7),rng.randrange(2,7))
        for e in list(G.edges()):
            if rng.randrange(5)==0: G.remove_edge(*e)
        G=G.subgraph(max(nx.connected_components(G),key=len)).copy()
        if len(G)>=2: inputs.append(G)
    results=[complete(G,rng,p) for G in inputs for p in (False,True)]
    print('PASS',cases,'signed boundary words; ',len(results),'embedded completions; ',sum(r[2] for r in results),'faces;',sum(r[3] for r in results),'pairs;',sum(r[4] for r in results),'triples; max completed abstract order',max(r[1] for r in results))

if __name__=='__main__': main()
