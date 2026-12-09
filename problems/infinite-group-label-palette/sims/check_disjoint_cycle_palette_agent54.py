"""Exact finite closure + literal graph diagnostics, Agent54, 2026-12-06.
Run: python3 check_disjoint_cycle_palette_agent54.py (requires networkx).
The 26-state matrix closure, not the sampled graphs, proves the infinite word claims.
"""
from itertools import product
import random
import networkx as nx

C = range(3)
W = 4  # symbolic count >=2; never compared numerically
S = []
def cnt(a,b):
    return tuple(int(i==a)+int(i==b) for i in C)
for a,b in product(C,repeat=2):
    S.append((0,a,b,cnt(a,b)))
for a,b in product(C,repeat=2):
    if a!=b:
        for c in C:
            S.append((1,a,b,tuple(x+int(i==c) for i,x in enumerate(cnt(a,b)))))
for a,b in product(C,repeat=2):
    if a==b:
        S.append((2,a,b,tuple(W if i==a else 1 for i in C)))
    else:
        S.append((2,a,b,tuple(W if i==a else 1 if i==b else 0 for i in C)))
        S.append((2,a,b,tuple(W if i==b else 1 if i==a else 0 for i in C)))
        for c in C:
            S.append((2,a,b,tuple(W if i==c else 1 for i in C)))
N=len(S)
assert N==60

def good(p,q):
    return any(x!=W and y!=W and abs(x-y)==1 for x,y in zip(p,q))

def compatible(u,v):
    return u[2]==v[1] and good(u[3],v[3])

M=[tuple(sum(1<<j for j,v in enumerate(S) if v[0]==d and compatible(u,v)) for u in S) for d in C]
I=tuple(1<<i for i in range(N))
P=sorted({p for _,_,_,p in S})
assert len(P)==22

def mul(A,B):
    result=[]
    for row in A:
        v=0
        while row:
            bit=row&-row; row-=bit
            v|=B[bit.bit_length()-1]
        result.append(v)
    return tuple(result)

def diag(A):
    return sum(1<<i for i,row in enumerate(A) if row&(1<<i))

def entry(p,c,d,u):
    dd,a,b,q=u
    used=cnt(a,b)[c]
    return dd==d and good(p,q) and (used<2 if q[c]==W else used<q[c])

def certify():
    classes={mul(M[a],M[b]) for a,b in product(C,repeat=2)}
    queue=list(classes)
    for A in queue:
        for B in M:
            AB=mul(A,B)
            if AB not in classes:
                classes.add(AB); queue.append(AB)
    assert len(classes)==26
    bridge_checks=0
    for A in classes:
        for d in C:
            AB=mul(A,M[d]); assert AB in classes
            D=diag(AB); assert D
            if d:
                for p in P:
                    for c in C:
                        if not p[c]: continue
                        R=sum(1<<i for i,u in enumerate(S) if entry(p,c,d,u))
                        assert D&R, (p,c,d)
                        bridge_checks+=1
    return len(classes)*3,bridge_checks

def actual(u,d):
    typ,a,b,p=u
    assert typ==min(d,4)-2
    q=tuple(d-sum(x for x in p if x!=W) if x==W else x for x in p)
    assert sum(q)==d and min(q)>=0 and all(q[i]>=cnt(a,b)[i] for i in C)
    assert 0 in q or q.count(1)>=2
    for c in C:
        if q[c]>cnt(a,b)[c]:
            assert any(abs(q[i]-int(i==c))==1 for i in C)
    return q

def cycle_states(degrees, parent=None, incoming=None):
    types=[min(d,4)-2 for d in degrees]
    # root is last; dynamic paths start and end at its chosen state.
    for j,u in enumerate(S):
        if u[0]!=types[-1]: continue
        if parent is not None and not entry(parent,incoming,types[-1],u): continue
        reachable={j:()}
        for d in types:
            nxt={}
            for i,path in reachable.items():
                row=M[d][i]
                while row:
                    bit=row&-row; row-=bit; v=bit.bit_length()-1
                    if v not in nxt: nxt[v]=path+(v,)
            reachable=nxt
        if j in reachable:
            return [S[i] for i in reachable[j]]
    raise AssertionError((degrees,parent,incoming))

