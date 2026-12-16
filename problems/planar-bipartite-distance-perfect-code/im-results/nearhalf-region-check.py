"""Region decomposition checks; uses nearhalf-agent22-check.py's sharp graph."""
from collections import Counter
from itertools import combinations
import importlib.util
import pathlib
import networkx as nx

spec=importlib.util.spec_from_file_location('nearhalf_base', pathlib.Path(__file__).with_name('nearhalf-agent22-check.py'))
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)


def state_sharp(h,a):
    G=base.sharp(h,a); m=3*a
    X=list(range(2*h*m,2*h*m+a))
    i={v:min(nx.shortest_path_length(G,v,x) for x in X) for v in G}
    return G,i


def switch(k,reflected=False):
    m=24*k; G=nx.Graph(); E=[]
    for t in range(m):
        for s in (0,1): E.append((2*t+s,2*((t+1)%m)+s))
        if t%4!=2: E.append((2*t,2*t+1))
    for s in (0,1):
        for g in range(k):
            b=2*m+4*(s*k+g);root=b+3
            for j in range(3):
                E += [(b+j,2*(24*g+8*j+2)+s),(b+j,2*(24*g+8*j+6)+s),(b+j,root)]
    G.add_edges_from(E); i={}
    for t in range(m):
        a=min(t%8,8-t%8)
        if reflected: a=4-a
        i[2*t]=a;i[2*t+1]=a+1
    for s in (0,1):
        for g in range(k):
            b=2*m+4*(s*k+g)
            for j in range(3):i[b+j]=1 if s==0 else 4
            i[b+3]=0 if s==0 else 5
    return G,i


