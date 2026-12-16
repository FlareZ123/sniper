"""Independent ten-vertex cut packing checks; no floating claim accepted.
Run with range arguments, e.g. python review11_pack10.py 0 2000.
The solver proposes, Python integer arithmetic certifies."""
from collections import Counter
from fractions import Fraction
from math import lcm
import hashlib,sys
import numpy as np
from scipy.optimize import linprog
n=10
E=[(i,j) for j in range(1,n) for i in range(j)]
C=np.array([[int(bool(s>>i&1)!=bool(s>>j&1)) for i,j in E] for s in range(2,1<<n,2)],dtype=np.int64)
B=np.full(len(C),-2.)
def certificate(m):
    ix=[k for k in range(len(E)) if m>>k&1]; A=C[:,ix]
    r=linprog(np.ones(len(ix)),A_ub=-A,b_ub=B,bounds=(0,None),method='highs')
    assert r.success
    q=[(k,Fraction(float(-v)).limit_denominator(10000)) for k,v in enumerate(r.ineqlin.marginals) if v<-1e-9]
    s=lcm(*(v.denominator for k,v in q));w=[int(v*s) for k,v in q];inds=[k for k,v in q]
    assert all(v>=0 for v in w)
    assert all(sum(w[i] for i,k in enumerate(inds) if A[k,j])<=s for j in range(len(ix)))
    value=Fraction(2*sum(w),s)
    return value,[(k,v) for (k,_),v in zip(q,w)],s
def witness():
    import networkx as nx
    m=534892250272;G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(e for i,e in enumerate(E) if m>>i&1)
    w={tuple(sorted(e)):6 for e in G.edges()}
    for i in [0,1,2]:w[i,9]=4
    for e in [(6,7),(6,8),(7,8)]:w[e]=3
    for e in [(0,1),(0,2),(1,2)]:w[e]=1
    assert all(sum(v for e,v in w.items() if i in e)==12 for i in range(n))
    assert all(sum(v for (i,j),v in w.items() if (s>>i^s>>j)&1)>=12 for s in range(1,1<<(n-1)))
    D=dict(nx.all_pairs_shortest_path_length(G))
    assert sum(v*D[i][j] for (i,j),v in w.items())==63
    dp={(1,0):0}
    for mask in range(1,1<<n,2):
        for v in range(n):
            if (mask,v) not in dp:continue
            for j in range(1,n):
                if mask>>j&1==0:
                    key=(mask|1<<j,j);dp[key]=min(dp.get(key,100),dp[mask,v]+D[v][j])
    assert min(dp[((1<<n)-1,j)]+D[j][0] for j in range(1,n))==12
if __name__=='__main__':
    data=open('candidates10.txt','rb').read();assert hashlib.sha256(data).hexdigest()=='2876a083f0c16216fe545a30e71796e42a5e760d348e5bbc79e324e78c203a48'
    ls=data.splitlines();lo=int(sys.argv[1]);hi=min(len(ls),int(sys.argv[2]));h=Counter();win=[]
    for j,line in enumerate(ls[lo:hi],lo):
        m,t=map(int,line.split());L,_,_=certificate(m);L=max(L,Fraction(n));r=t/L;h[r]+=1
        assert r<=Fraction(8,7)
        if r==Fraction(8,7):assert (m,t,L)==(534892250272,12,Fraction(21,2));win.append(m)
        if (j+1)%2000==0:print('progress',j+1,flush=True)
    witness()
    print('range',lo,hi,'hist',sorted((str(k),v) for k,v in h.items()),'winners',win,flush=True)
