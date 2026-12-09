#!/usr/bin/env python3
"""Literal ZTD and constructive matching checks for the high-girth lock theorem."""
from collections import deque
from itertools import combinations
import random

class Graph:
    def __init__(self): self.a=[]
    def vertex(self):
        self.a.append(set()); return len(self.a)-1
    def edge(self,u,v):
        assert u!=v and v not in self.a[u]
        self.a[u].add(v); self.a[v].add(u)
    def remove(self,u,v): self.a[u].remove(v); self.a[v].remove(u)
    def ball(self,u,r):
        seen={u}; q={u}
        for _ in range(r):
            q={v for a in q for v in self.a[a]}-seen
            seen|=q
            if not q: break
        return seen
    def path(self,u,v,length,row=None):
        if length==1: self.edge(u,v); return None
        if row is None: row=self.vertex()
        assert not self.a[row]
        self.edge(u,row); self.edge(row,v); return row
    def copy_in(self,other):
        k=len(self.a)
        self.a.extend({k+w for w in ns} for ns in other.a)
        return k
    def connected(self,white):
        if not white: return False
        seen={next(iter(white))}; q=list(seen)
        for u in q:
            for v in (self.a[u]&white)-seen:
                seen.add(v); q.append(v)
        return seen==white
    def check_girth(self,g):
        for u,ns in enumerate(self.a):
            for v in list(ns):
                if u<v:
                    self.remove(u,v)
                    assert v not in self.ball(u,g-2), (u,v,g)
                    self.edge(u,v)
    def bipartite(self):
        c={}
        for s in range(len(self.a)):
            if s in c: continue
            c[s]=0; q=[s]
            for u in q:
                for v in self.a[u]:
                    if v not in c: c[v]=1-c[u]; q.append(v)
                    else: assert c[v]!=c[u]


def matching(G,L,R,length,g):
    """Complete a matching by far pairs, or by a far existing-path switch."""
    L=set(L); same=R is None; R=L if same else set(R); pairs=[]
    while L:
        u=min(L); near=G.ball(u,g-1); far=R-near
        if far:
            v=min(far); pairs.append((u,v,G.path(u,v,length)))
        else:
            v=min(R-{u}); near|=G.ball(v,g-1)
            k=next((k for k,(a,b,_) in enumerate(pairs) if a not in near and b not in near),None)
            if k is None: raise ValueError('small trial N: no far matching switch')
            a,b,row=pairs.pop(k)
            if length==1: G.remove(a,b)
            else: G.remove(a,row); G.remove(b,row)
            if same:
                pairs.extend([(u,a,G.path(u,a,length,row)),(v,b,G.path(v,b,length))])
            else:
                pairs.extend([(u,b,G.path(u,b,length,row)),(a,v,G.path(a,v,length))])
        L.remove(u); R.remove(v)
    assert not R
    return pairs


def cluster(G,N,d,g):
    T=[G.vertex() for _ in range(N)]
    W=[G.path(T[i],T[(i+1)%N],2) for i in range(N)]
    for _ in range(d-2): W.extend(r for _,_,r in matching(G,T,None,2,g))
    return T,W


def gate(j,g,N):
    G=Graph(); C=[cluster(G,N,j+1,g) for _ in range(3)]
    U,V,Q=[c[0] for c in C]; triples=[]
    for _ in range(2):
        rows=[r for _,_,r in matching(G,U,V,2,g)]
        matching(G,rows,Q,1,g); triples+=rows
    u=U[0]; v=next((v for v in V if v not in G.ball(u,g-1)),None)
    if v is None: raise ValueError('small trial N: no distant path endpoints')
    p,a,b=[G.vertex() for _ in range(3)]
    for s,t in [(p,a),(a,b),(b,u),(p,v)]: G.edge(s,t)
    G.check_girth(g); G.bipartite()
    return G,C,triples,p,a,b,u,v


def closure(G,seeds,forbid=()):
    white=[True]*len(G.a); count=[len(ns) for ns in G.a]
    for v in seeds:
        white[v]=False
        for w in G.a[v]: count[w]-=1
    forbid=set(forbid); q=deque(v for v,k in enumerate(count) if k<=1 and v not in forbid)
    while q:
        a=q.popleft(); k=count[a]
        if k==0:
            if not white[a]: continue
            v=a
        elif k==1: v=next(v for v in G.a[a] if white[v])
        else: continue
        white[v]=False
        for b in G.a[v]:
            count[b]-=1
            if count[b]<=1 and b not in forbid: q.append(b)
    return {i for i,w in enumerate(white) if w}


