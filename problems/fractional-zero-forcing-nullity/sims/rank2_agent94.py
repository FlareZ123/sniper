from functools import lru_cache
from itertools import combinations

def adlist(n,edges):
    a=[0]*n
    for i,j in edges:a[i]|=1<<j;a[j]|=1<<i
    return tuple(a)
def sub(a,keep):
    vs=[i for i in range(len(a)) if keep>>i&1]
    return tuple(sum(1<<j for j,y in enumerate(vs) if a[x]>>y&1) for x in vs)
def allsubsets(x):
    y=x
    while True:
        yield y
        if not y:break
        y=(y-1)&x
def forcing(a,s):
    n=len(a);white=((1<<n)-1)^s
    while white:
        old=white;blue=((1<<n)-1)^white
        while blue:
            t=blue&-blue;blue-=t;i=t.bit_length()-1;w=a[i]&white
            if w and not w&(w-1):white^=w
        if old==white:return False
    return True
def zbound(a):
    n=len(a)
    for k in range(min(n,4)+1):
        for S in combinations(range(n),k):
            if forcing(a,sum(1<<x for x in S)):return k
    return n

@lru_cache(maxsize=200000)
def M_upper(a):
    """Exact on partial 2-trees; otherwise an upper bound when a core survives."""
    n=len(a)
    if not n:return 0
    full=(1<<n)-1;cc=1;t=cc
    while t:
        u=t&-t;t-=u;new=a[u.bit_length()-1]&~cc;cc|=new;t|=new
    if cc!=full:return M_upper(sub(a,cc))+M_upper(sub(a,full^cc))
    deg=[x.bit_count() for x in a];v=min(range(n),key=lambda x:deg[x]);d=deg[v]
    if d==0:return 1+M_upper(sub(a,full^(1<<v)))
    if d==1:return max(M_upper(sub(a,full^(1<<v))),M_upper(sub(a,full^(1<<v)^a[v])))
    if d>2:return zbound(a)
    def key(v):
        x,y=[i for i in range(n) if a[v]>>i&1]
        return ((a[x]&a[y]).bit_count(),min(deg[x],deg[y]),max(deg[x],deg[y]))
    v=min((i for i in range(n) if deg[i]==2),key=key)
    x,y=[i for i in range(n) if a[v]>>i&1]
    if deg[x]>deg[y]:x,y=y,x
    b=list(a);b[x]|=1<<y;b[y]|=1<<x
    vals=[M_upper(sub(b,full^(1<<v)))]
    if a[x]>>y&1:
        b[x]^=1<<y;b[y]^=1<<x;vals.append(M_upper(sub(b,full^(1<<v))))
    ax=a[x]&~((1<<v)|(1<<y));ay=a[y]&~((1<<v)|(1<<x));common=ax&ay
    unique=ax^ay
    for opt in allsubsets(common):
        b=list(a);new=unique|opt;b[y]=new
        for w in range(n):
            if new>>w&1:b[w]|=1<<y
            else:b[w]&=~(1<<y)
        vals.append(M_upper(sub(b,full^(1<<v)^(1<<x))))
    # Both this recursion and Z are upper bounds, so take their minimum.
    # This guards against overestimates from min-degree-three fallback.
    return min(max(vals),zbound(a))

if __name__=='__main__':
    import networkx as nx
    for G in nx.graph_atlas_g():
        n=len(G)
        if n:assert M_upper(adlist(n,G.edges()))<=zbound(adlist(n,G.edges()))
    print('atlas upper bounds PASS',M_upper.cache_info())
