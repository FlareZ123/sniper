#!/usr/bin/env python3
"""Dependency-free diagnostic for Agent44 orthogonal packets.

This explicit finite test family is not an atlas census and is not a proof.
The literal PSD closure/dual-rank functions are adapted unchanged mathematically
from Agent25 psd_nullity_two_label_agent25.py, Git blob
2b34f8035c29f71e8a40c6c5df2eb9b620255255. The local graph adapter replaces
NetworkX only for reproducibility without external dependencies.
"""
import itertools
from collections import Counter

"""Small dependency-free undirected graph adapter for the targeted diagnostic."""
from collections import deque
from itertools import combinations,product

class Graph:
    def __init__(self,n=0,edges=()):
        self.adj={i:set() for i in range(n)}
        self.add_edges_from(edges)
    def __len__(self): return len(self.adj)
    def __getitem__(self,x): return self.adj[x]
    def add_edges_from(self,edges):
        for u,v in edges:
            assert u!=v
            self.adj.setdefault(u,set()).add(v)
            self.adj.setdefault(v,set()).add(u)
    def edges(self):
        return [(u,v) for u in self.adj for v in self.adj[u] if u<v]
    def has_edge(self,u,v): return v in self.adj[u]
    def copy(self):
        g=Graph();g.adj={u:set(vs) for u,vs in self.adj.items()};return g
    def subgraph(self,verts):
        vs=set(verts);g=Graph();g.adj={u:self.adj[u]&vs for u in vs};return g
    def remove_edge(self,u,v): self.adj[u].remove(v);self.adj[v].remove(u)

def shortest_path(g,u,v):
    prev={u:None};Q=deque([u])
    while Q:
        x=Q.popleft()
        if x==v:
            ans=[]
            while x is not None: ans.append(x);x=prev[x]
            return ans[::-1]
        for y in sorted(g[x]):
            if y not in prev: prev[y]=x;Q.append(y)
    raise ValueError('no path')
def has_path(g,u,v):
    try: shortest_path(g,u,v);return True
    except ValueError:return False
def is_connected(g):
    if not len(g): return False
    u=next(iter(g.adj)); return all(has_path(g,u,v) for v in g.adj)

