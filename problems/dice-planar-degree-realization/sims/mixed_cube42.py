"""Finite diagnostics of mixed {1,2,3,4}/high degree profiles."""
from collections import Counter
from fractions import Fraction
import networkx as nx

def cylinder(c,N):
    G=nx.Graph(); v=lambda i,j:i*c+(j%c)
    G.add_nodes_from(range(c*N))
    for i in range(N):
        for j in range(c):G.add_edge(v(i,j),v(i,j+1))
    faces=[]
    for i in range(N-1):
        for j in range(c):
            G.add_edge(v(i,j),v(i+1,j));G.add_edge(v(i,j),v(i+1,j+1))
            faces.extend([(v(i,j),v(i,j+1),v(i+1,j+1)),(v(i,j),v(i+1,j),v(i+1,j+1))])
    return G,v,faces

def four_only(d,N):
    # A16's low-four cylinder, H=6*N (N even).
    rows=2*N+2; G,v,faces=cylinder(3,rows)
    H=6*N; high=[v(i,j) for i in range(1,rows-1) for j in range(3)]
    for i in range(1,rows-1):
        if i%4 not in (2,3): continue
        for j in range(3):
            u,vv,x,y=v(i,j),v(i,j+1),v(i-1,j),v(i+1,j+1)
            G.remove_edge(u,vv);prev=u
            for _ in range(d-6):
                z=len(G);G.add_edges_from([(prev,z),(z,x),(z,y)]);prev=z
            G.add_edge(prev,vv)
    hist=Counter(dict(G.degree()).values())
    assert all(G.degree(x)==d for x in high)
    assert hist[d]==H and hist[4]==6+(d-6)*H//2 and set(hist)=={4,d}
    assert nx.check_planarity(G)[0] and nx.is_connected(G)
    return len(G),hist

def profile(d,N,case,resource):
    assert d>=12 and N>=2 and N%2==0 and case in 'ABCD' and resource in (1,2,4)
    if case=='A' and resource==4:return four_only(d,N)
    odd=d%2;c=3 if case=='D' and odd else 6
    G,v,faces=cylinder(c,N);H=c*N
    omit=set()
    if c==3:
        for i in range(0,N-1,2):
            omit.update([(v(i,0),v(i,1),v(i+1,1)),(v(i,2),v(i+1,2),v(i+1,0))])
    def new(neighbors):
        z=len(G);G.add_node(z);G.add_edges_from((z,w) for w in neighbors);return z
    match=[(v(i,j),v(i+1,j)) for i in range(0,N,2) for j in range(c)]
    centers={}
    if case!='A':
        for f in faces:
            if f not in omit:centers[f]=new(f)
    if case=='A': e,w=d-6,0
    elif case=='B':e,w=d-12,0
    elif case=='C':e,w=odd,(d-12-odd)//2
    elif odd:e,w=0,(d-11)//2
    else:e,w=0,(d-12)//2
    for u,vv in match:
        for _ in range(w):
            x=new((u,vv));new((u,vv,x))
        if resource==4 and e:
            f=next(f for f in centers if u in f and vv in f)
            x=centers[f];t=next(i for i in f if i!=u and i!=vv)
            G.remove_edge(x,t);prev=x
            for _ in range(e):prev=new((prev,u,vv))
            G.add_edge(prev,t)
        else:
            for _ in range(e):
                if resource==2:new((u,vv))
                elif resource==1:new((u,));new((vv,))
    for u in range(H):
        for _ in range(d-G.degree(u)):
            a,b,c1,d1=(new(()) for _ in range(4))
            G.add_edges_from([(a,c1),(a,d1),(b,c1),(b,d1),(c1,d1)])
            new((a,b,u))
    assert all(G.degree(u)==d for u in range(H))
    hist=Counter(dict(G.degree()).values())
    assert hist[d]==H and not set(hist)-{resource,3,d}
    assert hist[1]+2*hist[2]+2*hist[4]==e*H
    nom={'A':0,'B':2,'C':Fraction(d-8-odd,2),'D':Fraction(3*d-24+odd,6)}[case]
    assert hist[3]<=nom*H+60*d
    assert nx.check_planarity(G)[0] and nx.is_connected(G)
    return len(G),hist

if __name__=='__main__':
    n=0
    for d in range(12,25):
        for N in [2,4,8,12]:
            for k in 'ABCD':
                for resource in [1,2,4]:profile(d,N,k,resource);n+=1
    print('PASS',n,'explicit planar profiles')
