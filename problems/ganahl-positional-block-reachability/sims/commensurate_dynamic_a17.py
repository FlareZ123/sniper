#!/usr/bin/env python3
"""Exact effective-base implementation of the universal dynamic-layout theorem.
Python 3 stdlib. The analytic proofs, not finite tests, establish the theorem.
"""
from bisect import bisect_right
from collections import deque
from dataclasses import dataclass
from itertools import product
from math import prod
from random import Random


def digits(n,C):
    z=[]
    while n:n,d=divmod(n,C);z.append(d)
    return z


def words(n,C,k):
    a=[[] for _ in range(k)]
    for i,d in enumerate(digits(n,C)):
        if d:a[i%k].append(d)
    return tuple(map(tuple,a))


class Literal:
    def __init__(self,n,C,k):
        self.n=n;self.C=C;self.k=k;self.M=C**k;self.p=[1];self.steps=0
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
        k=self.k;d=self.digit(p+k);n=self.n;assert self.digit(p)==0 and d
        self.prefix(p+k+1,True);self.move(p+1,k-1,True)
        self.move(p,2*k,False);self.prefix(p+k+1,False)
        assert self.n==n-d*(self.cp(p+k)-self.cp(p))
    def relocate(self,p,q):
        k=self.k;d=self.digit(p);assert d and (p-q)%k==0
        while p<q:
            assert self.digit(p+k)==0;self.move(p,1,True);p+=k
        while p>q:
            assert self.digit(p-k)==0;self.down(p-k);p-=k
        assert self.digit(q)==d


def canonical(w,C,k):
    return sum(d*C**(r+k*i) for r,row in enumerate(w) for i,d in enumerate(row))


