#!/usr/bin/env python3
"""Exact compressed (doubly) resolving-set verifier for integer subdivisions.

Vertex encoding: branch b is ('v', b, 0), thread point is ('e', e, t)
with 0<t<L_e. Kernel edges may be parallel or loops (loops need length >=3).
No iteration over thread length in compressed_verify().
"""
from dataclasses import dataclass
from itertools import combinations
from math import inf
import random


def V(b): return ('v', b, 0)
def E(e,t): return ('e', e, t)


@dataclass(frozen=True)
class Segment:
    kind: str
    index: int
    lo: int
    hi: int
    slope: tuple
    intercept: tuple

    def point(self,t):
        return (self.kind,self.index,t)

    def code(self,t):
        return tuple(a*t+b for a,b in zip(self.slope,self.intercept))


class Kernel:
    def __init__(self,n,edges):
        assert n>=1
        self.n=n; self.edges=tuple(tuple(e) for e in edges)
        D=[[inf]*n for _ in range(n)]
        for i in range(n):D[i][i]=0
        for u,v,L in self.edges:
            assert 0<=u<n and 0<=v<n and isinstance(L,int) and L>=1 and (u!=v or L>=3)
            D[u][v]=D[v][u]=min(D[u][v],L)
        for k in range(n):
            for i in range(n):
                for j in range(n):D[i][j]=min(D[i][j],D[i][k]+D[k][j])
        assert all(x<inf for row in D for x in row)
        self.D=D

    def check_point(self,p):
        k,i,t=p
        assert (k=='v' and 0<=i<self.n and t==0) or (k=='e' and 0<=i<len(self.edges) and 0<t<self.edges[i][2])

    def distances_to_branches(self,p):
        self.check_point(p)
        k,i,t=p
        if k=='v': return self.D[i][:]
        u,v,L=self.edges[i]
        return [min(t+self.D[u][w],L-t+self.D[v][w]) for w in range(self.n)]

    def dist(self,p,q):
        self.check_point(p);self.check_point(q)
        k,i,t=p
        D=self.distances_to_branches(q)
        if k=='v':return D[i]
        u,v,L=self.edges[i]
        d=min(t+D[u],L-t+D[v])
        if q[0]=='e' and q[1]==i:d=min(d,abs(t-q[2]))
        return d

    def segments(self,marks,doubly=True):
        marks=tuple(marks); assert marks and len(set(marks))==len(marks)
        ds=[self.distances_to_branches(s) for s in marks]
        def normalize(a,b):
            if doubly:return tuple(x-a[0] for x in a[1:]),tuple(x-b[0] for x in b[1:])
            return tuple(a),tuple(b)
        result=[]
        for v in range(self.n):
            a,b=normalize([0]*len(marks),[d[v] for d in ds])
            result.append(Segment('v',v,0,0,a,b))
        for e,(u,v,L) in enumerate(self.edges):
            if L<=1:continue
            # On every base interval, each distance is the minimum of <=3 lines.
            # Add the potential direct-absolute-value slope changes first.
            base={1,L}
            for p in marks:
                if p[0]=='e' and p[1]==e:
                    base.add(p[2]);base.add(p[2]+1)
            base=sorted(x for x in base if 1<=x<=L)
            for left,end in zip(base,base[1:]):
                right=end-1
                if left>right:continue
                lines=[];cuts={left,end}
                for p,d in zip(marks,ds):
                    opts=[(1,d[u]),(-1,L+d[v])]
                    if p[0]=='e' and p[1]==e:
                        t=p[2]
                        assert right<=t or left>=t
                        opts.append((-1,t) if right<=t else (1,-t))
                    lines.append(opts)
                    for (a,b),(c,d1) in combinations(opts,2):
                        if a==c:continue
                        # floor of the real intersection, exact even for negative values
                        t=(d1-b)//(a-c)
                        for k in [t,t+1]:
                            if left<k<end:cuts.add(k)
                cuts=sorted(cuts)
                for lo,hi1 in zip(cuts,cuts[1:]):
                    hi=hi1-1
                    # Tie at lo: choose minimum at hi too, so boundary singleton safe.
                    opts=[min(o,key=lambda ab:(ab[0]*lo+ab[1],ab[0]*hi+ab[1])) for o in lines]
                    a,b=normalize([x[0] for x in opts],[x[1] for x in opts])
                    result.append(Segment('e',e,lo,hi,a,b))
        return result


