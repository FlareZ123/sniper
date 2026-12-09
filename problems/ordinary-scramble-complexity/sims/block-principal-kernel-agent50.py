"""Exact small-instance diagnostic for block factorization and bounded-kernel principals.
No external dependencies. Python >=3.10.
"""
from itertools import combinations, product
from functools import lru_cache
import random, math
from collections import Counter

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b

def masks(n,k):
    for t in combinations(range(n),k):
        yield sum(1<<i for i in t)

def comps(s,adj):
    while s:
        a=s&-s;s^=a;c=a;z=a
        while z:
            p=z&-z;z^=p
            t=adj[p.bit_length()-1]&s;s^=t;c|=t;z|=t
        yield c

@lru_cache(None)
def vc0(E):
    if not E:return 0
    a,b=E[0]
    return 1+min(vc0(tuple(e for e in E if a not in e)),vc0(tuple(e for e in E if b not in e)))

def cover(E,D,K):
    """Minimum further deletions: D fixed deleted, all other K vertices protected."""
    E=[(a,b) for a,b in E if not (D>>a&1 or D>>b&1)]
    if any(K>>a&1 and K>>b&1 for a,b in E):return math.inf
    f=0
    for a,b in E:
        if K>>a&1:f|=1<<b
        if K>>b&1:f|=1<<a
    return f.bit_count()+vc0(tuple(sorted(set(tuple(sorted(e)) for e in E if not any(f>>x&1 for x in e)))))

class Graph:
    def __init__(self,sizes,edges,weights,ports,r,h):
        self.sizes=sizes;self.edges=edges;self.weights=weights;self.r=r;self.h=h
        self.m=len(sizes);self.n=sum(sizes)
        self.Q=(1<<self.m)-1;self.V=(1<<self.n)-1
        self.bags=[];self.bm=[];p=0
        for s in sizes:
            B=list(range(p,p+s));self.bags.append(B)
            self.bm.append(sum(1<<i for i in B));p+=s
        self.ports=ports
        self.supports=[set((self.bags[a][u],self.bags[b][v]) for u,v in E) for (a,b),E in zip(edges,ports)]
        self.adj=[0]*self.n;self.qa=[0]*self.m
        def add(a,b,A):A[a]|=1<<b;A[b]|=1<<a
        for B in self.bags:
            for a,b in combinations(B,2):add(a,b,self.adj)
        for (a,b),E in zip(edges,self.supports):
            add(a,b,self.qa)
            for x,y in E:add(x,y,self.adj)
        self.cuts=[(s,self.cut(s)) for s in range(1,self.Q) if s&1]
        self.cheap=[s for s,c in self.cuts if c<r]
        self.targets=[self.expand(s) for s in self.cheap]
    def cut(self,s):
        return sum(w for (a,b),w in zip(self.edges,self.weights) if ((s>>a)^(s>>b))&1)
    def expand(self,s):return sum(self.bm[i] for i in bits(s))
    def distinct(self):
        return len({tuple(s>>i&1 for s in self.cheap) for i in range(self.m)})==self.m
    def direct(self,v=None,h=None):
        """For v=None, exhaustive orientation feasibility; else principal threshold."""
        h=self.h if h is None else h
        if h>self.n:return False
        if v is not None:
            targets=[self.expand(s if s>>v&1 else self.Q^s) for s in self.cheap]
            return all(any(all(c&t for t in targets) for c in comps(self.V^D,self.adj)) for D in masks(self.n,h-1))
        clauses=set()
        for D in masks(self.n,h-1):
            opts=[]
            for c in comps(self.V^D,self.adj):
                p=q=0
                for j,s in enumerate(self.targets):
                    if not c&s:q|=1<<j
                    elif not c&(self.V^s):p|=1<<j
                opts.append((p,q))
            clauses.add(tuple(sorted(set(opts))))
        clauses=list(clauses)
        @lru_cache(None)
        def dfs(p,q):
            best=None
            for opts in clauses:
                if any((a&~p)==(b&~q)==0 for a,b in opts):continue
                yes=[(a,b) for a,b in opts if not (a&q or b&p)]
                if not yes:return False
                if best is None or len(yes)<len(best):best=yes
                if len(best)==1:break
            if best is None:return True
            return any(dfs(p|a,q|b) for a,b in best)
        return dfs(0,0)
    def bad(self,v,C):
        return any(not C&(s if s>>v&1 else self.Q^s) for s in self.cheap)
    def direct_principal(self,v,h=None):
        h=self.h if h is None else h
        # Minimum hitting cost capped at h, via exact actual vertex deletions.
        for t in range(min(h,self.n+1)):
            for D in masks(self.n,t):
                if self.bm[v]&~D:continue
                cs=list(comps(self.V^D,self.adj))
                if all(self.bad(v,sum(1<<i for i,b in enumerate(self.bm) if b&c)) for c in cs):
                    return t
        return h
    def local(self,B):
        idx={a:i for i,a in enumerate(B)}
        e=[];w=[];p=[]
        for (a,b),W,P in zip(self.edges,self.weights,self.ports):
            if a in idx and b in idx:e.append((idx[a],idx[b]));w.append(W);p.append(P)
        return Graph([self.sizes[i] for i in B],e,w,p,self.r,self.h)

