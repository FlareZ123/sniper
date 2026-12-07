"""Deterministic structural and quotient-coefficient diagnostics for A72.
Requires Python 3; optional --mincut uses NetworkX on small instances.
No computation is a hypothesis of the analytic theorem.
"""
from collections import defaultdict
from itertools import combinations
import random
import sys


class Graph:
    def __init__(self, s):
        self.s = s
        self.side = []
        self.orbit = []
        self.rot = []
        self.adj = []
        self.orbits = []
        self.ports = []

    def group(self, side, n):
        assert n in (1, self.s)
        q = len(self.orbits)
        vs = list(range(len(self.side), len(self.side)+n))
        self.orbits.append(vs)
        for i,v in enumerate(vs):
            self.side.append(side); self.orbit.append(q)
            self.rot.append(vs[(i+1)%n]); self.adj.append(set())
        return vs

    def edge(self, u, v):
        assert self.side[u] != self.side[v] and v not in self.adj[u]
        self.adj[u].add(v); self.adj[v].add(u)

    def remove(self, u, v):
        self.adj[u].remove(v); self.adj[v].remove(u)

    def shifts(self, a, b, k):
        s = self.s
        assert len(a) == len(b) == s and 1 <= k <= s
        for i in range(s):
            for d in range(k):
                self.edge(a[i], b[(i+d)%s])

    def fixed_leaves(self, a, n):
        for _ in range(n):
            v = self.group(1,1)[0]
            for u in a: self.edge(u,v)

    def pure(self, D, defect=0, fixed=False):
        a = self.group(0,self.s)
        d = D-defect
        # Defective block needs a fixed vertex. Ordinary blocks have two ports.
        k = 1 if fixed else d//self.s
        ps=[]
        for _ in range(k):
            b=self.group(1,self.s); self.shifts(a,b,self.s); ps.append((a,b))
        self.fixed_leaves(a,d-k*self.s)
        return ps

    def special(self, D, a, p):
        """One fixed X of local degree s*a; forced theta, pendant port."""
        s=self.s; m,r=divmod(D,s)
        assert 1 <= a <= m and p>=3
        f=self.group(0,1)[0]
        aa=[self.group(0,s) for _ in range(p)]
        for i in range(p-1):
            b=self.group(1,s); self.shifts(aa[i],b,1); self.shifts(aa[i+1],b,s-1)
        port=None
        for i,A in enumerate(aa):
            z=a-1 if i==0 else (1 if i==p-1 else 0)
            for k in range(m-1):
                b=self.group(1,s); self.shifts(A,b,s-1 if k<z else s)
                if k<z:
                    for v in b: self.edge(f,v)
                elif i==0 and port is None:
                    port=(A,b)
            leaves=(s+a-2 if i==0 else (2 if i==p-1 else 0))+r
            if i==0 and port is None:
                assert leaves>=s
                b=self.group(1,s); self.shifts(A,b,s); port=(A,b); leaves-=s
            self.fixed_leaves(A,leaves)
        assert port is not None
        return f,port

    def ring(self, ports):
        assert len(ports)>=2
        for a,b in ports:
            for i in range(self.s): self.remove(a[i],b[i])
        for i,(a,b) in enumerate(ports):
            A=ports[(i+1)%len(ports)][0]
            for k in range(self.s): self.edge(A[k],b[k])

    def core(self, fixed, deg):
        s=self.s; total=sum(deg); assert total%s==0
        R=total//s
        if not R:
            assert not any(deg); return
        assert max(deg)<=R
        yy=[self.group(1,1)[0] for _ in range(R)]
        pos=0
        for f,d in zip(fixed,deg):
            for _ in range(d):
                self.edge(f,yy[pos%R]); pos+=1
        assert pos==R*s and all(len(self.adj[y])==s for y in yy)

    def quotient(self):
        return len(self.orbits),sorted({tuple(sorted((self.orbit[u],self.orbit[v]))) for u,N in enumerate(self.adj) for v in N if u<v})

    def check(self, x, y, D, delta):
        assert self.side.count(0)==x and self.side.count(1)==y
        assert sum(D-len(self.adj[v]) for v,t in enumerate(self.side) if t==0)==delta
        assert all(self.s<=len(self.adj[v])<=D if t==0 else len(self.adj[v])==self.s for v,t in enumerate(self.side))
        assert any(len(q)==1 for q in self.orbits)
        for u,N in enumerate(self.adj):
            assert {self.rot[v] for v in N}==self.adj[self.rot[u]]
        return self.quotient()

    def connected_after(self, cut):
        cut=set(cut); v=next(v for v in range(len(self.side)) if v not in cut)
        seen={v}; todo=[v]
        while todo:
            for w in self.adj[todo.pop()]:
                if w not in seen and w not in cut: seen.add(w);todo.append(w)
        return len(seen)+len(cut)==len(self.side)


