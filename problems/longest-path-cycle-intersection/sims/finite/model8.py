"""Eight-site edge and literal simple-path primitives for exact diagnostics."""
from functools import lru_cache

N=8
def edge(a,b):return tuple(sorted((a,b)))
def edges(word):return [edge(word[i],word[(i+1)%N]) for i in range(N)]
def canon(b):
    return min(seq[i:]+seq[:i] for s in (1,-1) for t in range(N)
               for z in (1,-1) for seq in [tuple((s*x+t)%N for x in b[::z])]
               for i in [seq.index(0)])
@lru_cache(None)
def paths(es,a,b):
    if a==b:return ((),)
    adj={i:[] for i in range(N)}
    for u,v in es:adj[u].append(v);adj[v].append(u)
    out=[]
    def dfs(x,seen,p):
        if x==b:out.append(tuple(p));return
        for y in adj[x]:
            if y not in seen:dfs(y,seen|{y},p+[edge(x,y)])
    dfs(a,{a},[])
    return tuple(out)

