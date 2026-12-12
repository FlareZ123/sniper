from itertools import combinations
from functools import lru_cache

def kernel_coeff(n, es):
    m=len(es)
    @lru_cache(None)
    def P(a,b,exclude=()):
        adj=[[] for _ in range(n)]
        for i,(u,v) in enumerate(es):
            if i not in exclude:adj[u].append(v);adj[v].append(u)
        def walk(v,vis):
            if v==b:return 1
            return sum(walk(w,vis|1<<w) for w in adj[v] if not vis>>w&1)
        return walk(a,1<<a)
    # cycles in core, each starts at min vertex, count edge identities
    adj=[[] for _ in range(n)]
    for i,(u,v) in enumerate(es):adj[u].append((v,i));adj[v].append((u,i))
    def dfs(s,v,vis,first,last):
        c=0
        for w,i in adj[v]:
            if w==s and i!=last and first<i:c+=1
            elif w>s and not vis>>w&1:c+=dfs(s,w,vis|1<<w,first,i)
        return c
    C0=sum(P(a,b) for a,b in combinations(range(n),2))+sum(dfs(s,w,(1<<s)|(1<<w),i,i) for s in range(n) for w,i in adj[s] if w>s)
    A=[sum(P(a,v,(i,)) for a in range(n) for v in e) for i,e in enumerate(es)]
    B=[1+P(*e,(i,)) for i,e in enumerate(es)]
    D={(i,j):sum(P(a,b,(i,j)) for a in es[i] for b in es[j]) for i,j in combinations(range(m),2)}
    return C0,A,B,D

def val(coeff,ns):
    c,A,B,D=coeff
    return c+sum(a*x+b*x*(x-1)//2 for a,b,x in zip(A,B,ns))+sum(d*ns[i]*ns[j] for (i,j),d in D.items())
