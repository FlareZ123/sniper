from collections import Counter, defaultdict
from itertools import product
from functools import lru_cache

def node(*children):
    return tuple(sorted(children, key=repr))

@lru_cache(None)
def chain(q):
    return () if q == 1 else (chain(q-1),)

@lru_cache(None)
def shapes(q):
    assert q >= 5
    if q <= 10:
        return (chain(q), node((),chain(q-2)), (node((),chain(q-3)),))
    a,b=(q-1)//2,q//2
    A,B=shapes(a),shapes(b)
    if a==b:
        return tuple(node(A[i],A[j]) for i,j in [(0,1),(0,2),(1,2)])
    return tuple(node(A[i],B[0]) for i in range(3))

@lru_cache(None)
def size(s): return 1+sum(map(size,s))
@lru_cache(None)
def height(s): return max((1+height(c) for c in s),default=0)
def check_rigid(s):
    return len(set(s))==len(s) and all(map(check_rigid,s))

def build(shape,m,padding=0):
    edges=[]; tri=[]; pos=[]; n=0
    def new():
        nonlocal n
        v=n;n+=1;return v
    def module(s,par,copy,word):
        u,x,y=new(),new(),new(); tri.append((u,x,y))
        if par is not None: edges.append((par,u))
        edges.extend([(u,x),(u,y)])
        pos.extend([(copy,word+('s',),u),(copy,word+('x',),x),(copy,word+('y',),y)])
        for i,c in enumerate(s): module(c,(x,y)[i],copy,word+(i,))
    def core(par,lo,hi):
        if hi-lo==1: module(shape,par,lo,());return
        u=new()
        if par is not None: edges.append((par,u))
        mid=(lo+hi)//2;core(u,lo,mid);core(u,mid,hi)
    par=None
    for _ in range(padding):
        u=new()
        if par is not None: edges.append((par,u))
        par=u
    core(par,0,m)
    T=[[] for _ in range(n)]
    for u,v in edges:T[u].append(v);T[v].append(u)
    parent=[-2]*n;parent[0]=-1;queue=[0]
    for u in queue:
        for v in T[u]:
            if parent[v]==-2:parent[v]=u;queue.append(v)
    index={u:i for i,(u,x,y) in enumerate(tri)}
    ancestors=[]
    for v in range(n):
        a=[];p=parent[v]
        while p>=0:
            if p in index:a.append(index[p])
            p=parent[p]
        ancestors.append(tuple(reversed(a)))
    return T,tri,pos,ancestors

def encode_rooted(adj,r):
    parent=[-2]*len(adj);parent[r]=-1;order=[r]
    dist=[-1]*len(adj)
    dist[r]=0
    pred=[0]*len(adj)
    for u in order:
        for v in adj[u]:
            if dist[v]<0:
                dist[v]=dist[u]+1;parent[v]=u;order.append(v)
            if dist[v]==dist[u]+1:pred[v]+=1
    assert len(order)==len(adj) and all(pred[v]==1 for v in range(len(adj)) if v!=r)
    ch=[[] for _ in adj]
    for v in order[1:]:ch[parent[v]].append(v)
    code=['']*len(adj)
    for u in reversed(order):code[u]='('+''.join(sorted(code[v] for v in ch[u]))+')'
    return code[r]

def graph(T,tri,bits):
    A=[list(v) for v in T]
    for b,(u,x,y) in zip(bits,tri):
        if b:A[x].append(y);A[y].append(x)
    assert max(map(len,A))<=3
    return A

def signature(pos,anc,bits):
    hist=defaultdict(Counter)
    for _,word,v in pos:hist[word][tuple(bits[i] for i in anc[v])]+=1
    return tuple((w,tuple(sorted(c.items()))) for w,c in sorted(hist.items(),key=lambda x:repr(x[0])))

def check_local(T,tri,pos,anc,bits):
    G=graph(T,tri,bits)
    for r in range(len(T)):
        A=graph(T,tri,[bits[i] if i in anc[r] else 0 for i in range(len(tri))])
        assert encode_rooted(A,r)==encode_rooted(G,r)

def check_hist(shape,m):
    T,tri,pos,anc=build(shape,m,padding=1)
    assert len(T)==(3*size(shape)+1)*m
    hist={};collision=0
    for bits in product(range(2),repeat=len(tri)):
        sig=signature(pos,anc,bits)
        G=graph(T,tri,bits)
        deck=tuple(sorted(encode_rooted(G,r) for r in range(len(T))))
        if sig in hist:
            assert hist[sig]==deck;collision+=1
        else:hist[sig]=deck
        check_local(T,tri,pos,anc,bits)
    print('q,m,assignments,signature tables,repeated signatures:',size(shape),m,2**len(tri),len(hist),collision)

if __name__=='__main__':
    for q in range(5,257):
        ss=shapes(q)
        assert len(set(ss))==3
        assert all(size(s)==q and check_rigid(s) and 2**height(s)<=512*q for s in ss)
    print('three rigid shapes checked for every q=5..256')
    check_hist(node((),chain(2)),2)
    check_hist(shapes(5)[1],2)
