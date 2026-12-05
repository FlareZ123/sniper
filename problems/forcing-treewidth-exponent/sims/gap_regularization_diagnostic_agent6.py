#!/usr/bin/env python3
"""Literal diagnostics for high-girth ZTD gap regularization.

No finite case is needed in the analytic proof. Standard-library only.
Test parameters deliberately include smaller valid examples than the
conservative sufficient constants in the proof. A failed switch aborts.
"""
from collections import deque
from random import Random
import argparse
import time

class Graph:
    def __init__(self):
        self.a=[]
        self.side=[]
    def vertex(self, side):
        i=len(self.a); self.a.append(set()); self.side.append(side); return i
    def edge(self,u,v):
        assert u!=v and self.side[u]!=self.side[v] and v not in self.a[u]
        self.a[u].add(v); self.a[v].add(u)
        assert len(self.a[u])<=3 and len(self.a[v])<=3
    def unedge(self,u,v):
        self.a[u].remove(v); self.a[v].remove(u)
    def path(self,u,v,length):
        out=[u]
        for _ in range(length-1): out.append(self.vertex(1-self.side[out[-1]]))
        out.append(v)
        for a,b in zip(out,out[1:]): self.edge(a,b)
        return out
    def ball(self,u,r):
        seen={u}; q=[u]
        for _ in range(r):
            q=list(set().union(*(self.a[v] for v in q))-seen) if q else []
            seen.update(q)
        return seen
    def altpath(self,u,v,lim):
        # shortest alternative path excluding edge uv; None if longer than lim
        seen={u}; q=deque([(u,0)])
        while q:
            x,d=q.popleft()
            if d==lim: continue
            for y in self.a[x]:
                if (x==u and y==v) or y in seen: continue
                if y==v: return d+1
                seen.add(y); q.append((y,d+1))
        return None
    def assert_girth(self,g):
        for u,ns in enumerate(self.a):
            for v in ns:
                if v>u: assert self.altpath(u,v,g-2) is None,(u,v,g)
    def fort(self,W):
        W=set(W)
        assert W and all(len(self.a[u]&W)>=2 for u in W)
        boundary=set().union(*(self.a[u] for u in W))-W
        assert all(len(self.a[u]&W)>=2 for u in boundary)
    def connected(self):
        # linear-time iterative articulation test
        n=len(self.a)
        assert n
        tin=[-1]*n; low=[0]*n; par=[-1]*n; nch=[0]*n
        tin[0]=low[0]=0; timer=1; stack=[(0,iter(self.a[0]))]
        while stack:
            x,it=stack[-1]
            try: y=next(it)
            except StopIteration:
                stack.pop()
                if par[x]>=0:
                    p=par[x];low[p]=min(low[p],low[x])
                    if par[p]>=0: assert low[x]<tin[p],('articulation',p)
                continue
            if y==par[x]:continue
            if tin[y]>=0:low[x]=min(low[x],tin[y]);continue
            par[y]=x;nch[x]+=1;tin[y]=low[y]=timer;timer+=1
            stack.append((y,iter(self.a[y])))
        assert timer==n and nch[0]<=1

def matching(G,A,B,rng):
    A=list(A);B=list(B);assert len(A)==len(B)
    rng.shuffle(B)
    E=list(zip(A,B))
    for u,v in E:G.edge(u,v)
    return E

def switch_girth(G,bundles,g,rng):
    """Find a shortest bad cycle via adjustable edges. Fixed graph must be good."""
    switches=0
    for h in range(3,g):
        while True:
            bad=None
            for E in bundles:
                for i,(u,v) in enumerate(E):
                    if G.altpath(u,v,h-1) is not None:
                        bad=(E,i,u,v);break
                if bad:break
            if bad is None:break
            E,i,u,v=bad
            near=G.ball(u,g-1)|G.ball(v,g-1)
            choices=[j for j,(a,b) in enumerate(E) if a not in near and b not in near]
            assert choices,('too small experimental bundle',g,h,len(E))
            j=rng.choice(choices);a,b=E[j]
            G.unedge(u,v);G.unedge(a,b);G.edge(u,b);G.edge(a,v)
            E[i]=(u,b);E[j]=(a,v);switches+=1
    return switches

