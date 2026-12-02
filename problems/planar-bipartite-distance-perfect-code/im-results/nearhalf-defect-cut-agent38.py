"""Layerwise defect-cut diagnostics; run with the companion pure-cover file."""
from itertools import product,combinations
import importlib.util
from pathlib import Path
import networkx as nx
spec=importlib.util.spec_from_file_location('pure_cover',Path(__file__).with_name('pure-transition-cover-agent38.py'))
p=importlib.util.module_from_spec(spec);spec.loader.exec_module(p)

def face_data(G):
    planar,E=nx.check_planarity(G); assert planar
    ef={};faces=[]
    for u,v in E.edges():
        if (u,v) in ef:continue
        F=E.traverse_face(u,v)
        for s,t in zip(F,F[1:]+F[:1]):ef[s,t]=len(faces)
        faces.append(F)
    return faces,ef

def check(G,height,h):
    color,order=p.embedding_data(G)
    labels=p.encode(G,height,h,color,order);height=p.decode(labels,h,color)
    D={frozenset(e) for e in p.defects(G,labels,h,color,order)}
    F,ef=face_data(G);facesat={v:[] for v in G}
    for f,C in enumerate(F):
        for v in C:facesat[v].append(f)
    counts=[]
    for j in range(1,h+1):
        y={frozenset((u,v)) for u,v in G.edges() if min(height[u],height[v])==2*j-1}
        P={v:int(height[v]>=2*j) for v in G}
        H=nx.Graph(); H.add_nodes_from(range(len(F)))
        for u,v in G.edges():
            yy=int(frozenset((u,v)) in y)
            assert P[u]^P[v]==yy
            H.add_edge(ef[u,v],ef[v,u],flip=yy)
        z={0:0}
        for f,g in nx.bfs_edges(H,0):z[g]=z[f]^H[f][g]['flip']
        for u,v in G.edges():
            f,g=ef[u,v],ef[v,u]
            assert z[f]^z[g]==int(frozenset((u,v)) in y)
            assert P[u]^z[f]==P[v]^z[g]
            assert P[u]^z[g]==P[v]^z[f]
        maj={v:int(sum(P[v]^z[f] for f in facesat[v])>=2) for v in G}
        Dj={frozenset((u,v)) for u,v in G.edges() if maj[u]!=maj[v]}
        assert Dj==D&y
        for f,C in enumerate(F):
            assert sum(frozenset((u,v)) in Dj for u,v in zip(C,C[1:]+C[:1]))%2==0
        counts.append(len(Dj))
        Q=G.copy();Q.remove_edges_from([tuple(e) for e in y])
        for C in nx.connected_components(Q):
            assert len({maj[v] for v in C})==1
            roots=sum(height[v] in (0,2*h+1) for v in C)
            bd=sum(1 for u,v in G.edges() if (u in C)!=(v in C))
            assert bd==6*roots
    return tuple(counts)

def d4():
    parts=(((0,14,16),(1,9,11),(2,4,6)),((3,15,17),(5,7,13),(8,10,12)))
    G=nx.cycle_graph(18);height={v:3+v%2 for v in G};nextv=18
    for part in parts:
        for group in part:
            if group[0]%2==1:
                G.add_node(nextv);height[nextv]=5;G.add_edges_from((nextv,v) for v in group);nextv+=1
            else:
                r=list(range(nextv,nextv+6));nextv+=6
                G.add_edges_from(zip(r,r[1:]+r[:1]));height.update((v,1+i%2) for i,v in enumerate(r))
                G.add_edges_from(zip(group,r[1::2]));G.add_edges_from((nextv,v) for v in r[::2]);height[nextv]=0;nextv+=1
    assert len(G)==42 and nx.node_connectivity(G)==3
    for i,j in combinations(range(18),2):
        S=set(range(i+1,j+1))
        assert any(0<len(S&set(g))<len(g) for part in parts for g in part)
    return G,height

if __name__=='__main__':
    for h,a in product(range(2,7),range(1,6)):
        G,i=p.sharp(h,a);assert check(G,i,h)==(0,)*h
    print('25 sharp states passed')
    for k in range(1,9):
        for ref in (False,True):
            G,i=p.switch(k,ref);d=check(G,i,2);print('switch',k,ref,d)
            assert sum(d)==6*k and max(d)==6*k
    G,i=d4();assert sum(check(G,i,2))==4
    print('42-vertex D=4 example PASS')
