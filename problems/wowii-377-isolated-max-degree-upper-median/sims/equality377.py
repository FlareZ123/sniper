import networkx as nx
from itertools import combinations
from collections import Counter
from median377 import gamma
def canon(T):
    def rep(v,p): return '('+''.join(sorted(rep(w,v) for w in T[v] if w!=p))+')'
    return min(rep(v,-1) for v in nx.center(T))
def gen():
    for m in range(2,13):
        for C in nx.nonisomorphic_trees(m):
            deg=dict(C.degree())
            if max(deg.values())<=3:
                force={v for v in C if deg[v]==3}
                free=list(set(C)-force)
                for bits in range(1<<len(free)):
                    M=force|{v for i,v in enumerate(free) if bits>>i&1}
                    if not M: continue
                    q=sum(not any(w in M for w in C[v]) for v in M)
                    L=len(M)+2
                    if not 1<=q<=7 or not L<=m<=q+5: continue
                    T=C.copy()
                    for v in C:
                        for _ in range((3 if v in M else 2)-deg[v]): T.add_edge(v,len(T))
                    if gamma(T)==q+2: yield (3,q,m+L,canon(T))
            if m==6 and max(deg.values())<=4:
                for M in combinations(C,2):
                    if C.has_edge(*M) or any(deg[v]>(4 if v in M else 2) for v in C):continue
                    T=C.copy()
                    for v in C:
                        for _ in range((4 if v in M else 2)-deg[v]):T.add_edge(v,len(T))
                    if gamma(T)==4:yield (4,2,12,canon(T))
if __name__=='__main__':
    s=set(gen()); c=Counter((d,q) for d,q,n,k in s); byn=Counter(n for d,q,n,k in s)
    print('complete median=2 equality classes (Delta>=3)', len(s), sorted(c.items()), sorted(byn.items()))
    for d,q,n,k in sorted(s): print(d,q,n,k)