def reposition(lit,target):
    C,k=lit.C,lit.k;old=lit.n;before=lit.steps;N=0
    assert words(old,C,k)==words(target,C,k)
    x=digits(old,C);y=digits(target,C)
    for r in range(k):
        a=[i for i in range(r,len(x),k) if x[i]];b=[i for i in range(r,len(y),k) if y[i]]
        N+=len(a);assert len(a)==len(b)
        for p,q in reversed(list(zip(a,b))):
            if p<q:lit.relocate(p,q)
        for p,q in zip(a,b):
            if p>q:lit.relocate(p,q)
    assert lit.n==target
    assert lit.steps-before<=4*N*((max(len(x),len(y))+k-1)//k)
    return lit.steps-before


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
    k=len(G);E=[]
    for r in range(k):
        s=(r+1)%k
        a=[i for i,g in enumerate(G[r]) for _ in range(g.f)]
        b=[j for j,g in enumerate(G[s]) for _ in range(g.I)]
        assert len(a)==len(b)
        E.extend(((r,i),(s,j)) for i,j in zip(a,b))
    return E


def prefix(a):
    z=[0]
    for x in a:z.append(z[-1]+x)
    return z


def witness(P,J,e,f,sign):
    """Minimum obstruction cut containing these two specified crossing edges."""
    k=len(P);lo=[0]*k;hi=[len(row)-1 for row in P]
    for (r,i),(s,j) in (e,f):
        if sign==1:hi[r]=min(hi[r],i);lo[s]=max(lo[s],j+1)
        else:lo[r]=max(lo[r],i+1);hi[s]=min(hi[s],j)
    c=lo[:]
    if any(x>y for x,y in zip(c,hi)):return None
    while True:
        changed=False
        for r in range(k):
            s=(r+1)%k
            if sign==1:u=s;v=bisect_right(J[s],P[r][c[r]])
            else:u=r;v=bisect_right(P[r],J[s][c[s]])
            if v>hi[u]:return None
            if v>c[u]:c[u]=v;changed=True
        if not changed:return tuple(c)


def cut_sign(P,J,c):
    k=len(P);d=[J[(r+1)%k][c[(r+1)%k]]-P[r][c[r]] for r in range(k)]
    return 1 if min(d)>0 else -1 if max(d)<0 else 0


def crossing(e,c,sign):
    (r,i),(s,j)=e
    return i>=c[r] and j<c[s] if sign==1 else i<c[r] and j>=c[s]


def augmentation(G,E,exhaustive=False):
    k=len(G);P=[prefix(g.f for g in row) for row in G];J=[prefix(g.I for g in row) for row in G]
    n=len(E);adj=[set() for _ in E];extra=[];checks=0
    A=[i for i,e in enumerate(E) if e[0][0]==0];B=[i for i,e in enumerate(E) if e[0][0]==k-1]
    for i,e in enumerate(E):
        for j,f in enumerate(E):
            if e[1]==f[0]:adj[i].add(j)
    cuts=None
    if exhaustive and prod(map(len,P))<=20000:
        cuts=[(c,cut_sign(P,J,c)) for c in product(*(range(len(row)) for row in P))]
        cuts=[(c,s) for c,s in cuts if s]
    for i in A:
        for j in B:
            ws=[witness(P,J,E[i],E[j],s) for s in (1,-1)]
            for c,s in zip(ws,(1,-1)):
                if c is not None:assert cut_sign(P,J,c)==s and crossing(E[i],c,s) and crossing(E[j],c,s)
            if cuts is not None:
                for c,s in zip(ws,(1,-1)):
                    hits=[d for d,t in cuts if t==s and crossing(E[i],d,s) and crossing(E[j],d,s)]
                    assert (c is not None)==bool(hits)
                    if c is not None:assert all(all(x<=y for x,y in zip(c,d)) for d in hits)
                    checks+=1
            if any(c is not None for c in ws):adj[i].add(j);extra.append((i,j))
    return adj,extra,checks


def schedule(G,E,C,adj,extra):
    n=len(E);reach=[]
    for i in range(n):
        q=[i];seen={i}
        for j in q:
            for x in adj[j]:
                if x not in seen:seen.add(x);q.append(x)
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
    return out,len(cs)


def graph(G,E,lanes):
    vertices=[(r,i) for r,row in enumerate(G) if r in lanes for i in range(len(row)+1)]
    adj={v:set() for v in vertices}
    for r in lanes:
        for i in range(len(G[r])):adj[r,i].add((r,i+1))
    for (r,i),(s,j) in E:
        if r in lanes and s in lanes:
            adj[r,i].add((s,j+1));adj[s,j].add((r,i+1))
    ind=dict.fromkeys(vertices,0)
    for row in adj.values():
        for v in row:ind[v]+=1
    q=deque(v for v in vertices if ind[v]==0);order=[]
    while q:
        v=q.popleft();order.append(v)
        for u in sorted(adj[v]):
            ind[u]-=1
            if ind[u]==0:q.append(u)
    assert len(order)==len(vertices)
    return order,adj


def compatible(e,pos):
    (r,i),(s,j)=e
    return pos[r,i]<pos[s,j+1] and pos[s,j]<pos[r,i+1]


def interleave(other,h,a):
    out=[];p=0
    for j in range(a+1):
        while p<len(other) and h[other[p]]==j:out.append(other[p]);p+=1
        out.append((0,j))
    while p<len(other):assert h[other[p]]==a+1;out.append(other[p]);p+=1
    return out


def execute(G,C,exhaustive=False):
    k=len(G);a=len(G[0]);last=k-1;z=len(G[last]);E=matched(G)
    adj,extra,cutchecks=augmentation(G,E,exhaustive)
    events,ncomp=schedule(G,E,C,adj,extra)
    P,pa=graph(G,E,range(1,k));order,_=graph(G,[e for e in E if e[0][0]!=last],range(k))
    h0={};j=0
    for v in order:
        if v[0]==0:j+=1
        else:h0[v]=j
    h=h0.copy();other=[v for v in order if v[0]!=0]
    p={v:(v[1] if v[0]==last else -1) for v in P}
    s={v:(v[1] if v[0]==last else z+1) for v in P}
    for v in P:
        for u in pa[v]:p[u]=max(p[u],p[v])
    for v in reversed(P):
        for u in pa[v]:s[v]=min(s[v],s[u])
    # Seed lower bounds at seam right boundaries; upper at seam left boundaries.
    low=[0]*(z+1);up=[a+1]*(z+1)
    weights={};positions={};H=0;n=0
    for r,i in order:
        positions[r,i]=H
        if i<len(G[r]):
            g=G[r][i];g.size=len(g.word);g.cap=len(g.word)+g.I;g.home=H+r
            for j,d in enumerate(g.word):n+=d*C**(g.home+k*j)
            weights[r,i]=g.cap+3 if g.cap else 0
        else:weights[r,i]=0
        H+=k*weights[r,i]
    assert n>0;source=tuple(tuple(d for g in row for d in g.word) for row in G)
    lit=Literal(canonical(source,C,k),C,k);endpoint_moves=reposition(lit,n)
    swapped=set();swap_cost=0;dynamic_steps=0
    N=sum(len(g.word) for row in G for g in row);W=sum(weights.values());F=len(E)
    assert W<=4*(N+F)<=8*N
    pendingA={i for i,e in enumerate(E) if e[0][0]==0};internal={i for i,e in enumerate(E) if 0<e[0][0]<last};B=set()
    def get(x):return G[x[0]][x[1]]
    def mass(g):return sum(lit.digit(g.home+k*j) for j in range(g.size))
    def swap(i):
        nonlocal swap_cost
        u,v=order[i:i+2];assert u[0]!=v[0]
        key=tuple(sorted((u,v)));assert key not in swapped,('repeated swap',key);swapped.add(key)
        wu,wv=weights[u],weights[v];start=positions[u]
        assert positions[v]==start+k*wu
        gu=get(u) if u[1]<len(G[u[0]]) else None
        gv=get(v) if v[1]<len(G[v[0]]) else None
        before=lit.steps
        if gu is not None:
            for j in range(gu.size-1,-1,-1):
                p0=gu.home+k*j;lit.relocate(p0,p0+k*wv)
            gu.home+=k*wv
        if gv is not None:
            for j in range(gv.size):
                p0=gv.home+k*j;lit.relocate(p0,p0-k*wu)
            gv.home-=k*wu
        positions[v]=start;positions[u]=start+k*wv
        order[i:i+2]=[v,u];swap_cost+=wu*wv
        assert lit.steps-before<=5*wu*wv
    def align(desired):
        for i,v in enumerate(desired):
            j=order.index(v,i)
            while j>i:swap(j-1);j-=1
        assert order==desired
    def merge(g):
        p=g.home+k*(g.size-2);assert lit.digit(p)+lit.digit(p+k)<C
        lit.move(p,1,True);lit.down(p);g.size-=1
    for e in events:
        (r,i),(t,j)=E[e]
        if r==last:
            B.add(e);low[i+1]=max(low[i+1],j+1);up[i]=min(up[i],j+1)
            L=low[:];U=up[:]
            for l in range(1,len(L)):L[l]=max(L[l],L[l-1])
            for l in range(len(U)-2,-1,-1):U[l]=min(U[l],U[l+1])
            for v in P:
                l=L[p[v]] if p[v]>=0 else 0;u=U[s[v]] if s[v]<=z else a+1
                assert l<=u;h[v]=min(max(h0[v],l),u)
            for v in P:
                for u in pa[v]:assert h[v]<=h[u]
            other.sort(key=h.__getitem__) # stable: ties preserve the previous order
            align(interleave(other,h,a))
        pos={v:i for i,v in enumerate(order)}
        assert all(compatible(E[j],pos) for j in pendingA|internal|B)
        assert compatible(E[e],pos)
        if r==0:pendingA.remove(e)
        g,tg=get((r,i)),get((t,j));assert g.f and tg.I and mass(g)>=C
        before=lit.steps
        while True:
            p0=g.home+k*(g.size-2);d1,d2=lit.digit(p0),lit.digit(p0+k)
            assert g.size>=2 and d1 and d2
            if d1+d2>=C:break
            merge(g)
        v=max(((r,i),(t,j)),key=positions.__getitem__)
        x=positions[v]+k*(weights[v]-2)+r
        assert x+1<positions[v]+k*weights[v]
        lit.relocate(p0+k,x);lit.relocate(p0,x-k);assert lit.digit(x+1)==0
        lit.move(x-k,1,True);g.size-=2
        if d1+d2>C:
            lit.relocate(x,g.home+k*g.size);g.size+=1
        lit.relocate(x+1,tg.home+k*tg.size);tg.size+=1
        g.f-=1;tg.I-=1;dynamic_steps+=lit.steps-before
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
    assert words(lit.n,C,k)==tuple(target)
    endpoint_moves+=reposition(lit,canonical(target,C,k))
    assert lit.peak<=H+2*k
    assert 2*swap_cost<=W**2
    assert lit.steps-endpoint_moves<=5*swap_cost+(10*W+1)*F+5*N
    return len(E),len(extra),ncomp,len(swapped),swap_cost,lit.steps,lit.peak,dynamic_steps,cutchecks,endpoint_moves


def random_group_certificate(C,k,rng):
    q=[rng.randrange(1,6) for _ in range(k)];F=[rng.randrange(0,9) for _ in range(k)]
    f=[[0]*v for v in q];I=[[0]*v for v in q]
    for r in range(k):
        for _ in range(F[r]):f[r][rng.randrange(q[r])]+=1
        for _ in range(F[(r-1)%k]):I[r][rng.randrange(q[r])]+=1
    G=[]
    for r in range(k):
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


def obstruction_bands(C,k,rng,bands):
    G=[[] for _ in range(k)]
    for _ in range(bands):
        sign=rng.choice((1,-1));F=rng.randrange(1,C)
        for r in range(k):
            t=rng.randrange(F,C)
            receiver=Group([1]*(t-F),t,0,F)
            goal=rng.randrange(1,C);A=C*F+goal
            w=[]
            while A:
                x=rng.randrange(1,min(A,C-1)+1);w.append(x);A-=x
            sender=Group(w,goal,F,0)
            middle=[Group([d],d,0,0) for d in [rng.randrange(1,C) for _ in range(rng.randrange(4))]]
            G[r].extend([receiver]+middle+[sender] if sign==1 else [sender]+middle+[receiver])
    return G


def main():
    import sys
    bases=[int(x) for x in sys.argv[1:] if not x.startswith("--lanes=")] or list(range(2,8))
    lane_args=[x.split("=",1)[1] for x in sys.argv[1:] if x.startswith("--lanes=")]
    selected=set(map(int,lane_args[0].split(","))) if lane_args else set(range(2,8))
    tot=[0]*10;cases=0;obstructed=0;bandcases=0
    for C in bases:
        rng=Random(17061206+C)
        for k in range(2,8):
            got=0
            while got<20:
                G=random_group_certificate(C,k,rng)
                if G is None:continue
                got+=1
                if k not in selected:continue
                v=execute(G,C,True);tot=[a+b for a,b in zip(tot,v)];cases+=1;obstructed+=bool(v[1])
        for k in range(2,8):
            for _ in range(3):
                G=obstruction_bands(C,k,rng,rng.randrange(1,4))
                if k not in selected:continue
                v=execute(G,C,True)
                tot=[a+b for a,b in zip(tot,v)];cases+=1;bandcases+=1;assert v[1];obstructed+=1
        print("finished base",C,"cases",cases,flush=True)
    print(dict(cases=cases,obstructed=obstructed,obstruction_bands=bandcases,carry_events=tot[0],extra_precedences=tot[1],SCCs=tot[2],boundary_swaps=tot[3],weighted_swaps=tot[4],literal_moves=tot[5],sum_peaks=tot[6],carry_moves=tot[7],exhaustive_cut_comparisons=tot[8],endpoint_moves=tot[9]))

if __name__=='__main__':main()