def pair_gates(G,V,rng):
    V=list(V);assert len(V)%2==0 and V
    half=len(V)//2;A=V[:half];B=V[half:]
    gates=[G.vertex(1-G.side[v]) for v in A]
    for v,w in zip(A,gates):G.edge(v,w)
    return gates, matching(G,gates,B,rng)

def fixed_gate(G,u,v):
    assert G.side[u]==G.side[v]
    a=G.vertex(1-G.side[u]);G.edge(a,u);G.edge(a,v);return a

def module(G,g,k,rng):
    L=[G.vertex(0) for _ in range(2*k)];R=[G.vertex(1) for _ in range(2*k)]
    for i in range(2*k):G.edge(R[i],L[i]);G.edge(R[i],L[(i+1)%(2*k)])
    u=2*g+1;v=4*g+1;assert k>v+g//2
    GG=fixed_gate(G,R[0],R[k]);A=fixed_gate(G,L[1],L[u]);B=fixed_gate(G,L[0],L[v])
    inputs,e1=pair_gates(G,[x for i,x in enumerate(R) if i not in (0,k)],rng)
    other,e2=pair_gates(G,[x for i,x in enumerate(L) if i not in (0,1,u,v)],rng)
    sw=switch_girth(G,[e1,e2],g,rng)
    outs=[A,B]+other
    far=[x for x in outs if x not in G.ball(GG,g-1)]
    assert far
    E=far[0];W=set(L+R);G.fort(W)
    return {'L':L,'R':R,'G':GG,'A':A,'B':B,'E':E,'W':W,
            'inputs':inputs,'outputs':[GG]+outs,'ringouts':[x for x in outs if x!=E],
            'switches':sw}

def lock(G,x,g,h,rng):
    s=G.side[x];a=G.vertex(1-s);b=G.vertex(1-s)
    paths=[G.path(a,b,2*h) for _ in range(3)]
    W=set().union(*map(set,paths));u=paths[0][3]
    assert G.side[u]==s
    p=G.vertex(1-s);G.edge(x,p);G.edge(u,p)
    gl,el=pair_gates(G,sorted(v for v in W if G.side[v]==1-s and v not in (a,b)),rng)
    gr,er=pair_gates(G,sorted(v for v in W if G.side[v]==s and v!=u),rng)
    sw=switch_girth(G,[el,er],g,rng)
    gates=[p]+gl+gr
    assert len(W)==6*h-1 and len(gates)==3*h-1
    assert all(len(G.a[v]&W)>=2 for v in W)
    assert all(len(G.a[v]&W)==2 for v in gates if v!=p)
    assert G.a[p]=={u,x}
    return {'x':x,'u':u,'p':p,'W':W,'paths':paths,'gates':gates,'switches':sw}

class Coloring:
    def __init__(self,G,seeds):self.G=G;self.blue=set(seeds);self.moves=0
    def force(self,actor,target):
        if target in self.blue:return
        assert self.G.a[actor]-self.blue=={target},('bad force',actor,target,self.G.a[actor]-self.blue)
        self.blue.add(target);self.moves+=1
    def D(self,v):
        if v in self.blue:return
        assert self.G.a[v]<=self.blue,('bad D',v,self.G.a[v]-self.blue)
        self.blue.add(v);self.moves+=1

def clear_module(C,m,g):
    L,R=m['L'],m['R'];k=len(L)//2
    assert L[1] in C.blue and set(m['inputs'])<=C.blue
    for i in range(1,k):C.force(R[i],L[i+1]);C.D(R[i])
    C.force(L[2*g+1],m['A']);C.force(L[4*g+1],m['B'])
    C.force(L[1],R[0]);C.force(L[0],R[2*k-1]);C.D(L[0])
    for i in range(2*k-1,k,-1):C.force(R[i],L[i]);C.D(R[i])
    C.force(R[k],m['G']);C.D(R[k])
    assert m['W']<=C.blue
    for a in m['outputs']:
        external=C.G.a[a]-m['W'];assert len(external)==1
        C.force(a,next(iter(external)));C.D(a)
    assert set(m['outputs']+m['inputs'])<=C.blue

def clear_path(C,P):
    assert P[0] in C.blue
    i=0
    while i+2<len(P):
        C.force(P[i+1],P[i+2]);C.D(P[i+1]);i+=2
    if i+1<len(P):
        assert i>0
        C.force(P[i],P[i+1])
    assert set(P)<=C.blue

