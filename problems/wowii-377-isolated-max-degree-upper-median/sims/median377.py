import networkx as nx
from itertools import product
from collections import Counter
INF=10**9
def gamma(T):
    root=0; parent={root:-1}; order=[root]
    for v in order:
        for w in T[v]:
            if w != parent[v]: parent[w]=v; order.append(w)
    f={}
    for v in reversed(order):
        ch=[w for w in T[v] if parent[w]==v]
        for a,b in product(range(2),repeat=2):
            z=sum(min(f[w,0,a],f[w,1,a]) for w in ch)
            if not b:
                z=min((z-min(f[w,0,a],f[w,1,a])+f[w,1,a] for w in ch), default=INF)
            f[v,a,b]=min(INF,a+z)
    return min(f[root,0,0],f[root,1,0])
def check(T):
    n=len(T); deg=dict(T.degree()); D=max(deg.values()); Q={v for v in T if deg[v]==D and all(deg[w]<D for w in T[v])}; q=len(Q); g=gamma(T); r=g-q; L=sum(d==1 for d in deg.values()); u=sorted(deg.values())[n//2]; m=n-L
    assert u in (1,2)
    assert r>=u, (T.edges(),g,q,u)
    if u==2 and D>=3:
        assert any((D-3)*q+4+max(0,q-2*r-3*s) <= r+2*min(r+s,g//2)-(D-2)*s and q-s <= (D-1)*(r+s) for s in range(min(q,(r-1)//(D-2))+1)), (T.edges(),D,q,r)
        if D>=4: assert 3*r >= (D-3)*q+4
        else: assert 4*r >= 5
    return D,q,r,u
if __name__=='__main__':
    counts=Counter(); eq=Counter()
    for n in range(3,18):
        for T in nx.nonisomorphic_trees(n):
            D,q,r,u=check(T); counts[n]+=1
            if r==u: eq[D,q,u]+=1
    print('atlas',sum(counts.values()), 'equality',sum(eq.values()), 'eq median2',sum(v for k,v in eq.items() if k[2]==2))
    print('median2', sorted((k,v) for k,v in eq.items() if k[2]==2))
