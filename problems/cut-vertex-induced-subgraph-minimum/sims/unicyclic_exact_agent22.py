"""Exhaustive unicyclic candidate diagnostics. Requires networkx.
Every unicyclic graph arises by adding one nonedge to a spanning tree.
Isomorphic duplicates are retained; all counts are exact integers.
"""
import networkx as nx
from itertools import combinations
import math,sys

def T(n):return n*(n+1)//2
def F(c,r,a):
    b=r-a;U=2**a;V=1+T(b)
    return T(c-2)+(c-1)*(U+V)+U*V+a+T(b)

def check_pair(A,path,deg):
    n=len(A);m=len(path);S=set(path)
    W=[];O=0;marks=[]
    def dfs(v,p):
        w=1;o=0
        for u in A[v]:
            if u==p or u in S:continue
            z,q=dfs(u,v);w*=1+z;o+=z+q
        return w,o
    for v in path:
        w,o=dfs(v,-1);W.append(w);O+=o
        if w>1:marks.append(v)
    N=O+math.prod(W)
    for i in range(m):
        z=1
        for j in range(m-1):z*=W[(i+j)%m];N+=z
    c=len(marks)+sum(deg[v]>=2 for v in range(n) if v not in S)
    if c==0:return N,c,True
    if len(marks)!=1:return N,c,False
    v=marks[0]
    C={v}|{u for u in range(n) if u not in S and deg[u]>=2}
    CD={u:sum(z in C for z in A[u]) for u in C}
    if len(C)==1:target=v
    else:
        if CD[v]!=1 or max(CD.values())>2:return N,c,False
        ends=[u for u,d in CD.items() if d==1]
        if len(ends)!=2:return N,c,False
        target=ends[0] if ends[1]==v else ends[1]
    return N,c,all(A[u][0]==target for u in range(n) if u not in S and deg[u]==1)

def exhaustive(maxn):
    tested=0;eq=0
    for n in range(3,maxn+1):
        opts={c:min(F(c,n-c,a) for a in range(1,n-c-1)) for c in range(1,n-2)}
        count=equal=0
        for G in nx.nonisomorphic_trees(n):
            A=[list(G[v]) for v in range(n)];deg=[len(z) for z in A]
            for i,j in combinations(range(n),2):
                if j in A[i]:continue
                path=nx.shortest_path(G,i,j)
                N,c,can=check_pair(A,path,deg);count+=1
                if c==0:assert N==1+2*T(n-1)
                else:
                    assert N>=opts[c],(n,c,N,opts[c],list(G.edges),i,j)
                    if N==opts[c]:
                        assert can,(n,c,N,list(G.edges),i,j);equal+=1
        print(n,count,equal,flush=True);tested+=count;eq+=equal
    print('total spanning-tree-plus-edge encodings',tested,'positive-cut equality',eq,flush=True)
if __name__=='__main__':exhaustive(int(sys.argv[1]) if len(sys.argv)>1 else 13)
