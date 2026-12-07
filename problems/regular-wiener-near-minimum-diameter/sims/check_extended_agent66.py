#!/usr/bin/env python3
"""Finite arithmetic and witness checks; --random adds deterministic diagnostics (networkx)."""
from itertools import product
import sys
from check_witnesses_agent66 import decode, distances, moore, WITNESSES
EXTRA = {
44: (3102, 5, 'k?@??A??@???K?_????A@G??GCGW??A??G??C??G?H????O???@???Aa???G??Q?????A?G?C?K????C??@??@??P?C?G???_??O?@A?????O??C?c???@G?O?@?A?@???C?G???_???@A?G?@G??O??A??_??O'),
46: (3453, 5, 'mOGAG??G?G?@C??GO??????D???A@?E???????_????g?@C?A????C????Q?O?????K?_O??A??GGO?@??A????_S???????G?????GCC???O??E?????A???G?G?H_???????AS??O????O_?c???????O??ACH????@?_?@??C??'),
}
def uc_def(l,k,t=0):
    if t>k:return 0
    k-=t
    return moore(k)-sum(2**(k-min(j,l-j)) for j in range(l) if min(j,l-j)<=k)
def cost(l,ds,K=4):
    return sum(uc_def(l,k,t) for t in ds for k in range(K+1))
def pen(t,s):
    return 16*t+4*s-(10 if (t,s)==(1,0) else 0)-(9 if (t,s)==(0,1) else 0)
def lower(n,tx,sx,ty,sy):
    qx,qy=2*tx+sx,2*ty+sy
    ax=max(14*tx+10*sx,56-n-qy);ay=max(14*ty+10*sy,56-n-qx)
    return 7*(ax+ay)-pen(tx,sx)-pen(ty,sy)
def main():
    assert [[cost(l,[t]) for t in range(3)] for l in range(3,9)]==[[22,8,2],[15,5,1],[8,2,0],[5,1,0],[2,0,0],[1,0,0]]
    opts=[(t,s) for t in range(4) for s in range(7) if 2*t+s<=6]
    assert len(opts)==16
    expected={44:162,46:138,48:112,50:84,52:56,54:28}
    for n,v in expected.items():
        vals=[lower(n,*p,*q) for p,q in product(opts,repeat=2)]
        assert len(vals)==256 and min(vals)==v
        w5=n*(5*n-83)//2
        w,diam,s=(WITNESSES|EXTRA)[n]
        a=decode(s); d=[distances(a,x) for x in range(n)]
        assert len(a)==n and (sum(map(sum,d))//2,max(map(max,d)))==(w,diam)
        lower_w=w5+(v+1)//2+8
        assert lower_w>w
        print(n,'min scalar',v,'lower W',lower_w,'witness W',w,'diam',diam)
    print('PASS 1,536 scalar profiles and six literal witnesses')
    if '--random' in sys.argv:
        random_diagnostics()
def random_diagnostics():
    import networkx as nx,random
    rr=random.Random(6607);basis_tests=far_tests=0;min_margin=10**9
    for n in range(8,66,2):
        for z in range(30):
            G=nx.random_regular_graph(3,n,seed=rr.randrange(2**32))
            if not nx.is_connected(G):continue
            D=dict(nx.all_pairs_shortest_path_length(G));S=sum(moore(k)-sum(d<=k for d in D[x].values()) for x in G for k in range(5))
            C=nx.cycle_basis(G); b=sum(cost(len(c),[min(D[x][u] for u in c) for x in G]) for c in C)
            assert S>=b,(n,S,b,C)
            basis_tests+=1
            for x in G:
                for y in G:
                    if x>=y or D[x][y]<7:continue
                    t=[];s=[];de=[];q=[]
                    for v in (x,y):
                        t.append(sum(G.has_edge(u,w) for u in G[v] for w in G[v] if u<w))
                        q.append(10-sum(d<=2 for d in D[v].values()));s.append(q[-1]-2*t[-1]);de.append(46-sum(d<=4 for d in D[v].values()))
                        assert s[-1]>=0
                    low=7*sum(de)-sum(pen(a,b) for a,b in zip(t,s))
                    assert S>=low,(n,x,y,S,low,t,s,de)
                    min_margin=min(min_margin,S-low);far_tests+=1
    print('PASS random basis',basis_tests,'far pairs',far_tests,'min margin',min_margin)
if __name__=='__main__':main()