def factor(G,blocks,stats):
    H=G.h
    loc=[G.local(B) for B in blocks]
    assert all(L.distinct() for L in loc)
    pred=any(L.direct() for L in loc)
    stats["local_yes"]+=pred
    for v in range(G.m):
        S=G.sizes[v]
        for B,L in zip(blocks,loc):
            if v in B:
                S+=L.direct_principal(B.index(v))-G.sizes[v]
        S=min(H,S)
        T=G.direct_principal(v)
        assert S==T,("sum",v,S,T,G.sizes,G.edges)
        stats["principal_sums"]+=1
        pred|=S>=H
    assert G.direct()==pred,("factor",G.edges)
    stats["factor_cases"]+=1;stats["global_yes"]+=pred
    # Augmented oracle recovers the local principal hitting cost, but only
    # for a NO local block at the original threshold.
    for B,L in zip(blocks,loc):
        if L.direct() or L.n+H>16:continue
        v=B[0];j=0
        ss=L.sizes.copy();ss[j]+=H
        M=Graph(ss,L.edges,L.weights,L.ports,L.r,L.h)
        for s in (0,H-1,L.direct_principal(j)):
            assert M.direct(h=H+s)==(L.direct_principal(j)>=s)
            stats["augmentation_queries"]+=1

def principal_kernel(G,paths,v,stats):
    # v is an endpoint of at least one path. Endpoints are kernel vertices.
    h=G.h;r=G.r
    ends=sorted(set(x for P in paths for x in (P[0],P[-1])))
    assert v in ends
    ki={u:i for i,u in enumerate(ends)}
    K=sum(G.bm[u] for u in ends)
    lk={frozenset(e):i for i,e in enumerate(G.edges)}
    es=[[lk[frozenset((a,b))] for a,b in zip(P,P[1:])] for P in paths]
    assert sorted(e for E in es for e in E)==list(range(len(G.edges)))
    bad=lambda C:G.bad(v,C)
    def interval(P,a,b):return sum(1<<u for u in P[a:b+1])
    ans=h
    allfree=[u for u in bits(K&~G.bm[v])]
    for t in range(min(h-G.sizes[v],len(allfree)+1)):
        for Z in combinations(allfree,t):
            D=G.bm[v]+sum(1<<u for u in Z)
            if D.bit_count()>=ans:continue
            empty={u for u in ends if not G.bm[u]&~D}
            # Signature -> minimum additional cost and one representative
            dictionaries=[]
            for P,E in zip(paths,es):
                L=len(E);w=[G.weights[i] for i in E]
                # links numbered 1..L, bags 0..L.
                d={}
                if P[0] not in empty and P[-1] not in empty:
                    d[None]=(0,None)
                cost={}
                for a in range(1,L+1):
                    F=set()
                    for b in range(a,L+1):
                        F|=G.supports[E[b-1]]
                        cost[a,b]=cover(F,D,K)
                for f in range(1,L+1):
                    if P[0] in empty and f!=1:continue
                    dp={}
                    for b in range(f,L+1):
                        for a in range(f,b+1):
                            old=[0] if a==f else []
                            old += [z for (c,e),z in dp.items() if e<=a-2 and bad(interval(P,e,a-1))]
                            if old:dp[a,b]=min(old)+cost[a,b]
                    for l in range(f,L+1):
                        if P[-1] in empty and l!=L:continue
                        values=[z for (a,b),z in dp.items() if b==l]
                        q=min(values,default=math.inf)
                        if q>=h:continue
                        sig=(min(w[f-1:]),min(w[:l]))
                        if sig not in d or d[sig][0]>q:d[sig]=(q,(f,l))
                dictionaries.append(d)
            for choices in product(*(list(d.items()) for d in dictionaries)):
                total=D.bit_count()+sum(q[0] for _,q in choices)
                if total>=ans:continue
                stats["signature_patterns"]+=1
                adj=[0]*len(ends)
                for P,(sig,_) in zip(paths,choices):
                    if sig is None:
                        a,b=ki[P[0]],ki[P[-1]]
                        adj[a]|=1<<b;adj[b]|=1<<a
                ok=True
                for J in comps((1<<len(ends))-1,adj):
                    if J>>ki[v]&1:
                        assert J==1<<ki[v]
                        continue
                    # Build exact compressed quotient min-cut for J.
                    weights=[];C=0
                    for j in bits(J):C|=1<<ends[j]
                    for P,E,(sig,(_,fl)) in zip(paths,es,choices):
                        a,b=ki[P[0]],ki[P[-1]];x,y=J>>a&1,J>>b&1
                        if x and y:
                            weights.append(0)
                            if fl is None:C|=interval(P,0,len(E))
                            else:C|=interval(P,0,fl[0]-1)|interval(P,fl[1],len(E))
                        elif x:
                            weights.append(sig[0]);C|=interval(P,0,fl[0]-1)
                        elif y:
                            weights.append(sig[1]);C|=interval(P,fl[1],len(E))
                        else:weights.append(min(G.weights[i] for i in E))
                    cut=min((sum(w for P,w in zip(paths,weights) if ((S>>ki[P[0]])^(S>>ki[P[-1]]))&1)
                         for S in range(1<<len(ends)) if S>>ki[v]&1 and not S&J),default=math.inf)
                    assert (cut<r)==bad(C),("compressed cut",C,cut)
                    stats["compressed_cut_checks"]+=1
                    if cut>=r:ok=False;break
                if ok:ans=total
    assert ans==G.direct_principal(v),("kernel",ans,G.direct_principal(v),G.edges,v)
    stats["kernel_cases"]+=1
    stats["principal_at_threshold"]+=ans==h
    return ans

