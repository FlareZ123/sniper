"""Independent literal PSD closure checks and explicit multipartite witnesses."""
from collections import Counter
import networkx as nx


def partitions(n, cap=None):
    if n == 0:
        yield ()
    else:
        for a in range(min(n, cap or n), 0, -1):
            for tail in partitions(n-a, a):
                yield (a,) + tail


def base(parts):
    P = []
    at = 0
    for a in parts:
        P.append(list(range(at, at+a)))
        at += a
    return nx.complete_multipartite_graph(*parts), P


def prediction(p):
    m = sum(p)
    if len(p) == 2 and p[1] == 1: return True
    if p[0] == 1: return m <= 6
    return p in {(2,2), (3,2), (3,3), (2,1,1), (2,2,1)}


def bits(w):
    while w:
        b = w & -w
        yield b.bit_length()-1
        w ^= b


class Literal:
    def __init__(self,H):
        self.edges = list(map(lambda e:tuple(sorted(e)), H.edges()))
        self.num = len(self.edges)
        self.all = (1<<self.num)-1
        self.idx = {e:i for i,e in enumerate(self.edges)}
        self.adj = [sum(1<<j for j,f in enumerate(self.edges) if j!=i and set(e)&set(f)) for i,e in enumerate(self.edges)]
    def mask(self,es):
        return sum(1<<self.idx[tuple(sorted(e))] for e in set(map(lambda e:tuple(sorted(e)),es)))
    def components(self,w):
        while w:
            todo=w&-w; c=0
            while todo:
                c |= todo
                reach=0
                for i in bits(todo): reach |= self.adj[i]
                todo = reach & w & ~c
            yield c
            w ^= c
    def fort(self,w):
        return bool(w) and all((self.adj[i]&c).bit_count()!=1 for c in self.components(w) for i in bits(self.all^w))
    def residual(self,w):
        while w:
            kill=0
            for c in self.components(w):
                for i in bits(self.all^w):
                    t=self.adj[i]&c
                    if t and t&(t-1)==0: kill |= t
            if not kill: break
            w ^= kill
        return w
    def free(self,w):
        # Direct literal forcing equivalence: no fort contained in w.
        return self.residual(w)==0
    def exchange(self):
        r=[self.residual(w) for w in range(self.all+1)]
        for w,c in enumerate(r):
            for x in bits(c):
                for y in bits(c & ~r[w^(1<<x)]):
                    if (1<<x)&r[w^(1<<y)]: return False
        return True


def cycle_word(groups):
    groups=sorted([list(g) for g in groups if g],key=len,reverse=True)
    big=groups[0]; q=len(big); gaps=[[] for _ in big]; i=0
    assert sum(map(len,groups[1:]))>=q
    for g in groups[1:]:
        for v in g:
            gaps[i%q].append(v); i+=1
    assert all(gaps)
    return [v for u,gap in zip(big,gaps) for v in [u,*gap]]


def cycle_edges(w): return list(zip(w,w[1:]+w[:1]))


def tree_path(P,B,groups):
    w=cycle_word([P[:-1],*groups]); i=w.index(P[0]); w=w[i:]+w[:i]+[P[-1]]
    return list(zip(w,w[1:]))


def rank_witness(H, P, i, t, L):
    A=P[i]; groups=[g for j,g in enumerate(P) if j!=i]; B=sum(groups,[])
    A1=A[:t]; A2=A[:t-1]+[A[t]]; common=A[:t-1]; union=A[:t+1]
    for X in [A1,A2]:
        T=tree_path(X,B,groups)
        assert len(T)==len(B)+t-1 and all(H.has_edge(*e) for e in T) and L.fort(L.mask(T))
        TT=nx.Graph(T)
        for e in H.subgraph(X+B).edges():
            if not TT.has_edge(*e):
                p=nx.shortest_path(TT,*e); assert L.fort(L.mask(list(zip(p,p[1:]))+[e]))
    T=nx.minimum_spanning_tree(H.subgraph(common+B)); assert len(T.edges())==len(B)+t-2 and L.free(L.mask(T.edges()))
    F=[]
    for X in [[union[0],B[0]],union[1:]+B[1:]]:
        T=nx.minimum_spanning_tree(H.subgraph(X)); assert nx.is_tree(T); F+=list(T.edges())
    assert len(F)==len(B)+t-1 and L.free(L.mask(F))


def bridge_witness(H,P,L):
    p=tuple(map(len,P)); m=sum(p)
    if p[0]==1:
        es=cycle_edges([0,1,2])+cycle_edges([3,4,5])+[(2,3)]
    elif len(p)==2:
        A,B=P; es=[(x,y) for x in A[:2] for y in B]+[(A[2],B[0])]
    elif p[0]>=3:
        A,B,C=P; assert p==(p[0],p[0],1)
        es=[(x,y) for x in [A[0],C[0]] for y in B]+[(x,B[0]) for x in A[1:-1]]
    else:
        A=P[0]; R=P[1:]; w=cycle_word(R); es=cycle_edges(w)+[(A[0],w[0])]
    J=nx.Graph(es); assert len(J)<m and nx.is_connected(J) and list(nx.bridges(J))
    assert L.fort(L.mask(es))
    # Proper-support forest spanning its support is independent if no proper tree.
    T=nx.minimum_spanning_tree(J); assert L.free(L.mask(T.edges()))


def main():
    counts=Counter()
    for m in range(2,15):
        for p in partitions(m):
            if len(p)<2:continue
            H,P=base(p); L=Literal(H); pred=prediction(p)
            if L.num<=16:
                got=L.exchange(); assert got==pred,(p,got,pred); counts['literal exchange']+=1
            if pred:
                counts['positive partition']+=1
                continue
            for i,A in enumerate(P):
                b=m-len(A); s=max(len(g) for j,g in enumerate(P) if j!=i); t=max(2,2*s-b+1)
                if b>=2 and t<len(A):
                    rank_witness(H,P,i,t,L); counts['rank obstruction']+=1; break
            else:
                bridge_witness(H,P,L); counts['bridge obstruction']+=1
    print(dict(counts))


if __name__=='__main__':main()
