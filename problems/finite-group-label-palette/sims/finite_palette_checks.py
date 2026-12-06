import networkx as nx
from itertools import product,combinations
from collections import Counter
from math import gcd,prod
from sympy import Matrix,ZZ
from sympy.matrices.normalforms import smith_normal_form
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'infinite-group-label-palette'/'sims'))
from palette_reductions import coloring,pad

def partitions(m,k):
    if m==0:
        if k==0:yield ()
        return
    def go(x,r):
        if len(x)==m:
            if r==k:yield tuple(x)
            return
        for i in range(min(r+1,k)):
            if max(r,i+1)+m-len(x)-1>=k:yield from go(x+[i],max(r,i+1))
    yield from go([0],1)

def torsion(mods,d):return prod(gcd(x,d) for x in mods)
def direct(G,mods):
    H=list(product(*(range(d) for d in mods)));E=list(G.edges());out=Counter()
    for z in product(H,repeat=len(E)):
        W={v:[0]*len(mods) for v in G}
        for (u,v),a in zip(E,z):
            for i,(x,d) in enumerate(zip(a,mods)):
                W[u][i]=(W[u][i]+x)%d;W[v][i]=(W[v][i]+x)%d
        if all(W[u]!=W[v] for u,v in E):out[len(set(z))]+=1
    return out

def snf_counts(G,types):
    E=list(G.edges());m=len(E);out=[Counter() for _ in types]
    for k in range(1,m+1):
        if k>max(map(prod,types)):break
        for c in partitions(m,k):
            W={v:[0]*k for v in G}
            for (u,v),j in zip(E,c):W[u][j]+=1;W[v][j]+=1
            A=[tuple(a-b for a,b in zip(W[u],W[v])) for u,v in E]
            A.extend(tuple(int(l==i)-int(l==j) for l in range(k)) for i,j in combinations(range(k),2))
            if not all(any(r) for r in A):continue
            A=list({min(r,tuple(-a for a in r)) for r in A})
            for b in range(1<<len(A)):
                J=[r for i,r in enumerate(A) if b>>i&1]
                if J:
                    S=smith_normal_form(Matrix(J),domain=ZZ)
                    D=[abs(int(S[i,i])) for i in range(min(S.shape)) if S[i,i]]
                else:D=[]
                for h,mods in enumerate(types):
                    if k<=prod(mods):out[h][k]+=(-1)**b.bit_count()*prod(mods)**(k-len(D))*prod(torsion(mods,d) for d in D)
    return out

if __name__=='__main__':
    graphs=[nx.path_graph(3),nx.path_graph(4),nx.star_graph(3),nx.cycle_graph(3),nx.cycle_graph(4),nx.Graph([(0,1),(1,2),(2,0),(2,3)])]
    types=[(2,),(3,),(4,),(2,2),(5,),(6,),(8,),(4,2),(2,2,2),(9,),(3,3)]
    ct=0
    for G in graphs:
        out=snf_counts(G,types)
        for h,mods in enumerate(types):
            assert +out[h]==direct(G,mods),(G.edges(),mods,+out[h],direct(G,mods))
            ct+=1
    print('SNF enumerators:',ct,'graph/group cases')
    X=nx.complete_graph(4);H=nx.line_graph(X);c=coloring(H,3);G,L=pad(H,{v:6 for v in H})
    for mods,a,b in [((9,),(1,),(4,)),((3,3),(1,0),(0,1))]:
        W={v:tuple((6*x+c[v]*(y-x))%d for x,y,d in zip(a,b,mods)) for v in H}
        assert all(W[u]!=W[v] for u,v in H.edges()) and all(w not in (a,b) for w in W.values())
    print('order-9 two-label reductions: both groups')
