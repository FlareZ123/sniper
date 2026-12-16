import networkx as nx
from functools import lru_cache

def bits(x):
    while x:
        a=x&-x
        yield a.bit_length()-1
        x^=a

checks=extensions=0
for G in nx.graph_atlas_g():
    n=len(G)
    if not n: continue
    N=[sum(1<<j for j in G[i]) for i in range(n)]
    V=(1<<n)-1
    def comps(w):
        while w:
            c=w&-w
            f=c
            while f:
                nxt=0
                for i in bits(f): nxt|=N[i]
                f=nxt&w&~c
                c|=f
            yield c
            w^=c
    @lru_cache(None)
    def cl(s):
        while True:
            add=0
            for c in comps(V^s):
                for i in bits(s):
                    a=N[i]&c
                    if a and not a&(a-1): add|=a
            if not add: return s
            s|=add
    I=[all(not(cl(s^(1<<i))&(1<<i)) for i in bits(s)) for s in range(V+1)]
    delta=min(map(int.bit_count,N))
    for s in range(V+1):
        if not I[s]: continue
        b=cl(s)
        if s.bit_count()<delta:
            assert any(I[s|1<<i] for i in bits(V^b))
            extensions+=1
        if any(I[s|1<<i] for i in bits(V^s)): continue
        for c in comps(V^b):
            boundary=0
            for i in bits(c): boundary|=N[i]
            assert min(N[i].bit_count() for i in bits(c)) <= (boundary&~c).bit_count()+1
            checks+=1
print("residual checks",checks,"small-set extensions",extensions)
assert (checks,extensions)==(4842,9807)