def make_graph(rng,edges,m,r,h,sizes=None):
    if sizes is None:sizes=[rng.choice([1,1,1,2]) for _ in range(m)]
    w=[rng.randint(1,min(3,r-1)) for _ in edges]
    ports=[]
    for (a,b),q in zip(edges,w):
        ports.append(list(set((rng.randrange(sizes[a]),rng.randrange(sizes[b])) for _ in range(q))))
    return Graph(sizes,edges,w,ports,r,h)

def random_blocks(rng):
    blocks=[];edges=[];m=1
    for _ in range(rng.randint(1,3)):
        s=rng.randint(2,min(5,9-m))
        root=rng.randrange(m);B=[root]+list(range(m,m+s-1));m+=s-1
        blocks.append(B)
        E=list(zip(B,B[1:]+B[:1])) if s>2 else [(B[0],B[1])]
        for a,b in combinations(B,2):
            if not any({a,b}=={x,y} for x,y in E) and rng.random()<0.45:E.append((a,b))
        edges+=E
        if m>=8:break
    r=rng.randint(3,6);h=rng.randint(r,r+1)
    return make_graph(rng,edges,m,r,h),blocks

def random_kernel(rng):
    # Theta, cycle, K4, or K2,3 (possibly subdivided).
    b,E=rng.choice([(2,[(0,1)]*3),(2,[(0,1)]*2),(4,list(combinations(range(4),2))),
                    (3,[(0,1),(1,2),(2,0)])])
    m=b;paths=[];edges=[]
    for a,c in E:
        L=rng.randint(1,3)
        if any(set((a,c))==set(e) for e in edges):L=max(L,2)
        if m+L-1>9:L=1 if not any(set((a,c))==set(e) for e in edges) else 2
        P=[a]+list(range(m,m+L-1))+[c];m+=L-1
        paths.append(P);edges+=list(zip(P,P[1:]))
    r=rng.randint(3,6);h=rng.randint(r,r+1)
    return make_graph(rng,edges,m,r,h),paths

def run(seed=50251):
    rng=random.Random(seed);stats=Counter()
    for _ in range(120):
        G,B=random_blocks(rng)
        if G.distinct():factor(G,B,stats)
    for _ in range(180):
        G,P=random_kernel(rng)
        if not G.distinct():continue
        v=rng.choice(sorted({x for p in P for x in (p[0],p[-1])}))
        principal_kernel(G,P,v,stats)
    # Principal-only high-degree example: three attached cycles at a
    # singleton bag, each with weights 2,1,1,2; h=r=4.
    B=[[0,1,2,3],[0,4,5,6],[0,7,8,9]]
    E=[e for b in B for e in zip(b,b[1:]+b[:1])]
    G=Graph([1]*10,E,[2,1,1,2]*3,[[(0,0)]]*12,4,4)
    factor(G,B,stats);assert G.direct() and G.direct_principal(0)==4
    for b in B:
        L=G.local(b);assert not L.direct()
        principal_kernel(L,[[0,1,2],[0,3,2]],0,stats)
    # Deliberately nontrivial principal examples with many path components.
    P=[[0,2,3,1],[0,4,5,1],[0,6,7,1]]
    E=[e for p in P for e in zip(p,p[1:])]
    for _ in range(40):
        sizes=[rng.choice([1,1,2]) for _ in range(8)]
        w=[2,1,2]*3
        ports=[list(set((rng.randrange(sizes[a]),rng.randrange(sizes[b])) for _ in range(q))) for (a,b),q in zip(E,w)]
        G=Graph(sizes,E,w,ports,4,rng.randint(4,5))
        assert G.distinct()
        principal_kernel(G,P,rng.choice([0,1]),stats)
    # A local-YES control with a disjoint-port ring and an attached bridge.
    B=[[0,1,2,3,4],[0,5]]
    E=[(i,(i+1)%5) for i in range(5)]+[(0,5)]
    G=Graph([2]*5+[1],E,[1]*6,[[(1,0)]]*6,3,3)
    assert G.local(B[0]).direct()
    factor(G,B,stats)
    print(dict(stats));print("PASS")
if __name__=="__main__":run()