def intersection(P,Q):
    """Integer solutions to P.code(t)=Q.code(u), or None. Distinct segments."""
    equations=[]
    for a,b,c,d in zip(P.slope,Q.slope,P.intercept,Q.intercept):
        A,B,C=a,-b,d-c
        if A==B==0:
            if C:return None
        else:equations.append((A,B,C))
    if not equations:return P.lo,Q.lo
    a,b,c=equations[0]
    for d,e,f in equations[1:]:
        det=a*e-b*d
        if det:
            tn=c*e-b*f;un=a*f-c*d
            if tn%det or un%det:return None
            t,u=tn//det,un//det
            if not (P.lo<=t<=P.hi and Q.lo<=u<=Q.hi):return None
            return (t,u) if all(A*t+B*u==C for A,B,C in equations) else None
        if a*f!=d*c or b*f!=e*c:return None
    # Rank 1. In either ordinary or normalized codes, the nonzero
    # slope magnitudes on both sides are identical (1 or 2).
    if b==0:
        if c%a:return None
        t=c//a
        return (t,Q.lo) if P.lo<=t<=P.hi else None
    if a==0:
        if c%b:return None
        u=c//b
        return (P.lo,u) if Q.lo<=u<=Q.hi else None
    assert abs(a)==abs(b)
    if c%b:return None
    # u = offset + sign*t
    offset=c//b;sign=-a//b
    lo=max(P.lo,Q.lo-offset if sign==1 else offset-Q.hi)
    hi=min(P.hi,Q.hi-offset if sign==1 else offset-Q.lo)
    return (lo,offset+sign*lo) if lo<=hi else None


def compressed_verify(K,marks,doubly=True):
    """Return None if resolved, else an exact colliding pair."""
    seg=K.segments(marks,doubly)
    for p in seg:
        if p.lo<p.hi and not any(p.slope):return p.point(p.lo),p.point(p.lo+1)
    for p,q in combinations(seg,2):
        z=intersection(p,q)
        if z is not None:return p.point(z[0]),q.point(z[1])
    return None


def expand(K):
    import networkx as nx
    G=nx.Graph();G.add_nodes_from(V(v) for v in range(K.n))
    for i,(u,v,L) in enumerate(K.edges):
        p=[V(u)]+[E(i,t) for t in range(1,L)]+[V(v)]
        assert not any(G.has_edge(x,y) for x,y in zip(p,p[1:]))
        G.add_edges_from(zip(p,p[1:]))
    return G


def test():
    import networkx as nx
    rng=random.Random(12120261214);cases=0;verts=0;coll=0;huge=0
    graphs=[g for g in nx.graph_atlas_g() if len(g)>=3 and nx.is_biconnected(g)]
    graphs += [nx.random_regular_graph(3,10,seed=i) for i in range(100)]
    graphs += [nx.path_graph(i) for i in range(2,8)]
    for G in graphs:
        for _ in range(3):
            edges=[(u,v,rng.randrange(1,9)) for u,v in G.edges]
            # Add a parallel thread in one quarter of cases, without parallel unit edges.
            if rng.randrange(4)==0:
                u,v,L=rng.choice(edges);edges.append((u,v,rng.randrange(2,8)))
            if rng.randrange(4)==0:
                v=rng.randrange(len(G));edges.append((v,v,rng.randrange(3,10)))
            K=Kernel(len(G),edges);H=expand(K)
            D=dict(nx.all_pairs_shortest_path_length(H));nodes=list(H)
            marks=rng.sample(nodes,rng.randrange(1,min(9,len(nodes))+1))
            for db in [False,True]:
                z=compressed_verify(K,marks,db);seen={};real=None
                def code(v):
                    a=[D[v][s] for s in marks]
                    return tuple(x-a[0] for x in a[1:]) if db else tuple(a)
                for v in H:
                    a=code(v)
                    if a in seen:real=(seen[a],v);break
                    seen[a]=v
                assert (z is None)==(real is None),(edges,marks,db,z,real)
                if z is not None:
                    assert z[0]!=z[1] and code(z[0])==code(z[1]);coll+=1
                # Check every compressed coordinate at every vertex for this small instance.
                pts={}
                for p in K.segments(marks,db):
                    for t in range(p.lo,p.hi+1):
                        v=p.point(t);assert v not in pts
                        pts[v]=p.code(t);assert pts[v]==code(v),(edges,marks,v,pts[v],code(v))
                assert set(pts)==set(H)
                cases+=1;verts+=len(H)
    # 100-digit thread lengths: check all returned witnesses directly.
    for _ in range(500):
        G=rng.choice(graphs);edges=[(u,v,10**100+rng.randrange(10**5)) for u,v in G.edges]
        K=Kernel(len(G),edges);marks=[V(v) for v in rng.sample(list(G),rng.randrange(1,len(G)+1))]
        if rng.randrange(2):
            i=rng.randrange(len(edges));marks.append(E(i,edges[i][2]//2))
        z=compressed_verify(K,marks,True)
        if z is not None:
            x,y=z;assert x!=y and len(set(K.dist(x,s)-K.dist(y,s) for s in marks))==1
        huge+=1
    print('compressed tests',cases,'vertex-code checks',verts,'collisions',coll,'100-digit kernels',huge)


if __name__=='__main__':test()
