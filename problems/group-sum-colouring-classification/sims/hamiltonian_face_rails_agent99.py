"""Construct the Hamiltonian cycle, not search for one, on face-rail hosts."""
import networkx as nx
from functools import lru_cache
from face_rails_agent99 import make_cap,faces_of_rot,simple_plane
from planar_two_cube_cover_agent99 import base_graph,voltages,lift
from cyclic_cut_signature_agent99 import certify_cyclic4

E=lambda a,b:frozenset((a,b))

def cap_modes(cap):
    C,p,col,J=cap
    T=J.subgraph(v for v in J if v[0]==0).copy()
    root0=(0,(0,''));root1=(0,(1,''))
    assert nx.is_tree(T)
    leaves=sorted((v for v in T if T.degree(v)==1),key=lambda v:v[1])
    e1=E(p[0],p[1]);e2=E(p[2],p[3])
    def make(both):
        forbidden={e1}; forced={}
        if both:forbidden.add(e2)
        else:
            parent,child=sorted(e2,key=lambda v:len(v[1][1]))
            forced[parent]=child
            if parent!=root1:
                c,word=parent[1]
                forbidden.add(E(parent,(0,(c,word[:-1]))))
        matching=set()
        def visit(v,up):
            side,word=v[1]
            children=[(0,(side,word+b)) for b in '01' if (0,(side,word+b)) in T]
            if not children:return
            assert len(children)==2
            child=None
            if not up:
                child=forced.get(v,next((w for w in children if E(v,w) not in forbidden),None))
                assert child is not None and E(v,child) not in forbidden
                matching.add(E(v,child))
            else:assert v not in forced
            for w in children:visit(w,w==child)
        visit(root0,False);visit(root1,False)
        paths=set(E(u,v) for u,v in T.edges())-matching
        endpoints={v for v in leaves if any(v in e for e in paths)}
        twin=lambda v:(1,v[1])
        h=nx.Graph();h.add_nodes_from(J)
        h.add_edges_from(tuple(e) for e in paths)
        h.add_edges_from(tuple(twin(v) for v in e) for e in paths)
        h.add_edges_from((u,v) for u,v in J.edges() if u[0]!=v[0] and not any(E(u,v)==E(w,twin(w)) for w in endpoints))
        assert set(dict(h.degree()).values())=={2} and nx.is_connected(h)
        assert h.has_edge(*e1) and h.has_edge(*e2)==both
        h.remove_edges_from([tuple(e1),tuple(e2)])
        if both:
            assert {frozenset(c&set(p)) for c in map(set,nx.connected_components(h))}=={E(p[0],p[3]),E(p[1],p[2])}
        else:assert nx.is_connected(h) and {v for v,d in h.degree() if d==1}==set(p[:2])
        return list(h.edges())
    return make(False),make(True)