def data(G,i,h):
    assert base.valid(G,i,h,{v:i[v]%2 for v in G})
    _,faces,ef,_,_=base.face_data(G)
    R={v for v in G if i[v] in (0,2*h+1)}
    selected=lambda u,v: i[u]%2==0 and i[v]==i[u]+1 or i[v]%2==0 and i[u]==i[v]+1
    y=nx.Graph();y.add_nodes_from(set(G)-R);y.add_edges_from((u,v) for u,v in G.edges() if not selected(u,v))
    rings=list(nx.connected_components(y));rid={v:j for j,C in enumerate(rings) for v in C}
    layer={j:(max(i[v] for v in C))//2 for j,C in enumerate(rings)}
    dual=nx.Graph();dual.add_nodes_from(range(len(faces)))
    dual.add_edges_from((ef[u,v],ef[v,u]) for u,v in G.edges() if selected(u,v))
    regions=list(nx.connected_components(dual));reg={f:j for j,F in enumerate(regions) for f in F}
    Q=[nx.MultiGraph() for _ in regions]
    for j,C in enumerate(rings):
        adj=set()
        for u,v in y.subgraph(C).edges():adj.update((reg[ef[u,v]],reg[ef[v,u]]))
        assert len(adj)==2
        for k in adj:Q[k].add_node(('c',j),level=layer[j],length=len(C))
    def rep(v):return ('r',v) if v in R else ('c',rid[v])
    for v in R:
        adj={reg[ef[v,w]] for w in G[v]};assert len(adj)==1
        Q[next(iter(adj))].add_node(rep(v),level=0 if i[v]==0 else h+1)
    for u,v in G.edges():
        if selected(u,v):
            k=reg[ef[u,v]];assert k==reg[ef[v,u]]
            Q[k].add_edge(rep(u),rep(v))
    incidence=nx.Graph();incidence.add_nodes_from(range(len(Q)))
    for j,C in enumerate(rings):
        rr=[k for k,q in enumerate(Q) if ('c',j) in q]
        assert len(rr)==2;incidence.add_edge(*rr,ring=j)
    assert nx.is_tree(incidence) and len(incidence.edges())==len(rings)
    return faces,regions,Q,rings,layer,selected


def check(G,i,h):
    faces,regions,Q,rings,layer,sel=data(G,i,h)
    R={v for v in G if i[v] in (0,2*h+1)};a=len(R)//2
    S=sum(len(F)==4 for F in faces);slack=S-2*a-4;total=0;bad_bundles=0;counts=Counter()
    root_free_cost=0
    for FS,q in zip(regions,Q):
        b=sum(v[0]=='c' for v in q);nr=sum(v[0]=='r' for v in q)
        assert nx.is_connected(q) and not list(nx.bridges(q))
        defect=0;bad_edges=set()
        for f in FS:
            F=faces[f];E=list(zip(F,F[1:]+F[:1]));k=sum(sel(u,v) for u,v in E);r=len(F)-k
            qr=sum(v in R for v in F)
            assert r>=2 and not r%2
            s=(r//2-2 if r>=4 else 0)+int(len(F)==4 and not qr)
            defect+=s;total+=s
            if k:
                assert not k%2 and k>=2 and r>=k-qr
                if r<=4:
                    if k==2:
                        if qr==0:assert r==4
                        else:assert qr==1 and r in (2,4)
                    elif k==4:
                        assert r==4 and qr in (1,2)
                        if qr==2:assert len({i[v] for v in F if v in R})==1
                    elif k==6:
                        assert h==2 and r==4 and qr==2 and {i[v] for v in F if v in R}=={0,2*h+1}
                    else:assert False,(k,r,qr)
                if r>=6:
                    assert k<=12*(r//2-2)
                    for u,v in E:
                        if sel(u,v):bad_edges.add(frozenset((u,v)))
            else:assert qr==0 and b==1 and nr==0 and len(FS)==1
            counts[(r,k,qr)]+=1
        if nr==0:
            if b==1:assert defect>=1
            else:assert defect>=b-2
            if defect==0:
                assert b==2 and q.number_of_edges()>=3
                assert all(q.degree(v)*2==q.nodes[v]['length'] for v in q)
            root_free_cost+=defect
        if defect==0 and nr and h>=3:
            levels={q.nodes[v]['level'] for v in q}
            assert levels<={0,1,2} or levels<={h-1,h,h+1},levels
            for v in q:
                if v[0]=='c' and 2<=q.nodes[v]['level']<=h-1:
                    assert v not in set(nx.articulation_points(nx.Graph(q)))
        if nr:
            if h>=3:
                bad_pairs=set()
                vr={v:('c',j) for j,C in enumerate(rings) for v in C}
                for e in bad_edges:
                    if all(v in vr for v in e):bad_pairs.add(frozenset(vr[v] for v in e))
                interior={frozenset((u,v)) for u,v in q.edges() if u[0]==v[0]=='c' and 2<=min(q.nodes[u]['level'],q.nodes[v]['level'])<=h-2}
                assert interior<=bad_pairs
                bad_bundles+=len(interior)
    assert total==slack and bad_bundles<=12*slack
    good=[set(F) for F in faces if len(F)==4 and any(v in R for v in F)]
    square=nx.Graph();square.add_nodes_from(range(len(good)))
    square.add_edges_from((u,v) for u,v in combinations(range(len(good)),2) if good[u]&good[v])
    clusters=Counter()
    for C in nx.connected_components(square):
        assert len(C)<=3 and set.intersection(*(good[v] for v in C))&R
        clusters[len(C)]+=1
    assert S-len(good)<=slack
    if slack==0:
        assert 2*a-sum(clusters.values())==clusters[2]+2*clusters[3]-4
        assert counts[4,2,1]+counts[4,4,2]==2*a-2
        assert sum(c for (r,k,n),c in counts.items() if r+k==6)==3*(h-1)*a
    return len(rings),len(regions),slack,dict(counts)


def merge_one_layer(G,i,h,j):
    """Merge every pure annulus from ring j to j+1; requires h>=4 and 2<=j<=h-2."""
    assert h>=4 and 2<=j<=h-2
    faces,regions,Q,rings,layer,sel=data(G,i,h)
    D=G.copy();remove=set();transfer=[]
    for q in Q:
        if len(q)!=2 or any(v[0]!='c' for v in q):continue
        u,v=sorted(q,key=lambda z:q.nodes[z]['level'])
        if (q.nodes[u]['level'],q.nodes[v]['level'])!=(j,j+1):continue
        C=rings[u[1]];E=rings[v[1]]
        assert len(C)==len(E)==2*q.number_of_edges()
        cyc=nx.cycle_basis(G.subgraph(E))[0];assert len(cyc)==len(E)
        if i[cyc[0]]%2==0:cyc=cyc[1:]+cyc[:1]
        for b,a in zip(cyc[::2],cyc[1::2]):
            c=next(x for x in G[b] if x in C)
            z=next(x for x in G[a] if x not in E)
            transfer.append((c,z))
        remove.update(E)
    assert len(remove)==6*(len(G)//(6*h+2))
    D.remove_nodes_from(remove);D.add_edges_from(transfer)
    ii={v:i[v]-(2 if i[v]>2*j+2 else 0) for v in D}
    assert len(D)==len(G)-len(remove) and nx.node_connectivity(D)>=3
    assert nx.check_planarity(D)[0] and base.valid(D,ii,h-1,{v:i[v]%2 for v in D})
    check(D,ii,h-1)
    return D,ii


def tetra(m):
    V=[(a,b,c,m-a-b-c) for a in range(m+1) for b in range(m-a+1)
       for c in range(m-a-b+1) if min(a,b,c,m-a-b-c)==0]
    H=nx.Graph();H.add_nodes_from(V);vs=set(V)
    for u in V:
        for a,b in combinations(range(4),2):
            for s in (-1,1):
                v=list(u);v[a]+=s;v[b]-=s;v=tuple(v)
                if v in vs and any(u[j]==v[j]==0 for j in range(4)):
                    H.add_edge(u,v)
    H=nx.convert_node_labels_to_integers(H)
    assert len(H)==2*m*m+2 and set(dict(H.degree()).values())<={3,6}
    return H


def triangulation_sharp(H,h):
    planar,emb=nx.check_planarity(H);assert planar
    ef={};faces=[]
    for u,v in emb.edges():
        if (u,v) in ef:continue
        F=emb.traverse_face(u,v);assert len(F)==3
        for x,y in zip(F,F[1:]+F[:1]):ef[x,y]=len(faces)
        faces.append(F)
    G=nx.Graph();i={}
    for f in range(len(faces)):G.add_node(('root',f));i['root',f]=0
    for u in H:
        k=H.degree(u);assert k%3==0;b=k//3
        for j in range(1,h+1):
            for z in range(2*k):
                v=('ring',u,j,z);w=('ring',u,j,(z+1)%(2*k));G.add_edge(v,w)
                i[v]=2*j-1+(z%2)
            if j<h:
                for z in range(k):G.add_edge(('ring',u,j,2*z+1),('ring',u,j+1,2*z))
        for z,v in enumerate(emb.neighbors_cw_order(u)):
            G.add_edge(('root',ef[u,v]),('ring',u,1,2*z))
        word=[j for j in range(b-1) for _ in range(2)]+[b-1]*3+list(range(b-2,-1,-1))
        for z,j in enumerate(word):
            v=('cap',u,j);G.add_edge(v,('ring',u,h,2*z+1));i[v]=2*h+1
    assert len(G)==(6*h+2)*len(faces)
    assert nx.node_connectivity(G)>=3 and nx.check_planarity(G)[0]
    return G,i


if __name__=='__main__':
    for h in range(2,9):
        for a in range(1,8):
            G,i=state_sharp(h,a)
            out=check(G,i,h);assert out[2]==0
            if h>=4:
                for j in range(2,h-1):merge_one_layer(G,i,h,j)
        print('sharp',h,'7 states; annular shortening passed' if h>=4 else '7 states',flush=True)
    for k in range(1,5):
        for refl in (False,True):
            G,i=switch(k,refl);print('switch',k,refl,check(G,i,2),flush=True)
    for m in range(1,5):
        for h in (2,3,4,5):
            G,i=triangulation_sharp(tetra(m),h);z=check(G,i,h);assert z[2]==0
            if h>=4:
                for j in range(2,h-1):merge_one_layer(G,i,h,j)
        print('tetrahedral grid',m,'four sharp radii, all checks passed',flush=True)
    print('all checks passed')
