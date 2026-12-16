#!/usr/bin/env python3
"""Exhaustive and sampled checks of orientation-state compatibility cores."""
from collections import deque
from itertools import product,combinations
import random
class Model:
    def __init__(self,n,edges,a,even):
        self.n=n;self.E=tuple(edges);self.a=a;self.even=even
        self.p=2*a-2 if even else 2*a-1
        self.N=[set() for _ in range(n)]
        for u,v in edges:self.N[u].add(v);self.N[v].add(u)
        self.D=[]
        for u in range(n):
            ds=[[-1,-1] for _ in range(n)];ds[u][0]=0;q=deque([(u,0)])
            while q:
                x,r=q.popleft()
                for y in self.N[x]:
                    if ds[y][1-r]<0:ds[y][1-r]=ds[x][r]+1;q.append((y,1-r))
            self.D.append(ds)
        assert all(self.D[i][i][1]<0 or self.D[i][i][1]>4*a-1 for i in range(n))
        self.hubs=[tuple(a if u==x else -a if v==x else 0 for u,v in edges) for x in range(n)]
        self.hubset=set(self.hubs);self.zero=(0,)*len(edges)
        assert len(self.hubset)==n
    def amp(self,t):
        m=[0]*self.n
        for (u,v),z in zip(self.E,t):
            if z>0:m[v]=max(m[v],z)
            if z<0:m[u]=max(m[u],-z)
        return m
    def valid(self,t):
        a=self.a;M=max(map(abs,t),default=0)
        if M>a:return False
        if M==a and t not in self.hubset:return False
        if self.even and M==a-1:
            labels={u if z>0 else v for (u,v),z in zip(self.E,t) if abs(z)==M}
            if len(labels)!=1:return False
        m=self.amp(t)
        for i,j in combinations(range(self.n),2):
            if m[i] and m[j]:
                k=self.D[i][j][1]
                if 0<=k<=2*(m[i]+m[j])-3:return False
        return True
    def label(self,t):
        if t in self.hubset:return self.hubs.index(t)
        if self.even and max(map(abs,t))==self.a-1:
            return next(u if z>0 else v for (u,v),z in zip(self.E,t) if abs(z)==self.a-1)
        return 0
    def unsafe(self,t):
        m=self.amp(t);return {u for u in range(self.n) if any(m[i]>0 and 0<=self.D[u][i][0]<=2*m[i]-2 for i in range(self.n))}
    def path(self,t,u):
        assert u not in self.unsafe(t)
        out=[]
        for s in range(self.a+1):
            z=[]
            for (v,w),x in zip(self.E,t):
                if u in (v,w):
                    sign=1 if u==v else -1
                    assert sign*x>=0
                    z.append(sign*max(abs(x)-s,s))
                else:z.append((1 if x>=0 else -1)*max(abs(x)-s,0))
            out.append(tuple(z))
        assert out[0]==t and out[-1]==self.hubs[u]
        assert all(self.valid(z) for z in out),(t,u,out)
        assert all(max(abs(x-y) for x,y in zip(z,w))<=1 for z,w in zip(out,out[1:]))
        return out
    def check_state(self,t):
        assert self.valid(t)
        U=self.unsafe(t)
        assert all(not (u in U and v in U) for u,v in self.E)
        for u in range(self.n):
            if u not in U:self.path(t,u)
    def states(self):
        return [t for t in product(range(1-self.a,self.a),repeat=len(self.E)) if self.valid(t)]+self.hubs
    def verify_all(self):
        vs=self.states();N=len(vs);ix={v:i for i,v in enumerate(vs)};assert N==len(ix)
        adj=[set() for _ in vs]
        for i,t in enumerate(vs):
            self.check_state(t)
            for w in product(*(range(max(-self.a,x-1),min(self.a,x+1)+1) for x in t)):
                j=ix.get(w)
                if j is not None and j!=i:adj[i].add(j)
        def bfs(s):
            d=[-1]*N;d[s]=0;q=deque([s])
            while q:
                u=q.popleft()
                for v in adj[u]:
                    if d[v]<0:d[v]=d[u]+1;q.append(v)
            assert min(d)>=0
            return d
        dh=[bfs(ix[h]) for h in self.hubs]
        for u,v in self.E:
            assert dh[u][ix[self.hubs[v]]]==2*self.a
            assert all(min(x,y)<=self.a for x,y in zip(dh[u],dh[v]))
        for i,t in enumerate(vs):
            row=bfs(i)
            for j in range(i+1,N):
                if row[j]<=self.p:continue
                w=vs[j];x,y=self.label(t),self.label(w)
                if self.even:assert 0<=self.D[x][y][1]<=3,(t,w,x,y,row[j])
                else:assert t in self.hubset and w in self.hubset and y in self.N[x]
        return N,N*(N-1)//2
    def sampled(self,rounds,rng):
        t=self.zero;count=0
        for _ in range(rounds):
            if rng.randrange(3)==0:t=rng.choice(self.hubs)
            elif rng.randrange(2)==0:
                U=self.unsafe(t);u=rng.choice(list(set(range(self.n))-U))
                t=rng.choice(self.path(t,u))
            else:
                v=tuple(max(-self.a,min(self.a,x+rng.choice((-1,0,1)))) for x in t)
                if self.valid(v):t=v
            self.check_state(t);count+=1
        return count
def cycle(n):return [(i,(i+1)%n) for i in range(n)]
def path(n):return [(i,i+1) for i in range(n-1)]
if __name__=='__main__':
    ncases=total=0
    for n,E in [(3,path(3)),(4,path(4)),(4,cycle(4)),(5,[(0,i) for i in range(1,5)]),(6,cycle(6))]:
        for a,even in [(2,False),(3,False),(3,True),(4,True)]:
            if len(E)>4 and a>2:continue
            M=Model(n,E,a,even);N,pairs=M.verify_all();ncases+=1;total+=pairs
            print(n,len(E),a,even,N,pairs,flush=True)
    print(ncases,'full metric cases;',total,'metric pairs')
    rng=random.Random(381212);count=0
    for a in range(2,9):
        for even in [False,True] if a>=3 else [False]:
            for n,E in [(4*a+1,cycle(4*a+1)),(4*a+3,cycle(4*a+3)),(2*a+3,path(2*a+3))]:
                M=Model(n,E,a,even);count+=M.sampled(100,rng)
    print(count,'sampled state/path cases, all passed')
