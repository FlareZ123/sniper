#!/usr/bin/env python3
"""Independent exact DD2-tree domination regression, Agent 37, Dec 1 2026.
Run python3 dd2-gap-agent37.py --census 17 (requires networkx for census).
The proof is analytic; DP is corroboration only.
"""
import argparse
from itertools import combinations

INF=10**9
def adj_of(n,edges):
    adj=[[] for _ in range(n)]
    for u,v in edges: adj[u].append(v);adj[v].append(u)
    return adj

def tree_min(adj,mode):
    # mode: 0 ordinary, 1 certified, 2 DD2
    n=len(adj); parent=[-2]*n;parent[0]=-1;order=[0]
    for v in order:
        for u in adj[v]:
            if parent[u]==-2:parent[u]=v;order.append(u)
    d=[None]*n
    for v in reversed(order):
        children=[u for u in adj[v] if parent[u]==v]
        mat=[]
        for p in (0,1):
            row=[]
            for s in (0,1):
                a=[0,INF,INF]
                for u in children:
                    b=[INF]*3
                    for t,z in enumerate(a):
                        for q in (0,1):
                            j=min(2,t+(q if not s else 1-q))
                            b[j]=min(b[j],z+d[u][s][q])
                    a=b
                extra=(p if not s else 1-p) if v else 0
                ok=[t for t in range(3) if (t+extra>=1 if not s else mode==0 or (t+extra!=1 if mode==1 else t+extra>=2))]
                row.append(s+min((a[t] for t in ok),default=INF))
            mat.append(row)
        d[v]=mat
    return min(d[0][0])

def dd2(adj):
    n=len(adj)
    if n<3:return False
    L={u for u in range(n) if len(adj[u])==1}
    S={u for u in range(n) if any(v in L for v in adj[u])}
    W={u for u in S if sum(v in L for v in adj[u])==1}
    return all(set(adj[u])-S-L for u in W)

def subset_min(adj):
    n=len(adj);full=set(range(n));g=c=None
    for k in range(n+1):
        for d in combinations(range(n),k):
            D=set(d)
            if set.union(D,*(set(adj[u]) for u in D))!=full:continue
            if g is None:g=k
            if all(len(set(adj[u])-D)!=1 for u in D):
                return g,k
    raise AssertionError("all vertices certified")

def arms(k,h,strong=False,pad=0):
    edges=[];n=1
    for j in range(k):
        a,b,s,l=range(n,n+4);n+=4
        edges.extend([(0,a),(a,b),(b,s),(s,l)])
        for _ in range(int(strong)+(pad if j==0 else 0)):
            edges.append((s,n));n+=1
    for j in range(h):
        a,b=range(n,n+2);n+=2;edges.extend([(0,a),(a,b)])
    return adj_of(n,edges)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--census",type=int,default=0)
    args=parser.parse_args()
    original=adj_of(12,[(0,1),(1,2),(2,3),(3,4),(3,5),(0,6),(6,7),(7,8),(8,9),(0,10),(10,11)])
    reverse=adj_of(14,[(0,3),(3,1),(1,4),(4,2),(0,5),(5,8),(1,6),(6,9),(2,7),(7,10),(11,12),(11,13),(3,11)])
    for a,expected in [(original,(4,5)),(reverse,(5,5))]:
        assert subset_min(a)==expected
        assert (tree_min(a,0),tree_min(a,1))==expected
        assert tree_min(a,2)<INF
    cnt=0
    for k in range(1,21):
        for h in range(1,21):
            for strong in (False,True):
                a=arms(k,h,strong)
                assert dd2(a)
                assert (tree_min(a,0),tree_min(a,1))==(k+h+1,k+h+min(k,h+1))
                cnt+=1
    for d in range(1,21):
        for pad in range(6):
            a=arms(d+1,d,pad=pad)
            assert tree_min(a,1)-tree_min(a,0)==d
            cnt+=1
    print("family checks",cnt)
    if args.census:
        import networkx as nx
        for n in range(3,args.census+1):
            count=gap=0
            for G in nx.nonisomorphic_trees(n):
                a=[list(G[u]) for u in range(n)]
                if not dd2(a):continue
                count+=1
                g=tree_min(a,0);c=tree_min(a,1)
                assert 0<=c-g<=max(0,(g-2)//2)
                assert c-g<=max(0,(n-5)//6)
                gap=max(gap,c-g)
            assert gap==max(0,(n-5)//6)
            print(n,count,gap)
if __name__=="__main__":main()
