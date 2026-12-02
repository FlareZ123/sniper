"""Finite diagnostics for near-half pure monodromy and defect separation.
Requires NetworkX and SymPy. All structural claims have analytic proofs.
"""
from collections import Counter, deque
from math import factorial
from itertools import product
import networkx as nx
from sympy.combinatorics import Permutation, PermutationGroup
import importlib.util
from pathlib import Path
sp=importlib.util.spec_from_file_location('pure_cover',Path(__file__).with_name('pure-transition-cover-agent38.py'))
p=importlib.util.module_from_spec(sp);sp.loader.exec_module(p)

def label(j,s):return 1+3*(j-1)+s

def pi(h,c,alt=False):
    a=list(range(3*h+1));a[0]=label(1,c)
    for j in range(1,h+1):
        a[label(j,c)]=label(j+1,c) if j<h else 0
        for s in range(3):
            if s!=c:a[label(j,s)]=label(j,s if alt else 3-s-c)
    return a

def inv(a):
    b=[0]*len(a)
    for i,j in enumerate(a):b[j]=i
    return b

def faces_of_colored_cover(h,r):
    q=3*h+1;P=[pi(h,c) for c in range(3)];Q=[inv(x) for x in P]
    vertices=[(i,) for i in range(q)] if r==1 else [(i,j) for i in range(q) for j in range(q) if i!=j]
    faces=Counter()
    for a,b in [(0,1),(1,2),(2,0)]:
        g=[Q[b][P[a][x]] for x in range(q)];seen=set()
        for v in vertices:
            if v in seen:continue
            x=v;n=0
            while x not in seen:
                seen.add(x);n+=1;x=tuple(g[i] for i in x)
            assert x==v
            faces[2*n]+=1
    return faces,-len(vertices)+sum(faces.values())

def check_monodromy():
    for h in range(2,13):
        P=[Permutation(pi(h,c)) for c in range(3)]
        G=PermutationGroup([P[0]*~P[1],P[1]*~P[2]])
        assert G.order()==factorial(3*h+1)//2
        for a,b,c in [(0,1,2),(1,2,0),(2,0,1)]:
            g=P[a]*~P[b];cycles={frozenset(x) for x in g.cyclic_form}
            assert cycles=={frozenset((0,label(1,c))),frozenset((label(h,a),label(h,b)))}|{frozenset((label(j,a),label(j+1,c),label(j,b))) for j in range(1,h)}
    for h in range(2,31):
        F,chi=faces_of_colored_cover(h,1);assert F=={4:6,6:3*(h-1)} and chi==2
        F,chi=faces_of_colored_cover(h,2);assert chi==18-12*h
    print('alternating groups h=2..12 and cover Euler counts h=2..30 PASS')

def color_edges(G,color,order):
    a={next(iter(G)):0};todo=deque(a)
    while todo:
        u=todo.popleft();sgn=1-2*color[u]
        for v in G[u]:
            x=(a[u]+sgn*order[u].index(v)-(1-2*color[v])*order[v].index(u))%3
            if v in a:assert a[v]==x
            else:a[v]=x;todo.append(v)
    return {frozenset((u,v)):(a[u]+(1-2*color[u])*order[u].index(v))%3 for u,v in G.edges()}

def colored_label(v,x,color,order,ec):
    if not x:return 0
    j,s=divmod(x-1,3)
    return label(j+1,ec[frozenset((v,order[v][s]))])

def corners(h,side,x):
    if x==0:return {0,1,2}
    j,s=divmod(x-1,3);j+=1
    if (side==0 and j==1) or (side==1 and j==h):return {s}
    if (side==0 and j==h) or (side==1 and j==1):return {0,1,2}-{s}
    return set()

def curvature12(h,side,x,y):
    S,T=corners(h,side,x),corners(h,side,y)
    return 3*len(S&T)-len(S)-len(T)