def safe(G,F,exception=()):
    exception=set(exception)
    for v,ns in enumerate(G.a):
        if v in exception: continue
        k=len(ns&F)
        assert k>=2 or (k==0 and v not in F), (v,k)


def lock(j,g,N):
    if j==1:
        G=Graph(); m=max(6,g+(g%2)); T=[G.vertex() for _ in range(m)]
        for i in range(m): G.edge(T[i],T[(i+1)%m])
        return G,0,{2}
    G,C,tr,p,a,b,u,v=gate(j,g,N)
    H,h,S=lock(j-1,g,N); chosen=C[1][0][0]; up={a}
    for T,W in C:
        for t in T:
            k=G.copy_in(H); G.edge(t,k+h)
            if t==chosen: up|={k+s for s in S}
    return G,p,up


def rooted_test(j,g,N,rng):
    G,p,S=lock(j,g,N); x=G.vertex(); G.edge(p,x); n=x
    assert len(S)==j and p not in S and G.connected(set(range(n))-S)
    assert not closure(G,S,{x}) and not closure(G,{x,p},{x})
    G.bipartite(); assert min(map(len,G.a[:n]))>=2 and max(map(len,G.a))<=j+5
    trials=[set()] + ([{i} for i in range(n) if i!=p] if j==2 else [])
    if j>=3: trials.extend(set(rng.sample(range(n),j-1)) for _ in range(20))
    checked=0
    for s in trials:
        if p in s or not G.connected(set(range(n))-s): continue
        assert x in closure(G,s,{x}); checked+=1
    return n,checked


def global_test(t,g,N,rng):
    G=Graph(); T,W=cluster(G,N,t+1,g); G.check_girth(g)
    H,p,S=lock(t,g,N); chosen=None
    for v in T:
        k=G.copy_in(H); G.edge(v,k+p)
        if chosen is None: chosen={k+s for s in S}
    n=len(G.a); assert G.connected(set(range(n))-chosen) and len(chosen)==t
    assert closure(G,set())==set(range(n)) and not closure(G,{T[0]}) and not closure(G,chosen)
    G.bipartite(); assert max(map(len,G.a))<=t+5
    checked=0
    for _ in range(100 if t<3 else 4):
        s=set(rng.sample(range(n),t-1))
        if G.connected(set(range(n))-s): assert closure(G,s); checked+=1
    return n,checked


def gate_forts(j,g,N,rng):
    G,C,tr,p,a,b,u,v=gate(j,g,N); x=G.vertex(); G.edge(p,x)
    H,h,_=lock(1,g,N); child={}
    for T,W in C:
        for t in T:
            k=G.copy_in(H); G.edge(t,k+h); child[t]=(k+h,set(range(k,k+len(H.a))))
    U,V,Q=[set(T) for T,W in C]; WU,WV,WQ=[set(W) for T,W in C]
    eligible=set(range(x))-(U|V|Q|{p})
    for _ in range(200):
        s=set(rng.sample(sorted(eligible),j-1))
        F=V|Q|{x}|((WV|WQ)-s)
        safe(G,F,{x}|{child[t][0] for t in V|Q}); assert not F&s
    for C0,C1,C2,W1,W2 in [(V,U,Q,WU,WQ),(Q,U,V,WU,WV)]:
        F=C1|C2|W1|W2|set(tr)|{p,a,b,x}
        for t in C1|C2: F|=child[t][1]
        safe(G,F,{x}); assert all(not F&child[t][1] for t in C0)


def find_N(j,g):
    # These small trial sizes are diagnostics; the proof uses N > 6*B(D,g).
    for N in range(8,402,2):
        try: gate(j,g,N); return N
        except ValueError: pass
    raise RuntimeError('increase trial N')

if __name__=='__main__':
    rng=random.Random(5412011)
    for j,g in [(2,6),(3,6),(2,8),(3,8),(2,10)]:
        N=find_N(j,g); gate_forts(j,g,N,rng)
        print('gate',j,g,N,'202 fort checks',flush=True)
        if (j,g) in [(2,6),(2,8)]:
            print('rooted',rooted_test(j,g,N,rng),'global',global_test(j,g,N,rng),flush=True)
        if (j,g)==(3,6): print('rooted',rooted_test(j,g,N,rng),flush=True)
    print('PASS')