def extras(p,u):
    if u==0: return []
    if (2*u+1)%p: return [u]
    a=2 if p==3 else 1
    assert u>a and (2*a+1)%p and (2*(u-a)+1)%p
    return [a,u-a]


def make(p,s,D,x,delta):
    """Construct the full graph for a feasible total capacity slack delta."""
    m,r=divmod(D,s); n=x%s
    assert m>=2 and 0<=delta<D-s and (D*x-delta)%s==0
    y=(D*x-delta)//s
    G=Graph(s)
    if n==0:
        t=x//s; assert t>=5
        defect=G.pure(D,delta//s,True)
        pp=[defect]+[G.pure(D) for _ in range(t-1)]
        if (2*t-1)%p:
            G.ring([P[0] for P in pp])
        else:
            a=3 if p==3 else 2
            # pp[-1] is the common pure block; ring sizes a and t+1-a.
            G.ring([P[0] for P in pp[:a-1]]+[pp[-1][0]])
            G.ring([P[0] for P in pp[a-1:-1]]+[pp[-1][1]])
        return G,y,"divisible"
    if delta>=r*n:
        N=n; deficit=(delta-r*n)//s
        assert 0<=deficit<=N*(m-1)
        aa=[]
        for i in range(N):
            d=min(m-1,deficit); aa.append(m-d); deficit-=d
        assert deficit==0
        bb=[0]*N; case="easy"
    else:
        N=n+s; aa=[m]*N; deficit=delta; bb=[]
        for i in range(N):
            d=min(r,deficit); bb.append(r-d); deficit-=d
        assert deficit==0 and sum(bb)%s==0 and sum(bb)//s>r
        case="hard"
    size=N*(s*(2*p-1)+1)
    assert x>=size+4*s and (x-size)%s==0
    fixed=[]; ring=[]; centers=[]
    for a in aa:
        f,port=G.special(D,a,p); fixed.append(f); ring.append(port)
        for _ in range(p-1):
            ps=G.pure(D); ring.append(ps[0]); centers.append(ps[1])
    G.core(fixed,bb)
    G.ring(ring)
    u=(x-size)//s
    for z,center in zip(extras(p,u),centers):
        G.ring([center]+[G.pure(D)[0] for _ in range(z)])
    return G,y,case


def connected_sum_mod(n, ed, p):
    """Independent weighted connected-spanning-set reduction. Each edge
    carries (absent,included) weights. Parallel, series and forced-edge
    reductions; generic deletion/contraction fallback for small cores."""
    def rec(V, E):
        factor=1
        while True:
            if not factor:return 0
            # Canonicalize parallel edges and remove loops.
            M={}
            for u,v,a,b in E:
                a%=p;b%=p
                if u==v: factor=factor*(a+b)%p;continue
                if u>v:u,v=v,u
                if (u,v) in M:
                    c,d=M[u,v]; M[u,v]=(a*c%p,(a*d+b*c+b*d)%p)
                else:M[u,v]=(a,b)
            E=[]
            for (u,v),(a,b) in M.items():
                if not b: factor=factor*a%p
                else:E.append((u,v,a,b))
            if not factor:return 0
            if len(V)==1:return factor
            adj=defaultdict(list)
            for i,(u,v,a,b) in enumerate(E):adj[u].append(i);adj[v].append(i)
            if any(not adj[u] for u in V):return 0
            # Forced edge contracts, or a pendant edge must be included.
            hit=next((i for i,(u,v,a,b) in enumerate(E) if not a or len(adj[u])==1 or len(adj[v])==1),None)
            if hit is not None:
                u,v,a,b=E.pop(hit);factor=factor*b%p;V=V-{v}
                E=[(u if i==v else i,u if j==v else j,c,d) for i,j,c,d in E];continue
            v=next((v for v in V if len(adj[v])==2),None)
            if v is not None:
                i,j=adj[v];u,w,a,b=E[i];z,h,c,d=E[j]
                u=u if u!=v else w;z=z if z!=v else h
                E=[e for k,e in enumerate(E) if k not in (i,j)]+[(u,z,(a*d+b*c)%p,b*d%p)];V=V-{v};continue
            # Remaining irreducible core; small literal checks only.
            u,v,a,b=E.pop();assert len(V)<=18,(len(V),len(E))
            z=rec(V,E[:]);F=[(u if i==v else i,u if j==v else j,c,d) for i,j,c,d in E]
            return factor*(a*z+b*rec(V-{v},F))%p
    return rec(set(range(n)),[(u,v,1,-1) for u,v in ed])


def literal(n,E):
    total=0
    for mask in range(1<<len(E)):
        par=list(range(n))
        def root(i):
            while par[i]!=i:i=par[i]
            return i
        for i,(u,v) in enumerate(E):
            if mask>>i&1:par[root(u)]=root(v)
        if len({root(v) for v in range(n)})==1:total+=(-1)**mask.bit_count()
    return total


def main():
    rng=random.Random(72); small=0;counts=defaultdict(int);cuts=0;maxn=0;mincuts=0
    for n in range(2,7):
        edges=list(combinations(range(n),2))
        for _ in range(60):
            E=[e for e in edges if rng.randrange(2)]
            v=literal(n,E)
            for p in (3,5,7): assert connected_sum_mod(n,E,p)==v%p
            small+=1
    cases=[]
    # Exercise every slack in small degree caps and all residue classes.
    for p,s in [(3,3),(5,5),(3,9),(7,7)]:
        for D in range(2*s,2*s+min(s,4)):
            for n in range(s):
                for delta in range((D*n)%s,D-s,s):
                    if n:
                        N=n if delta>=(D%s)*n else n+s
                        size=N*(s*(2*p-1)+1)
                        u=4+((D+delta+n)%p)
                        x=size+s*u
                    else:x=s*(5+(D+delta)%p)
                    cases.append((p,s,D,x,delta))
    # Add a few larger m, power and prime cases.
    for p,s,D,n in [(3,3,14,2),(5,5,27,4),(3,9,26,8),(3,27,80,2),(11,11,30,3)]:
        delta=(D*n)%s;N=n if delta>=(D%s)*n else n+s
        cases.append((p,s,D,N*(s*(2*p-1)+1)+4*s,delta))
    for p,s,D,x,delta in cases:
        G,y,case=make(p,s,D,x,delta);n,E=G.check(x,y,D,delta)
        assert connected_sum_mod(n,E,p)!=0,(p,s,D,x,delta,case)
        counts[case]+=1;maxn=max(maxn,len(G.side))
        for _ in range(5):
            S=rng.sample(range(len(G.side)),s-1)
            assert G.connected_after(S);cuts+=1
        if '--mincut' in sys.argv and len(G.side)<100 and mincuts<15:
            import networkx as nx
            g=nx.Graph();g.add_nodes_from(range(len(G.side)));g.add_edges_from((u,v) for u,N in enumerate(G.adj) for v in N if u<v)
            assert nx.node_connectivity(g)==s;mincuts+=1
    print('PASS literal quotient checks',small,'assemblies',dict(counts),'seeded cuts',cuts,'exact mincuts',mincuts,'max order',maxn)

if __name__=='__main__':main()
