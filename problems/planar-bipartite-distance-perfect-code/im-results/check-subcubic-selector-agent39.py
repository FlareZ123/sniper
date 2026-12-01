#!/usr/bin/env python3
"""Literal graph diagnostics for the two-length parsimonious subcubic reduction.
No external dependencies. Run as python3 check-subcubic-selector-agent39.py.
Checks adjacency distances directly; restricted counts use no clause constraints.
"""
from collections import deque
from itertools import product

class Graph:
    def __init__(self): self.adj=[]
    def vertex(self):
        self.adj.append(set()); return len(self.adj)-1
    def edge(self,u,v):
        assert u!=v and v not in self.adj[u]
        self.adj[u].add(v);self.adj[v].add(u)
    def path(self,u,n,v=None):
        assert n>=1
        for _ in range(n-1):
            x=self.vertex();self.edge(u,x);u=x
        x=self.vertex() if v is None else v
        self.edge(u,x);return x
    def arm(self,u,n):
        a=[u]
        for _ in range(n): a.append(self.path(a[-1],1))
        return a
    def ball(self,u,r):
        seen={u};front={u}
        for _ in range(r):
            front={v for x in front for v in self.adj[x]}-seen
            seen|=front
        return seen
    def check(self):
        assert max(map(len,self.adj))<=3
        col={0:0};q=deque([0])
        while q:
            u=q.popleft()
            for v in self.adj[u]:
                if v not in col:col[v]=1-col[u];q.append(v)
                else: assert col[u]!=col[v]
        assert len(col)==len(self.adj)

def forced(G,w,d,p,s):
    assert d+1<=s<=p
    L=(p-1)//2;h=d-L
    if 2*L>=d:
        u=G.path(w,s-h);sp=G.arm(u,2*h);c=sp[h]
        for v in sp:G.arm(v,L)
    else:
        L=p//2;h=d-L;c=G.path(w,s);fr=[c]
        for _ in range(h):fr=[G.path(v,1) for v in fr for j in range(2)]
        for v in fr:G.arm(v,L);G.arm(v,L)
    return c

def selector(G,a,d,p,attach):
    r=2 if p%2 else 3
    t=G.arm(a,d)
    if r<=2*d-p or r==d:
        for k in range(1,d+1):
            if k!=r:attach(t[k],max(d+1,p+1-min(k,abs(k-r))))
    elif p%2:
        u=G.arm(t[1],d-1)[1];attach(u,p-1)
    else:
        u=G.arm(t[1],d-2)[1];attach(u,p-1);attach(t[2],p)
    return (a,t[r])

def construct(formula,d,p,t=2):
    assert t>=2 and d<p<2*d
    n=1+max(max(c) for c in formula)
    short=(p-1)//2;long=short+1
    G=Graph();roots=[G.vertex() for _ in range(n)];clauses=[];ext=[]
    for C in formula:
        occ=[]
        for j,x in enumerate(C):
            prev=x;chain=[]
            for i in range(2*t):
                y=len(roots);roots.append(G.vertex());chain.append(y)
                if p%2:
                    lengths=(long,short)
                    if j and i==1:lengths=(short,short)
                else:
                    lengths=(long,long)
                    if j and i==1:lengths=(long,short)
                clauses.append(((prev,y),lengths,False));prev=y
            ext.append((x,chain));occ.append(prev)
        clauses.append((tuple(occ),(short,long,long),True))
    ports=[[] for _ in roots]
    for j,(C,L,ter) in enumerate(clauses):
        for i,x in enumerate(C):ports[x].append((j,i))
    varbranch={};merged=set()
    for x,pp in enumerate(ports):
        if len(pp)==3:
            b=G.path(roots[x],1);varbranch[x]=b;merged.update(pp[:2])
        assert len(pp)<=3
    attachments=[]
    for j,(C,L,ter) in enumerate(clauses):
        c=G.vertex();b=G.path(c,1) if ter else None
        for i,(x,l) in enumerate(zip(C,L)):
            vm=(j,i) in merged;cm=ter and i>0
            assert not(vm and cm)
            G.path(varbranch[x] if vm else roots[x],l-vm-cm,b if cm else c)
        if (d,p)==(3,4) and not ter: attachments.append((c,d+1))
        else:
            for w in G.arm(c,d-max(L))[1:]:attachments.append((w,d+1))
    choices=[selector(G,a,d,p,lambda w,s:attachments.append((w,s))) for a in roots]
    host_n=len(G.adj)
    fixed=[forced(G,w,d,p,s) for w,s in attachments]
    G.check()
    return G,choices,fixed,ext,host_n

