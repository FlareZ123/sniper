"""Independent checks of the #287 2-corona counterexample and lemmas."""
import networkx as nx
from itertools import combinations


def first_zero(degrees):
    ds=sorted(degrees,reverse=True)
    assert ds and ds[-1]>0
    k=0
    while ds:
        d=ds.pop(0)
        assert 0<d<=len(ds)
        ds=sorted([x-1 for x in ds[:d]]+ds[d:],reverse=True)
        k+=1
        assert min(ds,default=0)>=0
        if min(ds,default=0)==0:
            return k
    raise AssertionError


def gamma_exact(G):
    V=list(G)
    N=[sum(1<<V.index(u) for u in G[v]) for v in V]
    for r in range(2,len(V)+1):
        for S in combinations(range(len(V)),r):
            X=sum(1<<i for i in S)
            if all(X&x for x in N):
                return r
    raise AssertionError


def gamma_tree_dp(T):
    """Independent rooted-tree DP; state (parent included, vertex included)."""
    def visit(v,parent):
        kids=[visit(w,v) for w in T[v] if w!=parent]
        ans={}
        for p in (0,1):
            for x in (0,1):
                d={0:0,1:float('inf')}
                for a in kids:
                    e={0:float('inf'),1:float('inf')}
                    for covered in (0,1):
                        for b in (0,1):
                            z=covered|b
                            e[z]=min(e[z],d[covered]+a[x,b])
                    d=e
                ans[p,x]=x+(min(d.values()) if p else d[1])
        return ans
    dp=visit(next(iter(T)),None)
    return min(dp[0,0],dp[0,1])


def star_corona(p):
    G=nx.star_graph(p-1)
    for i in range(p):
        G.add_edges_from([(i,p+i),(p+i,2*p+i)])
    return G


def main():
    checked=0
    for p in range(3,201):
        G=star_corona(p)
        assert gamma_tree_dp(G)==2*p
        assert first_zero(dict(G.degree()).values())==(p-1)//3+2
        if p<=50:
            assert len(nx.max_weight_matching(nx.complement(G),maxcardinality=True))==3*p//2
        checked+=1
    bad=[]
    for p in range(3,201):
        if 2*p>3*p//2+(p-1)//3+2:
            bad.append(p)
    assert bad[0]==9 and 10 not in bad and all(p in bad for p in range(11,201))
    atlas=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<3 or not nx.is_connected(G): continue
        g=gamma_exact(G)
        k=first_zero(dict(G.degree()).values())
        nu=len(nx.max_weight_matching(nx.complement(G),maxcardinality=True))
        if 0<nu<n//2: assert g<=nu+1
        if nu==0: assert g==2 and k>=2
        if k==1: assert g<=nu+1
        assert g<=nu+k
        atlas+=1
    print(f'PASS: {checked} corona tree DPs, 48 complement matchings, {atlas} atlas graphs')
    print('first family counterexample p=9, n=27, gamma=18, complement matching=13, k=4')

if __name__=='__main__':main()
