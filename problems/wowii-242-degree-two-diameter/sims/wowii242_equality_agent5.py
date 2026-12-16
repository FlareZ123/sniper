"""Exact diagnostics for diameter + degree-two-neighborhood components.
NetworkX >=3.  No finite enumeration is a premise of the analytic proof.
"""
from collections import Counter
import networkx as nx


def gamma_tree(G):
    root=next(iter(G)); parent={root:None}; order=[root]
    for v in order:
        for w in G[v]:
            if w!=parent[v]: parent[w]=v; order.append(w)
    t={}; inf=len(G)+1
    for v in reversed(order):
        for p in (0,1):
            for z in (0,1):
                dp=[z,inf]
                for w in G[v]:
                    if parent.get(w)!=v: continue
                    dp=[dp[0]+t[w,z,0], min(dp[1]+min(t[w,z,0],t[w,z,1]),dp[0]+t[w,z,1])]
                t[v,p,z]=min(dp) if p else dp[1]
    return min(t[root,0,0],t[root,0,1])


def metrics(T):
    d=nx.single_source_shortest_path_length(T,next(iter(T))); a=max(d,key=d.get)
    da=nx.single_source_shortest_path_length(T,a); b=max(da,key=da.get)
    db=nx.single_source_shortest_path_length(T,b); D=da[b]
    deficit=sum(D-max(da[v],db[v]) for v in T)
    U={v for v in T if T.degree(v)==2}; W=U|{w for v in U for w in T[v]}
    q=nx.number_connected_components(T.subgraph(W))
    return D,q,deficit


def feasible(k,q):
    return q>=1 and (k-q+1)%2==0 and (q==1 or k>=3*q+1)


def penalty(k,q):
    if q==0:
        D=k+1; return D*D//4-D+1
    return 15*(q*q//4)-2*int(q%2==0 and k==3*q+1)


def bounds(k,q):
    if q==0: D=k+1; nmin=2*k+2
    elif feasible(k,q): D=2*k-q; nmin=2*k+2*q-2
    else: return None
    p=penalty(k,q); F=D*D//4+p
    return D,nmin,F,max(nmin,D//2+p)


def witness(k,q,n=None):
    D,nmin,F,threshold=bounds(k,q)
    if n is None: n=nmin
    assert n>=nmin
    T=nx.path_graph(D+1)
    pos=[]
    if q==0: pos=[1, D-1]+list(range(2,D-1))
    else:
        a=(k-q+1)//2; t=q-1; b=a-2-t
        if a==1: blocks=[2]
        else: blocks=[2]+[3]*(t//2)+[2]*b+[3]*(t-t//2)+[2]
        i=1
        for x in blocks:
            if x==3: pos.extend(range(i,i+3))
            i+=x+2
        assert i==D+2
    for j in pos: T.add_edge(j,len(T))
    while len(T)<n: T.add_edge(1,len(T))
    assert len(T)==n
    return T


def inspect(T, counts):
    n=len(T); k=gamma_tree(T); D,q,F=metrics(T)
    assert D+q<=2*k and q<=k//2
    if D+q==2*k:
        assert feasible(k,q)
        H=[v for v in T if T.degree(v)>1]
        assert nx.is_connected(T.subgraph(H)) and max(dict(T.subgraph(H).degree()).values())<=2
        counts['diameter equalities']+=1
    b=bounds(k,q)
    if b is None: return
    Dmax,nmin,Fmin,threshold=b
    assert D<=Dmax
    if D==Dmax:
        assert n>=nmin and F>=Fmin
        if q==0: counts['q0 diameter equalities']+=1
    if n>=threshold:
        assert n*(D+q)-F<=n*(Dmax+q)-Fmin
        counts['average envelope checks']+=1


def main():
    c=Counter()
    for n in range(2,17):
        for T in nx.nonisomorphic_trees(n):
            c['trees']+=1; inspect(T,c)
    for k in range(2,101):
        for q in range(k//2+1):
            if bounds(k,q) is None: continue
            D,nmin,F,threshold=bounds(k,q)
            # Minimum-order and moderate enlarged witnesses (extra leaves
            # at the two ends retain the exact total eccentricity deficit).
            for n in (nmin,nmin+7):
                T=witness(k,q,n)
                assert gamma_tree(T)==k
                assert metrics(T)==(D,q,F),(k,q,n,metrics(T),(D,q,F))
                c['sharp witnesses']+=1
    print(dict(c))

if __name__=='__main__': main()
