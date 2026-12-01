#!/usr/bin/env python3
"""Independent exact regression for selector and zero-block reductions."""
from fractions import Fraction
from itertools import combinations, product


def bits(x):
    while x:
        b=x&-x; x^=b; yield b.bit_length()-1

class Graph:
    def __init__(self,n=0): self.a=[0]*n
    @property
    def n(self): return len(self.a)
    def add(self,n=1):
        start=self.n; self.a.extend([0]*n); return list(range(start,start+n))
    def edge(self,u,v):
        assert u!=v
        self.a[u]|=1<<v; self.a[v]|=1<<u
    def clique(self,vs):
        for u,v in combinations(vs,2): self.edge(u,v)
    def append(self,H):
        start=self.n; vs=self.add(H.n)
        for i,b in enumerate(H.a): self.a[start+i]=b<<start
        return vs
    def mis(self):
        # Maximal clique search in the complement, Bron-Kerbosch pivot.
        full=(1<<self.n)-1
        adj=[full^((1<<i)|a) for i,a in enumerate(self.a)]
        def visit(R,P,X):
            if not (P|X):
                yield R; return
            u=max(bits(P|X),key=lambda j:(P&adj[j]).bit_count())
            cand=P&~adj[u]
            while cand:
                x=cand&-cand; cand^=x; i=x.bit_length()-1
                yield from visit(R|x,P&adj[i],X&adj[i])
                P^=x; X|=x
        yield from visit(0,full,0)
    def valid_mis(self,m):
        cover=m
        for i in bits(m):
            if self.a[i]&m: return False
            cover|=self.a[i]
        return cover==(1<<self.n)-1
    def connected(self):
        if not self.n:return True
        s=1
        while True:
            t=s
            for i in bits(s):t|=self.a[i]
            if t==s:return t==(1<<self.n)-1
            s=t
    def star_free(self,k):
        def search(P,r):
            if not r:return True
            while P.bit_count()>=r:
                b=P&-P; P^=b
                if search(P&~self.a[b.bit_length()-1],r-1):return True
            return False
        return not any(search(a,k) for a in self.a)


def rank_rows(rows,p=0,stop=None):
    B={}
    for r in rows:
        a={j:(x%p if p else Fraction(x)) for j,x in r.items() if x and (not p or x%p)}
        while a:
            j=min(a); x=a[j]
            if j not in B:
                inv=pow(x,-1,p) if p else 1/x
                B[j]={k:((v*inv)%p if p else v*inv) for k,v in a.items()};break
            for k,v in B[j].items():
                z=a.get(k,0)-x*v
                if p:z%=p
                if z:a[k]=z
                elif k in a:del a[k]
        if stop is not None and len(B)>=stop:break
    return len(B)


def row(m,base):
    return {**{i:1 for i in bits(m&~base)},**{i:-1 for i in bits(base&~m)}}


def selector(X):
    H=Graph(); H.append(X)
    for _ in range(2):
        u,v=H.add(2); H.edge(u,v)
    G=Graph(); V=G.append(H); A=G.add(H.n); b=G.add()[0];G.clique(A)
    for i,u in enumerate(A):
        for j,v in enumerate(V):
            if i!=j:G.edge(u,v)
    for v in V:G.edge(b,v)
    return H,G,V,A,b


def all_graphs(n):
    E=list(combinations(range(n),2))
    for mask in range(1<<len(E)):
        G=Graph(n)
        for i in bits(mask):G.edge(*E[i])
        yield G


def zero_cycle(twin=False):
    G=Graph(8+int(twin))
    for i in range(8): G.edge(i,(i+1)%8)
    if twin:
        for j in (0,1,7):G.edge(8,j)
    return G


def clauses_graph(n,clauses,twin=False):
    G=Graph(); blocks=[G.append(zero_cycle(twin)) for _ in range(n)]
    states=[(b[0],b[1],b[8]) if twin else (b[0],b[1]) for b in blocks]
    C=G.add(len(clauses));G.clique(C)
    for c,cl in zip(C,clauses):
        for i,s in cl:G.edge(c,states[i][s])
    return G,blocks,C