def hamilton_host(edges,rot,lengths,caps):
    F,face_id=faces_of_rot(edges,rot)
    base=nx.Graph();base.add_edges_from(edges)
    colors=nx.bipartite.color(base)
    mate=nx.algorithms.bipartite.maximum_matching(base,top_nodes={v for v,c in colors.items() if c==0})
    assert len(mate)==len(base)
    unused=set();seen=set()
    for i,(u,v) in enumerate(edges):
        if mate[u]==v and E(u,v) not in seen:seen.add(E(u,v));unused.add(i)
    used=set(range(len(edges)))-unused
    forest=nx.MultiGraph();forest.add_nodes_from(base);forest.add_edges_from(edges[i] for i in used)
    assert set(dict(forest.degree()).values())=={2}
    cid={v:i for i,comp in enumerate(nx.connected_components(forest)) for v in comp}
    interaction=nx.Graph();interaction.add_nodes_from(('cycle',i) for i in set(cid.values()));interaction.add_nodes_from(('face',i) for i in range(len(F)))
    reps={}
    for j in used:
        u,v=edges[j];f,g=face_id[2*j],face_id[2*j+1]
        for q,face in enumerate((f,g,f,g)):
            c=cid[u];interaction.add_edge(('cycle',c),('face',face));reps[c,face]=(j,q)
    assert nx.is_connected(interaction)
    switches=set()
    for a,b in nx.minimum_spanning_edges(interaction,data=False):
        if a[0]=='face':a,b=b,a
        switches.add(reps[a[1],b[1]])
    H=nx.Graph();HC=nx.Graph();H.add_nodes_from(('base',v) for v in rot);HC.add_nodes_from(H)
    slots={};side_end={};modes=[cap_modes(c) for c in caps];counts={'straight':0,'turnback':0,'aux-only':0}
    def add(a,b,selected):
        H.add_edge(a,b)
        if selected:HC.add_edge(a,b)
    for j,(u,v) in enumerate(edges):
        f,g=face_id[2*j],face_id[2*j+1];last=('base',u)
        for q,face in enumerate((f,g,f,g)):
            aux=[];cc=1-colors[u];ac=0 if face==f else 1
            for k in range(lengths(j,q)):
                block=(j,q,k);ml,mr,al,ar=[('rail',block,r) for r in range(4)]
                mode='aux-only' if j in unused else 'turnback' if (j,q) in switches and k==0 else 'straight';counts[mode]+=1
                add(last,ml,j in used);last=mr
                add(ml,mr,mode=='aux-only');add(al,ar,mode=='straight')
                if aux:add(aux[-1],al,True)
                aux.extend((al,ar))
                opp=int((1-cc)!=ac);C,p,col,_=caps[opp];cv=lambda x:('cap',block,x)
                H.add_edges_from((cv(x),cv(y)) for x,y in C.edges())
                HC.add_edges_from((cv(x),cv(y)) for x,y in modes[opp][int(mode!='straight')])
                for i,(x,y) in enumerate(zip(p,(ml,mr,ar,al))):add(cv(x),y,mode!='straight' or i<2)
            side_end[j,q]=(aux[0],aux[-1]);slots[j,q]=face
        add(last,('base',v),j in used)
    for i,face in enumerate(F):
        seq=[]
        for d in face:
            j=d//2;qs=[q for q in range(4) if slots[j,q]==i]
            if d%2:qs.reverse()
            for q in qs:
                ends=side_end[j,q];seq.append(ends if d%2==0 else ends[::-1])
        for a,b in zip(seq,seq[1:]+seq[:1]):add(a[1],b[0],True)
    assert set(HC)==set(H) and set(dict(HC.degree()).values())=={2} and nx.is_connected(HC)
    assert all(H.has_edge(u,v) for u,v in HC.edges())
    assert set(dict(H.degree()).values())=={3} and nx.is_bipartite(H) and nx.check_planarity(H)[0]
    if len(H)<=3500: counts['only_3cuts']=certify_cyclic4(H)
    return len(H),counts

@lru_cache(None)
def noncrossing(n):
    if n==0:return [()]
    return [((0,j),)+tuple((a+1,b+1) for a,b in x)+tuple((a+j+1,b+j+1) for a,b in y) for j in range(1,n,2) for x in noncrossing(j-1) for y in noncrossing(n-j-1)]

if __name__=='__main__':
    checked=0
    for n in range(2,20,2):
        for m in noncrossing(n):
            G=nx.Graph();G.add_edges_from(m);G.add_edges_from(((a+1)%n,(b+1)%n) for a,b in m)
            assert len(G)==n and nx.is_connected(G);checked+=1
    print('rotated noncrossing matchings',checked)
    for L,R in ((2,0),(4,1),(6,2)):
        for o in (0,1):
            c=make_cap(L,R,o);cap_modes(c);print('cap',L,R,o,len(c[0]))
    caps=[make_cap(2,0,o) for o in (0,1)]
    examples=[([(0,1)]*3,{0:[0,2,4],1:[1,5,3]}),simple_plane(nx.cubical_graph()),simple_plane(nx.circular_ladder_graph(6)),simple_plane(nx.circular_ladder_graph(8))]
    for e,r in examples:print('host',hamilton_host(e,r,lambda i,q:1+(i+q)%2,caps))
    B=base_graph();v=voltages(B)
    cyc=[0,2,3,7,6,4,5,1,8,10,14,12,13,15,11,9]
    assert set(cyc)==set(B) and all(B.has_edge(a,b) for a,b in zip(cyc,cyc[1:]+cyc[:1]))
    assert sum(v[a,b] for a,b in zip(cyc,cyc[1:]+cyc[:1]))==1
    for p in (3,5):
        H=lift(B,v,p);w=0;walk=[]
        for _ in range(p):
            for a,b in zip(cyc,cyc[1:]+cyc[:1]):walk.append((a,w));w=(w+v[a,b])%p
        assert w==0 and set(walk)==set(H) and len(walk)==len(H) and all(H.has_edge(a,b) for a,b in zip(walk,walk[1:]+walk[:1]))
        print('Hamiltonian cyclic lift',p,len(walk))
    print('PASS: constructive Hamiltonian cycles in every tested host')