def clear_lock(C,l):
    assert l['x'] in C.blue and set(l['gates'])<=C.blue
    C.force(l['p'],l['u']);P=l['paths'][0];i=P.index(l['u'])
    clear_path(C,P[i:]);clear_path(C,list(reversed(P[:i+1])))
    for P in l['paths'][1:]:clear_path(C,P)
    assert l['W']<=C.blue

def closure(G,seeds,allowed=None):
    blue=set(seeds);a=G.a
    q=deque(range(len(a)));inq=set(q)
    while q:
        u=q.popleft();inq.remove(u)
        white=a[u]-blue
        if len(white)==1:
            v=next(iter(white))
        elif not white and u not in blue:v=u
        else:continue
        if allowed is not None and v not in allowed:continue
        blue.add(v)
        for x in a[v]|{v,u}:
            if x not in inq:q.append(x);inq.add(x)
    return blue

def test_local(g,k,h,rng):
    G=Graph();m=module(G,g,k,rng)
    # All gate external vertices initially white except inputs themselves blue.
    for v in m['inputs']+m['outputs']:G.edge(v,G.vertex(1-G.side[v]))
    G.assert_girth(g);G.fort(m['W'])
    C=Coloring(G,[m['L'][1]]+m['inputs']);clear_module(C,m,g)
    assert m['W']<=C.blue
    print('module',g,k,'switches',m['switches'],'literal moves',C.moves,flush=True)
    G=Graph();x=G.vertex(0);l=lock(G,x,g,h,rng)
    external=[]
    for v in l['gates']:
        u=G.vertex(1-G.side[v]);G.edge(v,u);external.append(u)
    G.assert_girth(g)
    # All other vertices blue, old x and W white. No coloring into x or W by lock.
    blue=set(range(len(G.a)))-l['W']-{x}
    for v in l['W']|set(l['gates']):
        white=G.a[v]-blue
        assert len(white)>=2 or (len(white)==1 and next(iter(white)) not in l['W']|{x})
    C=Coloring(G,blue|{x});clear_lock(C,l);assert len(C.blue)==len(G.a)
    print('lock',g,h,'switches',l['switches'],'literal moves',C.moves,flush=True)

def test_ring(g,k,h,rng):
    G=Graph();old=[G.vertex(i%2) for i in range(g+(g%2))]
    for i,x in enumerate(old):G.edge(x,old[(i+1)%len(old)])
    old_count=len(old)
    # One seed suffices on any even cycle via alternating T,D.
    assert len(closure(G,{old[0]}))==old_count
    locks=[lock(G,x,g,h,rng) for x in old]
    gate=[[],[]]
    for l in locks:
        for u in l['gates']:gate[G.side[u]].append(u)
    assert len(gate[0])==len(gate[1]);M=len(gate[0]);mods=[]
    for x,y in zip(*gate):
        m=module(G,g,k,rng);G.edge(m['G'],y);G.edge(m['E'],x);mods.append(m)
    ring=[matching(G,mods[i]['ringouts'],mods[(i+1)%M]['inputs'],rng) for i in range(M)]
    switches=switch_girth(G,ring,g,rng)
    assert all(len(a)==3 for a in G.a)
    assert len(G.a)==old_count+old_count*(9*h-2)+6*k*M
    G.assert_girth(g);G.connected()
    for m in mods:G.fort(m['W'])
    C=Coloring(G,[old[0]]+[m['L'][1] for m in mods]+mods[0]['inputs'])
    for m in mods:clear_module(C,m,g)
    for l in locks:assert set(l['gates'])<=C.blue
    clear_path(C,old+[old[0]])
    for l in locks:clear_lock(C,l)
    assert len(C.blue)==len(G.a)
    print('ring',g,k,h,'N',len(G.a),'M',M,'ring switches',switches,'literal moves',C.moves,flush=True)

def main():
    rng=Random(3962)
    for g in (4,6,8,10):
        c=2*(1+3*(2**(g-1)-1));k=c+10*g+11;h=2*c+2*g+7
        test_local(g,k,h,rng)
    test_ring(4,45,11,rng)
    test_ring(6,55,15,rng)
    test_ring(8,80,19,rng)
    print('PASS: all literal checks',flush=True)
if __name__=='__main__':main()