def hist_bound12(h,u):
    k=sum(u[1:]);return -48*k+28*u[1]-4*u[2]+12*u[h-1]+48*u[h]

def check_pair(G,I,J,h):
    color,order=p.embedding_data(G);ec=color_edges(G,color,order)
    li=p.encode(G,I,h,color,order);lj=p.encode(G,J,h,color,order)
    I=p.decode(li,h,color);J=p.decode(lj,h,color)
    x={v:colored_label(v,li[v],color,order,ec) for v in G};y={v:colored_label(v,lj[v],color,order,ec) for v in G}
    P=[pi(h,c) for c in range(3)];S=[pi(h,c,True) for c in range(3)]
    D=[]
    for z in [x,y]:
        d=set()
        for u,v in G.edges():
            if color[u]:u,v=v,u
            e=frozenset((u,v));c=ec[e];assert z[v] in (P[c][z[u]],S[c][z[u]])
            if z[v]!=P[c][z[u]]:d.add(e)
        D.append(d)
    X={v for v in G if x[v]!=y[v]};H=G.subgraph(X)
    assert X
    bd=sum(1 for u,v in G.edges() if (u in X)!=(v in X))
    din=sum(1 for d in D for e in d if e<=X)
    for u,v in G.edges():
        if (u in X)!=(v in X):assert sum(frozenset((u,v)) in d for d in D)==1
    c=nx.number_connected_components(H)
    K=sum(curvature12(h,color[v],x[v],y[v]) for v in X)
    u=[sum(I[v]==0 and J[v]==2*d for v in G) for d in range(h+1)]
    assert K<=hist_bound12(h,u)
    assert 24*c<=K+12*(din+bd)
    if nx.edge_connectivity(G)>=3:assert 24*c<=K+12*din+10*bd
    return len(X),sum(u[1:]),len(D[0]),len(D[1]),K

def check_pairs():
    for k in range(1,13):
        G,I=p.switch(k,False);G2,J=p.switch(k,True)
        assert set(G.edges())==set(G2.edges())
        print('switch',k,check_pair(G,I,J,2))

def weighted_even_factor(G,order,required=None):
    D={};faces=[]
    for u,v in [(u,v) for u in G for v in G[u]]:
        if (u,v) in D:continue
        f=len(faces);x,y=u,v;darts=[]
        while (x,y) not in D:
            D[x,y]=f;darts.append((x,y));z=order[y][(order[y].index(x)-1)%3];x,y=y,z
        assert (x,y)==(u,v)
        faces.append(darts)
    if required is None:required={i:2 for i,f in enumerate(faces) if len(f)%4 and len(f)%6}
    H=nx.Graph()
    for i,f in enumerate(faces):
        d=len(f);r=d-required.get(i,0);assert r>=0 and r%2==0
        ports=[('p',u,v) for u,v in f];aux=[('a',i,j) for j in range(r)]
        H.add_nodes_from(ports+aux)
        H.add_edges_from((x,y,{'weight':0}) for x in ports for y in aux)
        H.add_edges_from((x,y,{'weight':0}) for ix,x in enumerate(aux) for y in aux[ix+1:])
    H.add_edges_from((('p',u,v),('p',v,u),{'weight':1}) for u,v in G.edges())
    M=nx.min_weight_matching(H)
    if len(M)*2!=len(H):return None
    return sum(H[u][v]['weight'] for u,v in M)

def check_factor():
    for h,a in product(range(2,5),range(1,4)):
        G,I=p.sharp(h,a);color,order=p.embedding_data(G);assert weighted_even_factor(G,order)==0
    for k in range(1,5):
        G,I=p.switch(k);color,order=p.embedding_data(G)
        d=len(p.defects(G,p.encode(G,I,2,color,order),2,color,order))
        l=weighted_even_factor(G,order);assert l is not None and l<=d
        print('switch factor bound',k,l,d)

if __name__=='__main__':
    check_monodromy();check_pairs();check_factor()