def graph_test_family():
    # Explicit bounded family, not a census of unlabeled graphs.
    seen=set()
    def emit(g):
        k=(len(g),tuple(sorted(g.edges())))
        if k not in seen:seen.add(k);return g
    for n in range(2,9):
        for ed in [list(combinations(range(n),2)),[(i,i+1) for i in range(n-1)],[(0,i) for i in range(1,n)]]:
            g=emit(Graph(n,ed))
            if g is not None:yield g
        if n>=3:
            g=emit(Graph(n,[(i,(i+1)%n) for i in range(n)]))
            if g is not None:yield g
        for a in range(1,n//2+1):
            g=emit(Graph(n,product(range(a),range(a,n))))
            if g is not None:yield g
    # Complete graphs with every matching or single star subdivided once.
    for n in range(3,7):
        for k in range(1,min(3,n-1)+1):
            support=[(0,i) for i in range(1,k+1)]
            ed=set(combinations(range(n),2));ed.difference_update(support)
            for j,(u,v) in enumerate(support):ed.update([(u,n+j),(v,n+j)])
            g=emit(Graph(n+k,ed))
            if g is not None:yield g
        for k in range(1,n//2+1):
            support=[(2*i,2*i+1) for i in range(k)]
            ed=set(combinations(range(n),2));ed.difference_update(support)
            for j,(u,v) in enumerate(support):ed.update([(u,n+j),(v,n+j)])
            g=emit(Graph(n+k,ed))
            if g is not None:yield g
    # Published 12-vertex PSD-positive failed-contraction-shortcut example.
    yield Graph(12,[(0,5),(0,9),(1,3),(1,5),(1,6),(1,8),(1,11),
      (2,3),(2,4),(2,5),(2,6),(2,8),(3,4),(3,6),(3,10),
      (4,5),(4,6),(4,11),(5,7),(6,9),(7,10)])
    # A pendant edge at the old orthogonal label 11 forces a two-point packet.
    base=[(0,5),(0,9),(1,3),(1,5),(1,6),(1,8),(1,11),
      (2,3),(2,4),(2,5),(2,6),(2,8),(3,4),(3,6),(3,10),
      (4,5),(4,6),(4,11),(5,7),(6,9),(7,10)]
    yield Graph(13,base+[(11,12)])
    for sizes in [(4,4),(4,5)]:
        ed=[];off=0;labels=[]
        for m in sizes:
            ed.extend((off+i,off+(i+1)%m) for i in range(m))
            pair=[off+m,off+m+1];labels.append(pair)
            ed.extend((b,off+i) for b in pair for i in [0,1,m-1]);off+=m+2
        ed.extend(product(*labels))
        yield Graph(off,ed)

def bits(s):
    while s:
        t=s&-s; yield t.bit_length()-1; s^=t

def comp(adj,s,i):
    c=1<<i; q=c
    while q:
        t=q&-q; q^=t
        z=adj[t.bit_length()-1]&s&~c
        q|=z; c|=z
    return c

def data(G):
    n=len(G); V=(1<<n)-1; adj=[sum(1<<j for j in G[i]) for i in range(n)]
    def cyc(s):
        while s:
            todo=s; force=0
            while todo:
                C=comp(adj,todo,(todo&-todo).bit_length()-1); todo^=C
                for v in bits(V^s):
                    z=adj[v]&C
                    if z and not z&(z-1): force|=z
            if not force: return s
            s&=~force
        return 0
    cy=[cyc(s) for s in range(V+1)]
    r=[0]*(V+1)
    for s in range(1,V+1):
        if not cy[s]: r[s]=s.bit_count()
        else: r[s]=r[s^(cy[s]&-cy[s])]
    for s in range(V+1):
        rem=list(bits(V^s))
        if any(not 0<=r[s|1<<i]-r[s]<=1 for i in rem): return None
        if any(r[s|1<<i]+r[s|1<<j]<r[s|1<<i|1<<j]+r[s] for i,j in itertools.combinations(rem,2)): return None
        if sum(1<<i for i in bits(s) if r[s^1<<i]==r[s])!=cy[s]: return None
    def H(s):
        z=s
        for i in bits(s): z|=adj[i]
        return V^z
    def cl(s): return sum(1<<i for i in range(n) if r[s|1<<i]==r[s])
    return adj,cy,r,H,cl

def is_circ(c,cy): return c!=0 and cy[c]==c and all(cy[c^1<<i]==0 for i in bits(c))
def mask(xs): return sum(1<<x for x in xs)


def basis(S,r):
    B=0
    for z in bits(S):
        if r[B|1<<z]>r[B]: B|=1<<z
    return B

def edges(A,adj): return sum((adj[x]&A).bit_count() for x in bits(A))//2

def run(G,ct,examples):
    info=data(G)
    if info is None: return
    ct['PSD-positive bases']+=1
    adj,cy,r,H,cl=info; full=(1<<len(G))-1; d=r[full]
    circuits=[s for s in range(1,full+1) if is_circ(s,cy)]
    for A in range(1,full+1):
        a=r[A]
        if A.bit_count()!=a+2 or cy[A]!=A: continue
        if comp(adj,A,next(bits(A)))!=A: continue
        parts=[A^C for C in circuits if C&A==C]
        # A cyclic nullity-two restriction's circuit complements partition A.
        assert sum(P.bit_count() for P in parts)==A.bit_count()
        for P0 in parts:
            for u,v in itertools.combinations(bits(P0),2):
                if not G.has_edge(u,v): continue
                X=(1<<u)|(1<<v); W=A^X
                assert r[W]==a-1
                GA=G.subgraph(list(bits(A))).copy(); GA.remove_edge(u,v)
                if not has_path(GA,u,v): continue
                Q=mask(shortest_path(GA,u,v))
                ct['nullity-two witnesses']+=1
                for Pi in parts:
                    if Pi==P0 or Pi.bit_count()!=2 or (Pi&Q).bit_count()!=1: continue
                    b=next(bits(Pi&~Q)); q=next(bits(Pi&Q)); C=A^Pi
                    if (adj[b]&A).bit_count()<2: continue
                    if not (adj[q]&C) or not (adj[b]&C): continue
                    B0=C^X; HH=H(C)
                    assert not HH&A
                    assert r[B0|HH]==d-1
                    assert r[W|HH] in [d-1,d]
                    ct['eligible pair configurations']+=1
                    for y in bits(HH&cl(W)):
                        AP=(A^1<<b)|1<<y
                        assert cy[AP]==AP and r[AP]==a and AP.bit_count()==a+2
                        assert cl(AP^X)==cl(W) and Q&AP==Q
                        assert adj[y]&AP==1<<q
                        assert edges(AP,adj)==edges(A,adj)-(adj[b]&A).bit_count()+1<edges(A,adj)
                        ct['inactive-span leafifications']+=1
                    if r[W|HH]!=d-1:
                        ct['full-rank obstructed pair configurations']+=1; continue
                    Y=basis(HH,r); B=B0|Y
                    assert r[B]==B.bit_count()==d-1 and not B>>q&1
                    E=(1<<q)|mask(z for z in bits(B) if r[(B^1<<z)|1<<q]==r[B])
                    assert is_circ(E,cy)
                    F=E&Y; t=F.bit_count(); assert t>=1
                    AP=C|E
                    assert AP==C|1<<q|F
                    assert cy[AP]==AP and Q&AP==Q
                    assert r[AP]==a-1+t and r[AP^X]==a-2+t
                    assert AP.bit_count()==a+1+t and AP.bit_count()-r[AP]==2
                    key='one-label packet' if t==1 else 'rank-increasing packet'
                    ct[key]+=1
                    if t==1:
                        assert edges(AP,adj)<edges(A,adj)
                    else:
                        assert r[AP]>a
                    if key not in examples:
                        examples[key]={'n':len(G),'edges':list(G.edges()),'A':list(bits(A)),
                          'X':[u,v],'P0':list(bits(P0)),'Pi':list(bits(Pi)),
                          'Q':list(bits(Q)),'H':list(bits(HH)),'E':list(bits(E)),
                          'F':list(bits(F)),'old_rank':a,'new_rank':r[AP],
                          'old_edges':edges(A,adj),'new_edges':edges(AP,adj)}

def main():
    ct=Counter(); ex={}
    for G in graph_test_family():
        ct["explicit candidate bases"]+=1
        if len(G)>=2 and is_connected(G): run(G,ct,ex)
    for k in sorted(ct): print(k,ct[k])
    for k in sorted(ex): print(k,ex[k])
    print('PASS: new packet rank, nullity, endpoint drop, detour and edge formulas')

if __name__=='__main__': main()
