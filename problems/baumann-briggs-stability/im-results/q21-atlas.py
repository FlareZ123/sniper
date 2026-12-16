"""Exact finite check of the stronger completion <= actual edge excess claim.
Requires NetworkX; tested on 3.6.1. All nonempty atlas graphs, orders <= 7.
"""
import networkx as nx
from functools import lru_cache

@lru_cache(None)
def parts(n,r,lo=1):
    if r==0:
        return ((),) if n==0 else ()
    return tuple((a,)+p for a in range(lo,n//r+1) for p in parts(n-a,r-1,a))

@lru_cache(None)
def minimum(n,k,t,r):
    return min((sum(a*(a-1)//2 for a in p) for p in parts(n,r)
                if sum(min(a,t-1) for a in p)<k),default=10**9)

def evaluate(g):
    n=len(g)
    full=(1<<n)-1
    adj=[sum(1<<j for j in g[i]) for i in range(n)]
    omega=[0]*(full+1)
    alpha=[0]*(full+1)
    e=[0]*(full+1)
    for s in range(1,full+1):
        v=(s&-s).bit_length()-1
        u=s^(1<<v)
        omega[s]=max(omega[u],1+omega[u&adj[v]])
        alpha[s]=max(alpha[u],1+alpha[u&~adj[v]])
        e[s]=e[u]+(u&adj[v]).bit_count()
    r=alpha[full]
    @lru_cache(None)
    def cost(s,p):
        if p==1:
            return s.bit_count()*(s.bit_count()-1)//2-e[s]
        if s.bit_count()<=p:
            return 0
        a=s&-s
        b=s^a
        best=10**9
        u=b
        while True:
            z=u|a
            if (s^z).bit_count()>=p-1:
                best=min(best,z.bit_count()*(z.bit_count()-1)//2-e[z]+cost(s^z,p-1))
            if not u:
                break
            u=(u-1)&b
        return best
    c=cost(full,r)
    if c==0:
        return None
    qbest=10**9
    param=None
    for t in range(1,omega[full]+1):
        k=max(s.bit_count() for s in range(full+1) if omega[s]<t)+1
        q=e[full]-minimum(n,k,t,r)
        if q<qbest:
            qbest=q
            param=(n,k,t,r)
    return c,qbest,param,list(g.edges())

if __name__=='__main__':
    graphs=[g for g in nx.graph_atlas_g() if len(g)>0]
    ans=[x for g in graphs if (x:=evaluate(g))]
    print('graphs',len(graphs),'nonzero cases',len(ans))
    print('violations',[a for a in ans if a[0]>a[1]])
    print('max ratio',max(ans,key=lambda a:a[0]/a[1]))
    print('sharp count',sum(a[0]==a[1] for a in ans))
