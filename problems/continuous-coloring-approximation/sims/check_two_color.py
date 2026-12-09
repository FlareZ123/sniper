#!/usr/bin/env python3
"""Independent exact-integer replay of the fixed-two reduction.
No external graph or numerical libraries. Edges have length 48.
The finite diagnostics corroborate the analytic all-instance proof;
 they are not an exhaustive decision algorithm for arbitrary covers.
"""
from collections import defaultdict, deque, Counter
from itertools import product, combinations
from random import Random

R, L = 24, 48

def value(lit, assignment):
    v, neg = lit
    return assignment[v] ^ neg


def exact2(clause, assignment):
    return sum(value(lit, assignment) for lit in clause) == 2


def convert3(clauses, assignment):
    """Produce explicit exact-2-of-4 instance and witness from 3-SAT witness."""
    a = dict(assignment)
    fresh = max(a, default=-1) + 1
    f = fresh
    fresh += 1
    a[f] = 0
    out = []
    for c in clauses:
        assert len(c) == 3 and any(value(lit, a) for lit in c)
        z = fresh
        fresh += 1
        v0, v1, v2 = [value(lit, a) for lit in c]
        a[z] = next(t for t in (0, 1) if 0 < v0+v1+t < 3 and 0 < 1-t+v2 < 3)
        for p in ([c[0],c[1],(z,0)],[(z,1),c[2],(f,0)]):
            d = fresh
            fresh += 1
            a[d] = 2 - sum(value(lit,a) for lit in p)
            assert a[d] in (0,1)
            out.append(p+[(d,0)])
    return out, a


def split_occurrences(clauses, assignment):
    """Fresh variable per occurrence; join consecutive copies by equality."""
    out, a, copies = [], {}, defaultdict(list)
    for c in clauses:
        nc = []
        for x, neg in c:
            y = len(a)
            a[y] = assignment[x]
            copies[x].append(y)
            nc.append((y,neg))
        out.append(nc)
    for xs in copies.values():
        for x,y in zip(xs,xs[1:]):
            z = len(a)
            a[z] = 0
            out.append([(x,0),(y,1),(z,0),(z,1)])
    occ = Counter(l for c in out for l in c)
    assert max(occ.values(), default=0) <= 2
    total = Counter(x for c in out for x,_ in c)
    assert max(total.values(), default=0) <= 3
    assert all(exact2(c,a) for c in out)
    return out,a


class Graph:
    def __init__(self):
        self.adj = []
        self.edges = set()
    def vertices(self,k):
        s=len(self.adj)
        self.adj.extend(set() for _ in range(k))
        return list(range(s,s+k))
    def edge(self,u,v):
        assert u!=v
        e=tuple(sorted((u,v)))
        assert e not in self.edges
        self.edges.add(e)
        self.adj[u].add(v)
        self.adj[v].add(u)
    def components(self):
        todo=set(range(len(self.adj)))
        out=[]
        while todo:
            u=min(todo); todo.remove(u); comp={u}; q=[u]
            for v in q:
                for w in self.adj[v] & todo:
                    todo.remove(w); comp.add(w); q.append(w)
            out.append(comp)
        return out
    def distances(self):
        all_d=[]
        for s in range(len(self.adj)):
            d=[-1]*len(self.adj); d[s]=0; q=[s]
            for u in q:
                for v in self.adj[u]:
                    if d[v]<0:
                        d[v]=d[u]+1; q.append(v)
            assert min(d)>=0
            all_d.append([L*x for x in d])
        return all_d


def clause_arcs(ports, vals):
    a,b=[v for v,t in zip(ports,vals) if t==0]
    c,d=[v for v,t in zip(ports,vals) if t==1]
    return [(0,a,c,1),(0,b,d,1),(0,d,c,3),
            (1,c,b,1),(1,d,a,1),(1,b,a,3)]


def build(clauses, assignment, connect=True):
    g=Graph(); sides={}; var_of={}; used=defaultdict(int); attach=[]; ports=[]
    for x in assignment:
        p,q=g.vertices(4),g.vertices(4)
        sides[x]=(p,q)
        for neg,vs in enumerate((p,q)):
            for v in vs: var_of[v]=(x,neg)
        for u,v in product(p,q):g.edge(u,v)
    for c in clauses:
        vs=g.vertices(4); ports.append(vs)
        for u,v in combinations(vs,2):g.edge(u,v)
        for v,(x,neg) in zip(vs,c):
            u=used[x,neg]; used[x,neg]+=2
            assert u<=2
            for w in sides[x][neg][u:u+2]:g.edge(w,v);attach.append((w,v,(x,neg)))
    comps=g.components(); a=dict(assignment)
    if connect and len(comps)>1:
        spare=[]
        for comp in comps:
            x=next(x for x,ss in sides.items() if ss[0][0] in comp)
            ss=sides[x]
            avail=ss[0][used[x,0]:]+ss[1][used[x,1]:]
            assert len(avail)>=2
            spare.append(avail[:2])
        for j in range(len(comps)-1):
            u,v=spare[j][1],spare[j+1][0]
            # Independently complement all truth values in the next component.
            if value(var_of[u],a)==value(var_of[v],a):
                for x,ss in sides.items():
                    if ss[0][0] in comps[j+1]:a[x]^=1
            assert value(var_of[u],a)!=value(var_of[v],a)
            g.edge(u,v)
    assert len(g.components())==1
    assert max(map(len,g.adj))<=5
    assert all(exact2(c,a) for c in clauses)
    centers=[(value(lit,a),v,v,0) for v,lit in var_of.items()]
    for c,vs in zip(clauses,ports):centers.extend(clause_arcs(vs,[value(lit,a) for lit in c]))
    for w,v,lit in attach: centers.append((1-value(lit,a),w,v,2))
    return g,centers,len(comps)


