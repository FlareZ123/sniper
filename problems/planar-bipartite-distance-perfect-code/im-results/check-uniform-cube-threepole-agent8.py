"""Direct all-residue local CSP and hexagonal-prism pin certificate."""
import networkx as nx
from collections import Counter,deque
from itertools import permutations,product

def profiles(G,v,d,c):
    P=list(G[v]);G=G.copy();G.remove_node(v);V=list(G)
    N={u:tuple(G[u])+((None,) if u in P else ()) for u in V};L=2*d+1
    dom={u:[(0,None)]+[(r,w) for r in range(1,d+1) for w in N[u]] for u in V}
    def a(s,u):return s[0] if s[1]==u else -s[0]
    def prop(D):
        Q=deque((u,v) for u,v in G.edges for u,v in ((u,v),(v,u)))
        while Q:
            u,v=Q.popleft();vals={a(t,u) for t in D[v]}
            new=[s for s in D[u] if (c-a(s,v)+d)%L-d in vals]
            if not new:return False
            if len(new)!=len(D[u]):
                D[u]=new;Q.extend((w,u) for w in G[u] if w!=v)
        return True
    out=Counter()
    def rec(D):
        if not prop(D):return
        u=min((v for v in V if len(D[v])>1),key=lambda v:len(D[v]),default=None)
        if u is None:out[tuple(a(D[w][0],None) for w in P)]+=1;return
        for s in D[u]:rec(D | {u:[s]})
    rec(dom);return out

def cube_check():
    G=nx.cubical_graph();n=0
    for d in range(1,21):
        L=2*d+1
        for c in range(1,L):
            p=profiles(G,0,d,c);q=Counter()
            if 4*c>L and 2*c<L:
                B=L-2*c;q[(B,)*3]=1
                if 3*c<=L:
                    for r in set(permutations((L-3*c,-c,-c))):q[r]=1
            assert p==q,(d,c,p,q)
            n+=1
    print('cube profiles',n,'all agree')

def prism_pin():
    G=nx.circular_ladder_graph(6);P=[1,6,5];G.remove_node(0)
    V=list(G);out=Counter();examples=[]
    for bits in product((0,1),repeat=len(V)):
        x=dict(zip(V,bits));cov={u:x[u]+sum(x[w] for w in G[u]) for u in G}
        if all(cov[u]<=1 if u in P else cov[u]==1 for u in G):
            sig=tuple(0 if x[u] else -1 if cov[u] else 1 for u in P)
            out[sig]+=1;examples.append(tuple(u for u in V if x[u]))
    assert out==Counter({(0,1,0):1}) and examples==[(1,5,9)]
    print('hexagonal prism pin',out,examples)
if __name__=='__main__':cube_check();prism_pin()
