"""Finite diagnostics for the face-rail construction; proof is analytic."""
from collections import defaultdict
from itertools import combinations
import networkx as nx


def make_cap(L, R, opposite):
    """Two mirrored full binary trees, leaves alternating on a cycle."""
    G=nx.Graph(); leaves=[]; cols={}
    for side in range(2):
        def visit(w):
            v=(side,w); cols[v]=(side+len(w))%2; G.add_node(v)
            if len(w)==L+side:
                leaves.append(v)
            else:
                for b in '01':
                    G.add_edge(v,(side,w+b)); visit(w+b)
        visit('')
    G.add_edge((0,''),(1,''))
    H=nx.Graph()
    for c in range(2):
        H.add_nodes_from((c,v) for v in G)
        H.add_edges_from(((c,u),(c,v)) for u,v in G.edges())
    for j,v in enumerate(leaves):
        H.add_edge((0,v),(1,v)); H.add_edge((1,v),(0,leaves[(j+1)%len(leaves)]))
    color={(c,v):(cols[v]+c)%2 for c in range(2) for v in G}
    assert all(color[u]!=color[v] for u,v in H.edges())
    assert set(dict(H.degree()).values())=={3}
    left=(0,'1'*L); right=(1,'0'*(L+1))
    assert leaves.index(right)==leaves.index(left)+1
    p=((0,(0,'1'*(R+1))),(0,(0,'1'*R)),
       (0,(1,'0'*(R+opposite))),(0,(1,'0'*(R+opposite+1))))
    assert len(set(p))==4
    assert (color[p[0]]!=color[p[2]])==bool(opposite)
    planar,embedding=nx.check_planarity(H); assert planar
    # The chosen gap face is the tree path plus its two ring edges.
    expected=[(0,v) for v in nx.shortest_path(G,left,right)]+[(1,left)]
    # The ring edge is B_left--A_right.
    marked=set(); faces=[]
    for u,v in embedding.edges():
        if (u,v) not in marked: faces.append(embedding.traverse_face(u,v,marked))
    assert any(set(f)==set(expected) and len(f)==len(expected) for f in faces)
    assert nx.edge_connectivity(H)==3
    C=H.copy(); C.remove_edges_from([(p[0],p[1]),(p[2],p[3])])
    assert nx.is_connected(C)
    assert {v for v,d in C.degree() if d==2}==set(p)
    return C,p,color,H


def event_supports(C,p):
    edge_id={frozenset(e):i for i,e in enumerate(C.edges())}
    inc={v:{edge_id[frozenset((v,w))] for w in C[v]} for v in C}
    zeros=[frozenset([i]) for i in edge_id.values()]
    inner=[frozenset((inc[u]|inc[v])-{i}) for e,i in edge_id.items() for u,v in [tuple(e)]]
    ext=[frozenset(inc[v]) for v in p]
    assert all(len(s)>=3 for s in inner)
    assert len(set(inner+ext))==len(inner)+4
    assert all(len(s)==2 for s in ext)
    supports=zeros+inner+ext
    # Every boundary-dependent comparison, and every comparison intersecting
    # an exterior comparison, has intersection <= 1 with any other event.
    local=[s for s in inner if any(s&t for t in ext)]
    for s in local:
        assert all(len(s&t)<=1 for t in supports if s!=t)
    assert all(not(s&t) for s,t in combinations(ext,2))
    return len(supports),len(local)


def faces_of_rot(edges,rot):
    def other(d): return d^1
    seen=set(); faces=[]; face_id={}
    for d in range(2*len(edges)):
        if d in seen: continue
        start=d; face=[]
        while d not in seen:
            seen.add(d); face_id[d]=len(faces); face.append(d)
            z=other(d); v=edges[z//2][z%2]; rr=rot[v]
            d=rr[(rr.index(z)+1)%len(rr)]
        assert d==start; faces.append(face)
    assert len(rot)-len(edges)+len(faces)==2
    return faces,face_id


def simple_plane(G):
    planar,P=nx.check_planarity(G); assert planar
    edges=list(G.edges()); darts={}
    for j,(u,v) in enumerate(edges): darts[u,v]=2*j; darts[v,u]=2*j+1
    return edges,{v:[darts[v,w] for w in P.neighbors_cw_order(v)] for v in G}


def host(edges,rot,lengths,caps):
    F,face_id=faces_of_rot(edges,rot)
    B=nx.Graph(); B.add_edges_from(edges)
    colors=nx.bipartite.color(B)
    H=nx.Graph(); H.add_nodes_from(('base',v) for v in rot)
    slots={}; side_end={}; colors_H={('base',v):colors[v] for v in rot}
    for j,(u,v) in enumerate(edges):
        f,g=face_id[2*j],face_id[2*j+1]; assert f!=g
        last=('base',u)
        for q,face in enumerate((f,g,f,g)):
            ell=lengths(j,q); assert ell>=1
            along=(face==f); cc=1-colors[u]; ac=0 if along else 1
            aux=[]
            for k in range(ell):
                b=(j,q,k)
                ml,mr,al,ar=[('rail',b,r) for r in range(4)]
                H.add_edges_from([(last,ml),(ml,mr),(al,ar)]); last=mr
                if aux: H.add_edge(aux[-1],al)
                aux.extend([al,ar])
                colors_H.update({ml:cc,mr:1-cc,al:ac,ar:1-ac})
                # Ports in cyclic order: main-left, main-right, aux-right, aux-left.
                opp=int((1-cc)!=ac); C,p,col,_=caps[opp]
                flip=col[p[0]]^(1-cc)
                cv=lambda x:('cap',b,x)
                H.add_edges_from((cv(x),cv(y)) for x,y in C.edges())
                colors_H.update({cv(x):col[x]^flip for x in C})
                H.add_edges_from((cv(x),y) for x,y in zip(p,(ml,mr,ar,al)))
            side_end[j,q]=(aux[0],aux[-1]); slots[j,q]=face
        H.add_edge(last,('base',v))
    for i,face in enumerate(F):
        seq=[]
        for d in face:
            j=d//2
            qs=[q for q in range(4) if slots[j,q]==i]
            if d%2: qs.reverse()
            for q in qs:
                ends=side_end[j,q]; seq.append(ends if d%2==0 else ends[::-1])
        for a,b in zip(seq,seq[1:]+seq[:1]): H.add_edge(a[1],b[0])
    assert all(colors_H[u]!=colors_H[v] for u,v in H.edges())
    assert set(dict(H.degree()).values())=={3} and nx.is_connected(H)
    assert nx.check_planarity(H)[0]
    assert nx.edge_connectivity(H)==3
    return len(H)


def main():
    for opp in (0,1):
        C,p,col,H=make_cap(6,1,opp)
        print('cap',opp,len(C),'distance',min(nx.shortest_path_length(C,u,v) for u,v in combinations(p,2)), 'events',event_supports(C,p))
    caps=[make_cap(2,0,o) for o in (0,1)]
    examples=[([(0,1)]*3,{0:[0,2,4],1:[1,5,3]}),simple_plane(nx.cubical_graph()),simple_plane(nx.circular_ladder_graph(6))]
    for j,(e,r) in enumerate(examples):
        print('host',j,host(e,r,lambda i,q:1+(i+q)%2,caps))
    for N in range(2,100):
        assert 8*(6*N)+6*N+6*N-(600*N+1)/8 < -1
    print('PASS: two cap parities, local boundary-event supports, three plane 3-edge-connected hosts, cutoff')

if __name__=='__main__': main()
