"""Exact four-path compression and distinct bounded-search obstructions."""
from pentagon_kempe_agent102 import Exterior
from itertools import permutations
import random

class FivePole:
    def __init__(self,m,p):
        self.V=m+1
        self.edges=[]
        self.inc=[[] for _ in range(m+6)]
        self.c=[]
        A,B,X,C,D=range(m+1,m+6)
        self.leaves=[A,B,X,C,D]
        def edge(u,v,col):
            i=len(self.edges)
            self.edges.append((u,v))
            self.c.append(col)
            self.inc[u].append(i)
            self.inc[v].append(i)
        for j in range(1,m-1,2):
            edge(j,j+1,0)
        for u,v in [(A,0),(B,m-1),(X,m)]:
            edge(u,v,0)
        for j,(u,v) in enumerate(zip([C]+list(p),list(p)+[D])):
            edge(u,v,1+j%2)
        self.c=tuple(self.c)
        assert all(len(es)==3 for es in self.inc[:self.V])
        assert all(len(es)==1 for es in self.inc[self.V:])
    def boundary(self,c):
        return [c[self.inc[v][0]] for v in self.leaves]
    def paths(self,c,a,b):
        seen=set()
        for i,v in enumerate(self.leaves):
            e=self.inc[v][0]
            if i in seen or c[e] not in (a,b):
                continue
            path=[]
            cur=v
            while True:
                path.append(e)
                u,w=self.edges[e]
                cur=w if u==cur else u
                if cur>=self.V:
                    break
                e=next(f for f in self.inc[cur] if c[f]==a+b-c[e])
            j=cur-self.V
            seen.update((i,j))
            yield (i,j),path
    def switch(self,c,a,b,path):
        d=list(c)
        for e in path:
            d[e]=a+b-d[e]
        return tuple(d)
    def criterion(self):
        for k in (1,2):
            l=3-k
            for ends,path in self.paths(self.c,0,k):
                d=self.switch(self.c,0,k,path)
                B=self.boundary(d)
                r=next(i for i in range(3) if B[:3].count(i)==2)
                pair={j for j in range(3) if B[j]==r}
                assert r in (0,k)
                E=list(self.paths(d,r,l))
                if not any(set(x)==pair for x,_ in E):
                    e,Q=next((x,Q) for x,Q in E if len(set(x)&pair)==1)
                    z=self.boundary(self.switch(d,r,l,Q))
                    assert len(set(z[:3]))==3 and z[3]==z[4]
                    return k,ends,r,e,z
        return None

if __name__=="__main__":
    for m in [2,4,6,8,10,12,16,24]:
        rng=random.Random(m)
        P=permutations(range(m+1)) if m<=4 else (rng.sample(range(m+1),m+1) for _ in range(200))
        count=0
        for p in P:
            assert bool(Exterior(m,p).search(2))==bool(FivePole(m,p).criterion()),p
            count+=1
        print("compressed comparisons",m,count)
    bad=[2,0,3,6,8,1,4,7,5]
    second=[2,0,4,6,8,1,3,7,5]
    for p in [bad,second]:
        g=Exterior(8,p)
        assert g.search(3) is None
        w=g.search(4)
        assert w is not None
        g.check_classes(w[1][1])
    g=Exterior(8,bad)
    c=g.initial(0)
    for a,b,k in [(0,1,0),(0,3,0),(0,2,1),(2,4,8)]:
        e=g.incid[g.internal+k][0]
        q=next(q for q in g.paths(c,a,b) if e in q)
        c=g.switch(c,a,b,q)
        assert g.valid(c)
    cs=g.classes(c)
    g.check_classes(cs)
    assert cs==[1,1,1,1,1,3,4,0,2,2,2]
    p=[6,4,8,5,1,0,3,2,7]
    assert FivePole(8,p).criterion() is None
    E=list(zip(p,p[1:]+p[:1]))+[(9,0),(9,7),(9,8),(1,2),(3,4),(5,6)]
    C=[2,1,2,1,4,2,1,4,1,1,2,4,2,4,4]
    assert all(sorted(c for e,c in zip(E,C) if v in e)==[1,2,4] for v in range(10))
    print("PASS depth-four witnesses and Tait-versus-depth-two separation")
