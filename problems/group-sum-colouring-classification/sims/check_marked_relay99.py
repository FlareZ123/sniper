#!/usr/bin/env python3
"""Exact diagnostics for marked-relay subcubic universal detectors; stdlib only."""
from itertools import product
from collections import deque


def mm(a,b):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]


def charpoly(a):
    n=len(a); b=[[int(i==j) for j in range(n)] for i in range(n)]; co=[1]
    for k in range(1,n+1):
        b=mm(a,b); tr=sum(b[i][i] for i in range(n)); assert tr%k==0
        c=-tr//k; co.append(c)
        for i in range(n): b[i][i]+=c
    assert not any(map(any,b))
    return co[::-1]


def pmul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c


def group(factors):
    el=list(product(*(range(k) for k in factors))); loc={x:i for i,x in enumerate(el)}
    add=[[loc[tuple((x+y)%k for x,y,k in zip(a,b,factors))] for b in el] for a in el]
    neg=[row.index(0) for row in add]
    return add,neg


def check_group(factors):
    add,neg=group(factors); h=len(add); q=h-1; r=h-2; nz=range(1,h)
    c0=r**4+r**3+3*r*r+1; cap=0
    for e,b in product(nz,range(h)):
        direct=sum((r+(add[e][d]==0))*(r+(add[e][c]==0))
                   for c,d in product(nz,repeat=2) if add[c][d]!=b)
        formula=c0-r*r*(b==0)+2*r*(b==neg[e])-(b==add[neg[e]][neg[e]])
        assert direct==formula; cap+=1
    for t in range(h):
        B=[[int(add[a][c]!=t) for c in nz] for a in nz]
        if t:
            Bi=[[-int(add[a][c]==t)+int(c==t)+int(a==t)-q*int(a==c==t)
                 for c in nz] for a in nz]
            assert mm(B,Bi)==[[int(i==j) for j in range(q)] for i in range(q)]
        for a,c in product(nz,repeat=2):
            b=add[a][c]; e=add[t][neg[b]]
            if not e: continue
            u=c0-r*r*(b==0)+2*r*(b==neg[e])-(b==add[neg[e]][neg[e]])
            target=(c0+2*r) if not t else c0-r*r*(b==0)-(b==add[t][t])
            assert u==target
    M=[[0,1,0,0],[-q,0,0,-1],[0,1,-r,-1],[0,-1,-1,0]]
    N=[[q*r,r-1,r],[q,1,1],[0,1,-r]]
    p=pmul([-1,1],pmul(charpoly(mm(M,M)),charpoly(mm(N,N))))
    assert len(p)==9 and p[0]!=0
    states=list(product(nz,range(h))); ix={x:i for i,x in enumerate(states)}; n=len(states)
    def T(v):
        rows=[0]*h
        for i,(a,b) in enumerate(states): rows[a]+=v[i]
        ev=[rows[a]-v[i] for i,(a,b) in enumerate(states)]
        totals=[0]*h
        for i,(a,b) in enumerate(states): totals[add[a][b]]+=ev[i]
        return [totals[add[a][b]]-(ev[ix[b,a]] if b else 0) for a,b in states]
    for j in range(n):
        v=[int(i==j) for i in range(n)]; out=[p[-1]*x for x in v]
        for a in p[-2::-1]: out=[x+a*y for x,y in zip(T(T(out)),v)]
        assert not any(out), (factors,j)
    return cap,n


class Graph:
    def __init__(self): self.adj=[]
    def v(self): self.adj.append(set()); return len(self.adj)-1
    def e(self,a,b):
        assert a!=b and b not in self.adj[a]
        self.adj[a].add(b); self.adj[b].add(a)
    def path(self,a,b,length):
        for _ in range(length-1): c=self.v(); self.e(a,c); a=c
        self.e(a,b)
    def cycle(self,a,length):
        b=self.v(); self.e(a,b); self.path(b,a,length-1)
    def cap(self,a,length):
        b=self.v(); self.e(a,b); self.cycle(b,length)
    def block(self,g,nrelay):
        u,v=self.v(),self.v(); self.path(u,v,g-1)
        a=u; marks=[]
        for i in range(nrelay):
            b=self.v(); self.e(a,b); a=b
            if i in (0,2):
                x=self.v(); self.e(b,x); marks.append(x)
                y=self.v(); self.e(x,y); self.cap(y,g)
            else: self.cap(b,g)
        self.e(a,v); return marks
    def check(self,g):
        n=len(self.adj); assert all(2<=len(x)<=3 for x in self.adj)
        col={0:0}; q=deque([0])
        while q:
            a=q.popleft()
            for b in self.adj[a]:
                if b not in col: col[b]=1-col[a]; q.append(b)
                else: assert col[b]!=col[a]
        assert len(col)==n
        for root in range(n):
            d={root:0}; parent={root:-1}; q=deque([root])
            while q:
                a=q.popleft()
                for b in self.adj[a]:
                    if b not in d: d[b]=d[a]+1; parent[b]=a; q.append(b)
                    elif parent[a]!=b and parent[b]!=a: assert d[a]+d[b]+1>=g
        a={i:set(x) for i,x in enumerate(self.adj)}
        while a:
            v=next((v for v,x in a.items() if len(x)<=2),None)
            assert v is not None, 'width-two elimination failed'
            nb=list(a.pop(v))
            for w in nb: a[w].remove(v)
            if len(nb)==2: x,y=nb; a[x].add(y); a[y].add(x)
        return n


def main():
    groups=[(4,),(2,2),(5,),(6,),(7,),(8,),(4,2),(2,2,2),(9,),(3,3),
            (10,),(11,),(12,),(6,2),(16,),(4,4),(2,2,2,2)]
    caps=states=0
    for f in groups:
        c,s=check_group(f); caps+=c; states+=s
    for r in range(4,10001):
        c=r**4+r**3+3*r*r+1
        assert (r+2)**2*(r*r+1)<=2*c and (r+2)*2*r<=2*c
    graphs=vertices=0
    for g,k in product((4,6,12),(1,2,3,5)):
        G=Graph(); marks=[G.block(g,4+2*(i%3)) for i in range(k)]
        for i in range(k): G.path(marks[i][1],marks[(i+1)%k][0],g+2)
        vertices+=G.check(g); graphs+=1
    print(f'PASS {caps} cap entries; {states} basis annihilations; 9997 margins; {graphs} graph rings ({vertices} vertices)')

if __name__=='__main__': main()
