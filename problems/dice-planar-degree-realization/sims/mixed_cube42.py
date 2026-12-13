"""Finite diagnostics of the analytic mixed {1,2,3}/high degree profiles."""
from collections import Counter
from fractions import Fraction
import networkx as nx

def profile(d, N, case, ears=False):
    assert d>=12 and N>=2 and N%2==0 and case in 'ABCD'
    odd=d%2
    c=3 if case=='D' and odd else 6
    G=nx.Graph()
    v=lambda i,j: i*c+(j%c)
    H=c*N
    G.add_nodes_from(range(H))
    for i in range(N):
        for j in range(c):
            G.add_edge(v(i,j),v(i,j+1))
    faces=[]
    omit=set()
    for i in range(N-1):
        for j in range(c):
            G.add_edge(v(i,j),v(i+1,j))
            G.add_edge(v(i,j),v(i+1,j+1))
            faces.extend([(v(i,j),v(i,j+1),v(i+1,j+1)),
                          (v(i,j),v(i+1,j),v(i+1,j+1))])
        if c==3 and i%2==0:
            omit.update([(v(i,0),v(i,1),v(i+1,1)),(v(i,2),v(i+1,2),v(i+1,0))])
    def new(neighbors):
        z=len(G); G.add_node(z); G.add_edges_from((z,w) for w in neighbors);return z
    match=[(v(i,j),v(i+1,j)) for i in range(0,N,2) for j in range(c)]
    if case!='A':
        for f in faces:
            if f not in omit: new(f)
    if case=='A': e,w=d-6,0
    elif case=='B': e,w=d-12,0
    elif case=='C': e,w=odd,(d-12-odd)//2
    elif odd: e,w=0,(d-11)//2
    else: e,w=0,(d-12)//2
    for u,vv in match:
        for _ in range(w):
            x=new((u,vv)); new((u,vv,x))
        for _ in range(e):
            if ears: new((u,vv))
            else: new((u,));new((vv,))
    for u in range(H):
        for _ in range(d-G.degree(u)):
            a,b,c1,d1=(new(()) for _ in range(4))
            G.add_edges_from([(a,c1),(a,d1),(b,c1),(b,d1),(c1,d1)])
            new((a,b,u))
    assert all(G.degree(u)==d for u in range(H))
    hist=Counter(dict(G.degree()).values())
    assert hist[d]==H and not set(hist)-{1,2,3,d}
    assert hist[1]+2*hist[2]==e*H and hist[1]==(0 if ears else e*H)
    nom={'A':0,'B':2,'C':Fraction(d-8-odd,2),'D':Fraction(3*d-24+odd,6)}[case]
    assert hist[3]<=nom*H+60*d
    assert nx.check_planarity(G)[0] and nx.is_connected(G)
    return len(G),hist

if __name__=='__main__':
    n=0
    for d in range(12,25):
        for N in [2,4,8,12]:
            for k in 'ABCD':
                for ears in [False,True]:
                    profile(d,N,k,ears);n+=1
    print('PASS',n,'explicit planar profiles')