def abstract(q):
    return tuple(W if sum(q)>=4 and x>=2 else x for x in q)

def child_profile(p,c,d):
    q=[0]*3
    z=next((i for i in C if p[i]==0),None)
    if z is not None:
        assert z!=c
        q[c]=q[z]=1
        q[3-c-z]=d-2
    else:
        z=next(i for i in C if i!=c and p[i]==1)
        q[c]=1; q[3-c-z]=d-1
    return tuple(q)

def solve(G):
    assert nx.is_connected(G) and len(G)>=3
    cycles=nx.cycle_basis(G)
    which={}
    for cyc in cycles:
        for v in cyc:
            assert v not in which
            which[v]=cyc
    lab={}; profiles={}; todo=[]
    def put(v,w,c):
        key=frozenset((v,w))
        assert key not in lab
        lab[key]=c
    def fill(v,p,omit):
        profiles[v]=p
        rest=list(p)
        for w in omit:
            rest[lab[frozenset((v,w))]]-=1
        assert min(rest)>=0
        children=[w for w in G[v] if w not in omit]
        labels=[c for c in C for _ in range(rest[c])]
        assert len(children)==len(labels)
        for w,c in zip(children,labels):
            put(v,w,c); todo.append((w,v,c))
    def do_cycle(v,par=None,c=None):
        cyc=which[v]; j=cyc.index(v)
        cyc=cyc[j+1:]+cyc[:j+1]
        st=cycle_states([G.degree(w) for w in cyc],None if par is None else abstract(profiles[par]),c)
        for i,w in enumerate(cyc):
            assert st[i][2]==st[(i+1)%len(cyc)][1]
            put(w,cyc[(i+1)%len(cyc)],st[i][2])
        for i,w in enumerate(cyc):
            omit={cyc[i-1],cyc[(i+1)%len(cyc)]}
            if w==v and par is not None: omit.add(par)
            fill(w,actual(st[i],G.degree(w)),omit)
    root=max(G,key=G.degree)
    if root in which: do_cycle(root)
    else: fill(root,(1,1,G.degree(root)-2),set())
    while todo:
        v,p,c=todo.pop()
        if v in which: do_cycle(v,p,c)
        elif G.degree(v)==1: profiles[v]=tuple(int(i==c) for i in C)
        else: fill(v,child_profile(profiles[p],c,G.degree(v)),{p})
    assert len(lab)==G.number_of_edges() and len(profiles)==len(G)
    for v in G:
        assert profiles[v]==tuple(sum(lab[frozenset((v,w))]==i for w in G[v]) for i in C)
    for v,w in G.edges:
        assert any(abs(a-b)==1 for a,b in zip(profiles[v],profiles[w]))
    return len(lab)

def random_graph(rng):
    G=nx.Graph(); blocks=[]
    for _ in range(rng.randint(1,20)):
        k=rng.choice([1,1,1,3,4,5,6,9,15])
        block=list(range(len(G),len(G)+k)); G.add_nodes_from(block)
        if k>1: G.add_edges_from(zip(block,block[1:]+block[:1]))
        if blocks:
            p=rng.choice(blocks); G.add_edge(rng.choice(p),rng.choice(block))
        blocks.append(block)
    if len(G)<3:
        while len(G)<3: G.add_edge(0,len(G))
    return G

if __name__=='__main__':
    a,b=certify()
    lifts=0
    for u in S:
        for d in ([2] if u[0]==0 else [3] if u[0]==1 else range(4,101)):
            actual(u,d); lifts+=1
    rng=random.Random(5413)
    edges=sum(solve(random_graph(rng)) for _ in range(1500))
    print(f'PASS closure={a} bridge={b} lifts={lifts} graphs=1500 edges={edges}')