def truth(n,clauses,colors):
    return any(all(any(a[i]==s for i,s in cl) for cl in clauses) for a in product(range(colors),repeat=n))


def verify_dim(G, generators):
    # Exhaustively verify independent clause-indicator null vectors, then
    # exhibit an exact rank lower bound from streamed maximal sets.
    first=None; count=0; sample=[]
    for m in G.mis():
        if first is None:first=m
        assert all((m&g).bit_count()==(first&g).bit_count() for g in generators)
        if count<100 or count%37==0:sample.append(m)
        count+=1
    want=G.n-len(generators)
    for p in (0,2,3,5,7):
        r=rank_rows((row(m,first) for m in sample),p,stop=want)
        if r<want:r=rank_rows((row(m,first) for m in G.mis()),p,stop=want)
        assert r==want,(G.n,p,r,want)
    return count


def check_reduction(n,clauses,twin=False):
    assert clauses and all(any(all(i!=j for i,_ in cl) for cl in clauses) for j in range(n))
    G,B,C=clauses_graph(n,clauses,twin); expected=not truth(n,clauses,3 if twin else 2)
    cb=sum(1<<c for c in C)
    count=verify_dim(G,[cb] if expected else [])
    assert G.star_free(4 if twin else 5)
    return G,B,C,count,int(expected)


def color_clauses(edges):
    return [[(v,d) for v in (u,w) for d in range(3) if d!=c] for u,w in edges for c in range(3)]


def chain(items):
    G=Graph(); ends=[]; generators=[]
    for H,B,C,_,d in items:
        vs=G.append(H);ends.append((vs[B[0][4]],vs[B[0][5]]))
        if d:generators.append(sum(1<<vs[c] for c in C))
    for (_,v),(u,_) in zip(ends,ends[1:]):G.edge(v,u)
    assert G.connected()
    return G,generators


def main():
    totals=0; positives=0
    for n in range(6):
        for X in all_graphs(n):
            H,G,V,A,b=selector(X); mis=list(G.mis()); ref=list(H.mis())
            expected=int(len({m.bit_count() for m in ref})==1)
            formula=set(ref)|{(1<<a)|(1<<v) for a,v in zip(A,V)}|{(1<<a)|(1<<b) for a in A}
            assert set(mis)==formula
            for p in (0,2,3,5,7):
                dp=int(len({m.bit_count() if not p else m.bit_count()%p for m in ref})==1)
                assert G.n-rank_rows((row(m,mis[0]) for m in mis[1:]),p)==dp
            positives+=expected;totals+=1
    print('selector labeled graphs n<=5:',totals,'real-positive:',positives,flush=True)
    for t in (False,True):
        G=zero_cycle(t);mis=list(G.mis());assert all(G.valid_mis(m) for m in mis)
        assert all(G.n-rank_rows((row(m,mis[0]) for m in mis[1:]),p)==0 for p in (0,2,3,5,7))
    print('zero C8 and true-twin C8: exact rank over Q,F2,F3,F5,F7',flush=True)
    f1=[[(0,0)],[(1,0)]]
    f2=[[(0,0)],[(0,1)],[(1,0)]]
    f3=[[(0,0),(1,0)],[(0,1),(1,0)],[(0,0),(1,1)],[(0,1),(1,1)],[(0,0)],[(1,0)]]
    tests=[check_reduction(2,f) for f in (f1,f2,f3)]
    for it in tests:print('CNF:',it[-2:],'connected:',it[0].connected(),flush=True)
    for E in ([(0,1),(2,3)],list(combinations(range(3),2)),list(combinations(range(4),2))):
        n=max(max(e) for e in E)+1
        G,B,C,count,expected=check_reduction(n,color_clauses(E),True)
        print('3-color:',n,len(E),'MIS:',count,'dim:',expected,'connected:',G.connected(),flush=True)
    G,gs=chain(tests[:2]);count=verify_dim(G,gs)
    print('chain CNF blocks: vertices',G.n,'MIS',count,'dim',len(gs),flush=True)
    print('PASS',flush=True)

if __name__=='__main__':main()
