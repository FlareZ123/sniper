#!/usr/bin/env python3
"""Exact literal diagnostic for the universal two-lane quadratic path theorem.
Python 3 stdlib; no theorem premises are based on finite tests.
"""
from dataclasses import dataclass
from random import Random
from collections import deque


def digits(n,C):
    z=[]
    while n:n,d=divmod(n,C);z.append(d)
    return z


def words(n,C):
    a=[[],[]]
    for i,d in enumerate(digits(n,C)):
        if d:a[i%2].append(d)
    return tuple(map(tuple,a))


class Literal:
    def __init__(self,n,C):
        self.n=n;self.C=C;self.M=C*C;self.p=[1];self.steps=0
        self.height=len(digits(n,C));self.peak=self.height
    def cp(self,i):
        while len(self.p)<=i:self.p.append(self.p[-1]*self.C)
        return self.p[i]
    def digit(self,p):return self.n//self.cp(p)%self.C
    def move(self,p,l,up):
        assert p>=0 and l>0
        z=self.cp(p);d=self.n//z%self.cp(l)
        if up:e=d*self.M
        else:assert d%self.M==0;e=d//self.M
        self.n+=(e-d)*z;self.steps+=1;assert self.n>0
        while self.n>=self.cp(self.height):self.height+=1
        while self.height>1 and self.n<self.cp(self.height-1):self.height-=1
        self.peak=max(self.peak,self.height)
    def prefix(self,p,up):self.move(p,max(1,self.height-p),up)
    def down(self,p):
        d=self.digit(p+2);n=self.n;assert self.digit(p)==0 and d
        self.prefix(p+3,True);self.move(p+1,1,True)
        self.move(p,4,False);self.prefix(p+3,False)
        assert self.n==n-d*(self.cp(p+2)-self.cp(p))
    def relocate(self,p,q):
        d=self.digit(p);assert d and (p-q)%2==0
        while p<q:
            assert self.digit(p+2)==0;self.move(p,1,True);p+=2
        while p>q:
            assert self.digit(p-2)==0;self.down(p-2);p-=2
        assert self.digit(q)==d


@dataclass
class Group:
    word: list
    goal: int
    f: int
    I: int
    size: int=0
    home: int=0
    cap: int=0


def matched(G):
    E=[]
    for r in range(2):
        a=[i for i,g in enumerate(G[r]) for _ in range(g.f)]
        b=[j for j,g in enumerate(G[1-r]) for _ in range(g.I)]
        assert len(a)==len(b)
        E.extend(((r,i),(1-r,j)) for i,j in zip(a,b))
    return E


def cell(e):
    (r,i),(s,j)=e
    return (i+1,j+1) if r==0 else (j+1,i+1)


def incomparable(x,y):return (x[0]-y[0])*(x[1]-y[1])<0


def augmented_order(G,E,C):
    """All incomparable A events before B events; preserve original SCCs."""
    n=len(E);X=[cell(e) for e in E];adj=[set() for _ in E];extra=[]
    for i,e in enumerate(E):
        for j,f in enumerate(E):
            if e[1]==f[0]:adj[i].add(j)
            if e[0][0]==0 and f[0][0]==1 and incomparable(X[i],X[j]):
                adj[i].add(j);extra.append((i,j))
    # Small exact diagnostic SCC: transitive reachability then equivalence.
    reach=[]
    for i in range(n):
        q=[i];seen={i}
        for j in q:
            for k in adj[j]:
                if k not in seen:seen.add(k);q.append(k)
        reach.append(seen)
    comp=[-1]*n;cs=[]
    for i in range(n):
        if comp[i]>=0:continue
        a=sorted(j for j in reach[i] if i in reach[j]);c=len(cs);cs.append(a)
        for j in a:assert comp[j]<0;comp[j]=c
    assert all(comp[i]!=comp[j] for i,j in extra)
    ca=[set() for _ in cs];ind=[0]*len(cs)
    for i in range(n):
        for j in adj[i]:
            a,b=comp[i],comp[j]
            if a!=b and b not in ca[a]:ca[a].add(b);ind[b]+=1
    q=deque(i for i,d in enumerate(ind) if d==0)
    A=[[sum(g.word) for g in row] for row in G];out=[]
    while q:
        c=q.popleft();pending=set(cs[c])
        while pending:
            i=next((i for i in sorted(pending) if A[E[i][0][0]][E[i][0][1]]>=C),None)
            assert i is not None,('SCC stall',G,E,pending)
            (r,g),(s,h)=E[i];A[r][g]-=C;A[s][h]+=1
            out.append(i);pending.remove(i)
        for j in sorted(ca[c]):
            ind[j]-=1
            if ind[j]==0:q.append(j)
    assert len(out)==n
    at={e:i for i,e in enumerate(out)};assert all(at[i]<at[j] for i,j in extra)
    assert A==[[g.goal for g in row] for row in G]
    return out,len(extra),len(cs)


