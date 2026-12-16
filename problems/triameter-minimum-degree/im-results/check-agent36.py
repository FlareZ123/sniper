"""Sanity checks for the closed-form extremum; Python 3 + NetworkX."""
from itertools import product, combinations
import networkx as nx

def formula(n,d):
    q,r=divmod(n,d+1)
    if d==1: return 2*n-2
    if q==1: return (3,4,6)[min(r,2)]
    return 6*q-5+2*r if r<=2 else 6*q

def leg(m,d):
    # (internal extra weights, incoming weight at root neighbor, root demand)
    if m==0:return (0,0,0)
    a,b=d-1,d-2
    internal=0 if m==1 else a+b*((m-2)//3)
    incoming=(a if m==2 else b) if m%3==2 else 0
    req=(a if m==1 else b) if m%3==1 else 0
    return internal,incoming,req

def cost(ms,d,odd):
    I,J,E=zip(*(leg(m,d) for m in ms))
    k=sum(m>0 for m in ms)
    if odd:
        return 3+sum(ms)+sum(I)+max(sum(E),max(d-2-(m>0)-j for m,j in zip(ms,J)),0)
    return 1+sum(ms)+sum(I)+max(max(E),d-k-sum(J),0)

def model_maximum(n,d):
    # Separate leaf-first demand covering recurrence. For m>=3 adding
    # three to a leg changes only its total cost, by d+1. Lengths 0,1,2
    # are exceptional, so templates use 0..5 with extensions from 3..5.
    if d==1:return 2*n-2
    vals=[]
    for ms in product(range(6),repeat=3):
        for odd in (0,1):
            if not odd and sum(m>0 for m in ms)<2:continue
            c=cost(ms,d,odd)
            if c>n:continue
            q=(n-c)//(d+1) if max(ms)>=3 else 0
            vals.append(2*sum(ms)+3*odd+6*q)
    return max(vals)

def atlas_check():
    actual={}
    for g in nx.graph_atlas_g():
        n=len(g)
        if n<3 or not nx.is_connected(g):continue
        d=min(dict(g.degree()).values())
        dist=dict(nx.all_pairs_shortest_path_length(g))
        p=max(dist[a][b]+dist[a][c]+dist[b][c] for a,b,c in combinations(g,3))
        actual[n,d]=max(actual.get((n,d),0),p)
    for (n,d),p in actual.items():
        assert formula(n,d)==p,(n,d,p,formula(n,d))
    print("atlas matches",len(actual),"parameter pairs")

if __name__=="__main__":
    atlas_check()
    for d in range(2,11):
        for n in range(d+1,100):
            assert formula(n,d)==model_maximum(n,d),(n,d)
    print("weighted-model check: d=2..10, n<=99 passed")