def endpoints(center):
    _,u,v,t=center
    return [(u,t)] if u==v else [(u,t),(v,L-t)]


def certify(g,centers):
    """Compute shortest distances in actual metric graph, not in gadget trees.
    Interior centers same edge use direct route in addition to endpoint paths.
    Every edge's entire continuum certified by exact interval merging.
    """
    d=g.distances(); n=len(d); nearest=[10**9]*n; onedge=defaultdict(list)
    for p in centers:
        _,u,v,t=p
        assert u==v or tuple(sorted((u,v))) in g.edges
        assert (u==v and t==0) or (u!=v and 0<t<L)
        if u!=v:
            e=tuple(sorted((u,v))); onedge[e].append(t if u<v else L-t)
        ep=endpoints(p)
        for w in range(n):nearest[w]=min(nearest[w], min(off+d[z][w] for z,off in ep))
    assert max(nearest)<=R
    samepairs=0; margin=10**9
    for p,q in combinations(centers,2):
        if p[0]!=q[0]:continue
        samepairs+=1
        dist=min(a+d[u][v]+b for u,a in endpoints(p) for v,b in endpoints(q))
        if p[1]!=p[2] and set(p[1:3])==set(q[1:3]):
            t=q[3] if p[1:3]==q[1:3] else L-q[3]
            dist=min(dist,abs(p[3]-t))
        assert dist>L,(p,q,dist)
        margin=min(margin,dist-L)
    for u,v in g.edges:
        intervals=[(0,max(0,R-nearest[u])),(L-max(0,R-nearest[v]),L)]
        intervals.extend((max(0,t-R),min(L,t+R)) for t in onedge[u,v])
        end=0
        for lo,hi in sorted(intervals):
            assert lo<=end,(u,v,lo,end)
            end=max(end,hi)
        assert end==L
    return n,len(g.edges),len(centers),samepairs,margin


def check_logic():
    for a,b,c,d in product((0,1),repeat=4):
        assert (0<a+b+c+d<4)==any(0<a+b+z<3 and 0<1-z+c+d<3 for z in (0,1))
        assert (0<a+b+c<3)==any(a+b+c+z==2 for z in (0,1))
        assert (a+(1-b)+c+(1-c)==2)==(a==b)
    # K4 and K4,4 cardinal constraints, independent finite replay.
    for k,m,s in product(range(3),range(5),range(7)):
        if k<=m and 6-k*(k-1)//2<=s<=6-m:assert (k,m,s)==(0,0,6)
    for x,y in product(range(5),repeat=2):
        if 16-x*y<=14 and (y<2 or x>=3) and (x<2 or y>=3):assert x>=3 and y>=3


def main():
    check_logic(); rng=Random(77); data=[]; disconnected=0
    # All six port arrangements in a single clause, with four disjoint variables.
    for ones in combinations(range(4),2):
        a={i:int(i in ones) for i in range(4)}; cs=[[(i,0) for i in range(4)]]
        g,p,k=build(cs,a);data.append(certify(g,p));disconnected+=k-1
    # Explicit repeat-variable clauses, plus disconnected components to exercise
    # spare endpoint bridges and palette complementation.
    a={0:1,1:0,2:0,3:1}; cs=[[(0,0),(0,1),(1,0),(1,1)],[(2,0),(2,1),(3,0),(3,1)]]
    cs,a=split_occurrences(cs,a);g,p,k=build(cs,a);data.append(certify(g,p));disconnected+=k-1
    for j in range(24):
        a={i:rng.randrange(2) for i in range(3+j%3)}; cs=[]
        for _ in range(1+j%4):
            c=[(rng.randrange(len(a)),rng.randrange(2)) for _ in range(3)]
            if not any(value(l,a) for l in c):c[0]=(c[0][0],1-c[0][1])
            cs.append(c)
        es,b=convert3(cs,a);es,b=split_occurrences(es,b)
        g,p,k=build(es,b);data.append(certify(g,p));disconnected+=k-1
    print('PASS: logic and capacity tables; all six K4 markings; 1 disjoint repeat-literal test; 24 converted/split 3-SAT witnesses')
    print('Graphs:',len(data),'total vertices:',sum(x[0] for x in data),'total edges:',sum(x[1] for x in data),'total centers:',sum(x[2] for x in data))
    print('Same-color pairs tested:',sum(x[3] for x in data),'minimum separation margin:',min(x[4] for x in data),'/ 48; component bridges:',disconnected)
    print('Every edge interval covered exactly; all vertices covered; maximum degree <= 5; all connected.')

if __name__=='__main__':main()