def envelope(cells,a,b):
    L=[max([0]+[j for i,j in cells if i<=x]) for x in range(a+1)]
    U=[min([b+1]+[j for i,j in cells if i>x]) for x in range(a+1)]
    assert all(l<=u for l,u in zip(L,U))
    return L,U


def order_from_h(h,b):
    out=[];j=0
    for i,x in enumerate(h):
        assert j<=x<=b+1
        while j<x:out.append((1,j));j+=1
        out.append((0,i))
    while j<=b:out.append((1,j));j+=1
    return out


def execute(G,C):
    E=matched(G);schedule,nextra,ncomp=augmented_order(G,E,C)
    a,b=map(len,G);X=[cell(e) for e in E]
    Aevents={i for i,e in enumerate(E) if e[0][0]==0}
    h0,_=envelope([X[i] for i in Aevents],a,b);h=h0[:]
    order=order_from_h(h,b);weights={};positions={};H=0;n=0
    for r,i in order:
        positions[r,i]=H
        if i<len(G[r]):
            g=G[r][i];g.size=len(g.word);g.cap=sum(g.word)+g.I;g.home=H+r
            for j,d in enumerate(g.word):n+=d*C**(g.home+2*j)
            weights[r,i]=g.cap+3
        else:weights[r,i]=3
        H+=2*weights[r,i]
    assert n>0;lit=Literal(n,C);swapped=set();swap_cost=0;Bcells=[];dynamic_steps=0
    def get(x):return G[x[0]][x[1]]
    def mass(g):return sum(lit.digit(g.home+2*j) for j in range(g.size))
    def swap(p):
        nonlocal swap_cost
        u,v=order[p:p+2];assert u[0]!=v[0]
        key=tuple(sorted((u,v)));assert key not in swapped;swapped.add(key)
        wu,wv=weights[u],weights[v];start=positions[u]
        assert positions[v]==start+2*wu
        gu=get(u) if u[1]<len(G[u[0]]) else None
        gv=get(v) if v[1]<len(G[v[0]]) else None
        before=lit.steps
        if gu is not None:
            for j in range(gu.size-1,-1,-1):
                p0=gu.home+2*j;lit.relocate(p0,p0+2*wv)
            gu.home+=2*wv
        if gv is not None:
            for j in range(gv.size):
                p0=gv.home+2*j;lit.relocate(p0,p0-2*wu)
            gv.home-=2*wu
        positions[v]=start;positions[u]=start+2*wv
        order[p:p+2]=[v,u];swap_cost+=wu*wv
        assert lit.steps-before<=5*wu*wv
    def align(desired):
        for i,v in enumerate(desired):
            j=order.index(v,i)
            while j>i:swap(j-1);j-=1
        assert order==desired
    def merge(g):
        p=g.home+2*(g.size-2);assert lit.digit(p)+lit.digit(p+2)<C
        lit.move(p,1,True);lit.down(p);g.size-=1
    for e in schedule:
        (r,i),(s,j)=E[e]
        if r==1:
            Bcells.append(X[e]);L,U=envelope(Bcells,a,b)
            h=[min(max(x,l),u) for x,l,u in zip(h0,L,U)]
            align(order_from_h(h,b))
        else:Aevents.remove(e)
        # Every unprocessed A event and every included B event is compatible.
        for x,y in [X[i] for i in Aevents]+Bcells:assert h[x-1]<=y<=h[x]
        x,y=X[e];assert h[x-1]<=y<=h[x]
        g,t=get((r,i)),get((s,j));assert g.f and t.I and mass(g)>=C
        before=lit.steps
        while True:
            p=g.home+2*(g.size-2);d1,d2=lit.digit(p),lit.digit(p+2)
            assert g.size>=2 and d1 and d2
            if d1+d2>=C:break
            merge(g)
        # Collision column after the later left-boundary's home.
        v=max(((r,i),(s,j)),key=positions.__getitem__)
        z=positions[v]+2*(weights[v]-2)+r
        assert z+1<positions[v]+2*weights[v]
        lit.relocate(p+2,z);lit.relocate(p,z-2);assert lit.digit(z+1)==0
        lit.move(z-2,1,True);g.size-=2
        if d1+d2>C:
            lit.relocate(z,g.home+2*g.size);g.size+=1
        lit.relocate(z+1,t.home+2*t.size);t.size+=1
        g.f-=1;t.I-=1;dynamic_steps+=lit.steps-before
        for row in G:
            for u in row:assert u.size<=u.cap and mass(u)+u.I==C*u.f+u.goal
    target=[]
    for row in G:
        a=[]
        for g in row:
            while g.size>1:merge(g)
            assert g.size==bool(g.goal)
            if g.goal:assert lit.digit(g.home)==g.goal;a.append(g.goal)
        target.append(tuple(a))
    assert words(lit.n,C)==tuple(target)
    assert lit.peak<=H+4
    assert swap_cost<=sum(weights.values())**2//4
    return len(E),nextra,ncomp,len(swapped),swap_cost,lit.steps,lit.peak,dynamic_steps


