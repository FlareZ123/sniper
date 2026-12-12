"""Exact homogeneous integer coefficient check, independent of A51's
stable-partition recurrence. u=1-w; every block has homogeneous degree |B|.
NetworkX graph atlas completeness is an external enumeration input."""
from collections import defaultdict, Counter
from math import comb
import networkx as nx

def poly(G):
    n=len(G);N=1<<n;adj=[0]*n
    for a,b in G.edges():adj[a]|=1<<b;adj[b]|=1<<a
    C=[0]*N;ind=[False]*N;ind[0]=True
    for S in range(1,N):
        a=(S&-S).bit_length()-1;R=S^(1<<a)
        ind[S]=ind[R] and not(adj[a]&R);c=int(ind[S]);B=(R-1)&R if R else -1
        while B>=0:
            if ind[R^B]:c-=C[B|(1<<a)]
            if B==0:break
            B=(B-1)&R
        C[S]=c
    P=[None]*N;P[0]={(0,0,0):1}
    for S in range(1,N):
        a=S&-S;R=S^a;B=R;out=defaultdict(int)
        while True:
            U=B|a;m=U.bit_count(); c=C[U]*(-1)**(m-1)
            if c:
                for (i,j,k),v in P[R^B].items():
                    for l in range(m+1):
                        b=c*v*comb(m,l)
                        out[i+1,j,k+l]+=b
                        if l:out[i,j+1,k+l]+=b
            if B==0:break
            B=(B-1)&R
        P[S]=out
    a=[{} for i in range(n+1)]
    for (i,j,k),v in P[-1].items():a[n-i][j,k]=v
    return a

def conv(D,a,b,c):
    for (i,j),x in a.items():
        for (k,l),y in b.items():D[i+k,j+l]+=c*x*y

if __name__=='__main__':
    num=0;bad=0;first=None;counts=Counter();total=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or not nx.is_connected(G):continue
        num+=1;counts[n]+=1;a=poly(G)
        for j in range(1,n):
            D=defaultdict(int);conv(D,a[j],a[j],j);conv(D,a[j-1],a[j+1],-j-1)
            total+=len(D);neg=[(k,v) for k,v in D.items() if v<0]
            if neg:
                bad+=1
                if first is None:
                    first=(G.copy(),j,dict(D));print('NEGATIVE',n,list(G.edges()),j,neg[:8],flush=True)
    print('tested',num,dict(counts),'negative differences',bad,'coefficients',total,flush=True)
    assert num==995 and total==482739 and bad==0
