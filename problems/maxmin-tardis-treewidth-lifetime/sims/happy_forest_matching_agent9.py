"""Exact value DP for Happy MaxMinTaRDiS on trees; Python 3, networkx, numpy, scipy.
Run without arguments for small replay. Proof and witness reconstruction in ../im-results/happy-forest-matching-agent9.md.
"""
import itertools
import networkx as nx
import numpy as np
from scipy.optimize import linear_sum_assignment
NEG=-10**8
STATES=((0,0),(0,1),(1,1))
def happy_dp(T,tau):
    if not T: return 0
    if len(T)==1: return 1
    tau=min(tau,T.number_of_edges())
    if tau<max(dict(T.degree()).values()):return None
    def matching(children, colors, condition):
        if not children:return 0
        if len(children)>len(colors):return NEG
        mat=np.array([[max((dps[v][c][a,b] for a,b in STATES if condition(v,c,a,b)),default=NEG) for c in colors] for v in children],dtype=np.int64)
        r,c=linear_sum_assignment(mat,maximize=True)
        if (mat[r,c]<0).any():return NEG
        return int(mat[r,c].sum())
    root=next(iter(T)); par={root:None}; order=[root]
    for v in order:
        for u in T[v]:
            if u!=par[v]:par[u]=v;order.append(u)
    dps={}
    for v in reversed(order):
        children=[u for u in T[v] if par[u]==v]; dps[v]={}
        for t in (range(1,tau+1) if v!=root else [tau+1]):
            avail=[c for c in range(1,tau+1) if c!=t]
            val={s:NEG for s in STATES}
            def put(key,x):
                if x>=0:val[key]=max(val[key],x)
            x=matching(children,avail,lambda u,c,a,b:a==0 and b==0)
            if x>=0:put((1,1),x+1)
            for u in children:
                for c in avail:
                    base=dps[u][c][1,1]
                    if base<0:continue
                    y=matching([w for w in children if w!=u],[h for h in avail if h!=c],lambda w,h,a,b:a==0 and (b==0 or h>c))
                    if y>=0:put((int(t<c),1),base+y)
            x=matching(children,avail,lambda u,c,a,b:a==0 and (b==0 or c>t))
            put((0,0),x)
            for u in children:
                for c in avail:
                    if c>=t:continue
                    base=dps[u][c][0,1]
                    if base<0:continue
                    y=matching([w for w in children if w!=u],[h for h in avail if h!=c],lambda w,h,a,b:a==0)
                    if y>=0:put((0,1),base+y)
            dps[v][t]=val
    return max(dps[root][tau+1].values())

def brute(T,tau):
    V=list(T); n=len(V); E=list(T.edges()); idx={v:i for i,v in enumerate(V)}
    closed=[(1<<idx[v])|sum(1<<idx[u] for u in T[v]) for v in V]
    full=(1<<n)-1
    def cover(mask):
        for k in range(n+1):
            for S in itertools.combinations(range(n),k):
                m=0
                for s in S:m|=mask[s]
                if m==full:return k
    gamma=cover(closed)
    used={v:set() for v in V}; labels=[]; best=-1
    paths=[[nx.shortest_path(T,u,v) for v in V] for u in V]
    def visit(i):
        nonlocal best
        if best==gamma:return
        if i==len(E):
            cols={frozenset(e):c for e,c in zip(E,labels)}
            masks=[]
            for row in paths:
                mask=0
                for j,p in enumerate(row):
                    ts=[cols[frozenset((a,b))] for a,b in zip(p,p[1:])]
                    if all(a<b for a,b in zip(ts,ts[1:])):mask|=1<<j
                masks.append(mask)
            best=max(best,cover(masks));return
        u,v=E[i]
        for c in range(1,tau+1):
            if c in used[u] or c in used[v]:continue
            used[u].add(c);used[v].add(c);labels.append(c)
            visit(i+1)
            labels.pop();used[u].remove(c);used[v].remove(c)
            if best==gamma:return
    visit(0)
    return None if best<0 else best

def sharp_tree(D):
    T=nx.Graph()
    for i in range(D):
        u=(i,);T.add_edge((),u)
        for j in range(D-1):T.add_edges_from([(u,(i,j)),((i,j),(i,j,0))])
    return T
if __name__=="__main__":
    count=0
    for n in range(2,8):
        for T in nx.nonisomorphic_trees(n):
            D=max(dict(T.degree()).values())
            for tau in range(D,min(D+2,n-1)+1):
                assert happy_dp(T,tau)==brute(T,tau),(T.edges(),tau)
                count+=1
    print("small brute comparisons:",count)
    for D in range(2,7):
        T=sharp_tree(D)
        vals=[happy_dp(T,t) for t in range(D,2*D+1)]
        assert vals==[D*(D-1)+(t>=2*D-1) for t in range(D,2*D+1)],(D,vals)
        print(D,vals)