def random_group_certificate(C,rng):
    q=[rng.randrange(1,7) for _ in range(2)];F=[rng.randrange(0,13) for _ in range(2)]
    f=[[0]*v for v in q];I=[[0]*v for v in q]
    for r in range(2):
        for _ in range(F[r]):f[r][rng.randrange(q[r])]+=1
        for _ in range(F[1-r]):I[r][rng.randrange(q[r])]+=1
    G=[]
    for r in range(2):
        row=[]
        for j in range(q[r]):
            t=rng.randrange(1,C) if q[r]>1 else rng.randrange(C)
            A=C*f[r][j]+t-I[r][j]
            if A<0:return None
            w=[]
            while A:
                x=rng.randrange(1,min(A,C-1)+1);w.append(x);A-=x
            row.append(Group(w,t,f[r][j],I[r][j]))
        G.append(row)
    if not any(g.goal for row in G for g in row) or not any(g.word for row in G for g in row):return None
    return G


def main():
    rng=Random(17061206);tot=[0]*8;cases=0;obstructed=0
    for C in range(2,10):
        got=0
        while got<250:
            G=random_group_certificate(C,rng)
            if G is None:continue
            v=execute(G,C);tot=[a+b for a,b in zip(tot,v)]
            got+=1;cases+=1;obstructed+=bool(v[1])
    for C in range(4,21):
        G=[[Group([],1,0,1),Group([C-1,C-1],C-2,1,0)] for _ in range(2)]
        v=execute(G,C);tot=[a+b for a,b in zip(tot,v)];cases+=1;obstructed+=bool(v[1])
    G=[[Group([],1,0,1),Group([2],2,0,0),Group([1],1,0,0),Group([2,2],1,1,0)] for _ in range(2)]
    v=execute(G,3);tot=[a+b for a,b in zip(tot,v)];cases+=1;obstructed+=bool(v[1])
    print(dict(cases=cases,obstructed=obstructed,carry_events=tot[0],extra_precedences=tot[1],SCCs=tot[2],boundary_swaps=tot[3],weighted_swaps=tot[4],literal_moves=tot[5],sum_peaks=tot[6],carry_moves=tot[7]))

if __name__=='__main__':main()