def verify(G,S,d,p):
    covered=set()
    for i,v in enumerate(S):
        if G.ball(v,p).intersection(S[i+1:]):return False
        covered|=G.ball(v,d)
    return len(covered)==len(G.adj)

def restricted_count(G,choices,fixed,d,p):
    """Count literal feasible choices of selector positions, not Boolean formulas.
    Each variable is a Boolean choice. Encode every uncovered vertex as a
    clause and every forbidden pair as a 2-clause, then use exact DPLL.
    """
    N=len(G.adj);covered=set();forbid=set();cs=[]
    for i,u in enumerate(fixed):
        P=G.ball(u,p);assert not P.intersection(fixed[i+1:]);forbid|=P;covered|=G.ball(u,d)
    cover=[[] for _ in range(N)]
    for i,pair in enumerate(choices):
        for b,u in enumerate(pair):
            lit=(i+1) if b else -(i+1)
            if u in forbid:cs.append((-lit,))
            P=G.ball(u,p)
            for j in range(i+1,len(choices)):
                for b2,v in enumerate(choices[j]):
                    if v in P:cs.append((-lit,-(j+1) if b2 else j+1))
            for v in G.ball(u,d):cover[v].append(lit)
    for v in range(N):
        if v not in covered:
            C=set(cover[v])
            if not any(-l in C for l in C):cs.append(tuple(sorted(C)))
    return dpll(set(cs),len(choices))

def dpll(cs,n):
    while True:
        if () in cs:return 0
        unit=next((c[0] for c in cs if len(c)==1),None)
        if unit is None:break
        cs={tuple(l for l in c if l!=-unit) for c in cs if unit not in c};n-=1
    if not cs:return 1<<n
    l=min(cs,key=len)[0]
    return sum(dpll({tuple(k for k in c if k!=-x) for c in cs if x not in c},n-1) for x in [l,-l])

def full_count(G,d,p):
    """Unrestricted exact count on small examples by disjoint first-cover branching."""
    n=len(G.adj);allmask=(1<<n)-1
    B=[sum(1<<v for v in G.ball(u,d)) for u in range(n)]
    P=[sum(1<<v for v in G.ball(u,p)) for u in range(n)]
    def visit(U,A):
        if not U:return 1 # p>d: no extra center can coexist with a dominating set
        best=None
        u=U
        while u:
            bit=u&-u;u-=bit;C=B[bit.bit_length()-1]&A
            if not C:return 0
            if best is None or C.bit_count()<best.bit_count():best=C
            if best.bit_count()==1:break
        out=0
        while best:
            bit=best&-best;best-=bit;k=bit.bit_length()-1
            out+=visit(U&~B[k],A&~P[k]);A&=~bit
        return out
    return visit(allmask,allmask)

def main():
    forms=[[(0,1,2)],[(0,1,2),(0,1,3)],[(0,1,2),(0,3,4),(0,5,6)],[(0,1,2),(0,1,3),(0,2,3),(1,2,3)]]
    checked=0;counts=0;full=0
    for d in range(2,9):
        for p in range(d+1,2*d):
            for f in forms:
                G,choices,fixed,ext,_=construct(f,d,p)
                n=1+max(max(c) for c in f);expected=0
                for vals in product([0,1],repeat=n):
                    if not all(sum(vals[x] for x in C)==1 for C in f):continue
                    expected+=1;V=list(vals)+[None]*(len(choices)-n)
                    for x,chain in ext:
                        for i,y in enumerate(chain):V[y]=V[x] if i%2 else 1-V[x]
                    assert verify(G,[pair[1-v] for pair,v in zip(choices,V)]+fixed,d,p),(d,p,f,vals)
                    checked+=1
                actual=restricted_count(G,choices,fixed,d,p)
                assert actual==expected,(d,p,f,actual,expected)
                counts+=1
                if d<=3 and len(f)==1:
                    assert full_count(G,d,p)==expected,(d,p,'full')
                    full+=1
    print('literal satisfying witnesses',checked,'restricted exact counts',counts,'unrestricted exact counts',full)

if __name__=='__main__':main()
