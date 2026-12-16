#!/usr/bin/env python3
"""Exact witnesses and supplementary SCC/tight-set checks for Agent 107.
Run with Python >=3.10; only standard-library dependencies.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random
from math import gcd


def rank(a):
    a = [list(map(Q, row)) for row in a]
    if not a:
        return 0
    m, n = len(a), len(a[0])
    r = 0
    for j in range(n):
        p = next((i for i in range(r, m) if a[i][j]), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        v = a[r][j]
        a[r] = [x / v for x in a[r]]
        for i in range(r+1, m):
            v = a[i][j]
            if v:
                a[i] = [x-v*y for x,y in zip(a[i], a[r])]
        r += 1
        if r == m:
            break
    return r


def det(a):
    a = [list(map(Q, row)) for row in a]
    n = len(a)
    ans = Q(1)
    for j in range(n):
        p = next((i for i in range(j, n) if a[i][j]), None)
        if p is None:
            return Q(0)
        if p != j:
            a[p], a[j] = a[j], a[p]
            ans = -ans
        v = a[j][j]
        ans *= v
        for i in range(j+1, n):
            w = a[i][j] / v
            if w:
                for k in range(j, n):
                    a[i][k] -= w*a[j][k]
    return ans


def k33(j):
    return [(6*j+i,6*j+k) for i in range(3) for k in range(3,6)]


def leaf_graph(k=5, stressed=1, M=1000):
    edges = [e for j in range(k+1) for e in k33(j)]
    cutsets = [[(i,6*j+2*i) for i in range(3)] for j in range(1,k+1)]
    edges += [e for C in cutsets for e in C]
    p = [(t,M*t*t+int(t%6==5 and t//6!=stressed)) for t in range(6*(k+1))]
    return p,edges,cutsets


def bracket(p,i,j,k):
    a,b,c=p[i],p[j],p[k]
    return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])


def wrench(p,i,j):
    x,y=p[i]; u,v=p[j]
    dx,dy=u-x,v-y
    return [dx,dy,x*dy-y*dx]


def rigidity(p,edges):
    rows=[]
    for i,j in edges:
        row=[0]*(2*len(p))
        for c in range(2):
            row[2*i+c]=p[i][c]-p[j][c]
            row[2*j+c]=-row[2*i+c]
        rows.append(row)
    return rows


def stress_balance(p,edges,s):
    f=[[Q(0),Q(0)] for _ in p]
    for (i,j),w in zip(edges,s):
        for c in range(2):
            v=w*(p[j][c]-p[i][c]);f[i][c]+=v;f[j][c]-=v
    return all(x==0 for a in f for x in a)


def geometry_check():
    p,E,cutsets=leaf_graph()
    M=1000
    assert len(p)==36 and len(E)==69
    assert min(sum(v in e for e in E) for v in range(len(p)))>=3
    assert all(bracket(p,*t)!=0 for t in combinations(range(len(p)),3))
    wd=[det([wrench(p,*e) for e in C]) for C in cutsets]
    assert all(wd)
    block_dets=[]
    for j in range(6):
        pts=p[6*j:6*j+6]; r=rigidity(pts,k33(0))
        m=[[row[c] for c in range(12) if c not in (0,1,2)] for row in r]
        d=det(m); block_dets.append(d)
        assert d==(0 if j==1 else -288*M**4*(12*j+1))
        assert rank(r)==(8 if j==1 else 9)
    alpha=[1,-2,1]
    stress=[Q(alpha[i-6]*alpha[j-9],j-i) if 6<=i<=8 and 9<=j<=11 else Q(0) for i,j in E]
    assert sum(bool(s) for s in stress)==9 and stress_balance(p,E,stress)
    assert rank(rigidity(p,E))==68
    p2=[(t,M*t*t+int(t%6==5)) for t in range(36)]
    assert rank(rigidity(p2,E))==69
    # Pigeonhole: any three removed edges can touch internally at most three
    # of the five disjoint leaf tag unions. At least one of the >=2 untouched
    # leaves is distinct from the one stressed leaf.
    for cuts in combinations(range(6),3):
        assert any(j not in cuts and j!=1 for j in range(1,6))
    print('geometry:',len(list(combinations(range(36),3))),'nonzero brackets; block minors',block_dets,'wrench determinants',wd,'global ranks 68/69')


def scc(adj):
    n=len(adj)
    def reach(i):
        seen={i}; todo=[i]
        while todo:
            for j in adj[todo.pop()]:
                if j not in seen:seen.add(j);todo.append(j)
        return seen
    R=[reach(i) for i in range(n)]
    comps=[]; left=set(range(n))
    while left:
        i=min(left); c={j for j in R[i] if i in R[j]};comps.append(c);left-=c
    return comps


def orientation_check(E,cap,rng,samples=6):
    n=len(cap); d=len(E)
    assert d==sum(cap)
    inc=[[i for i,e in enumerate(E) if e[1]==v] for v in range(n)]
    out=[[i for i,e in enumerate(E) if e[0]==v] for v in range(n)]
    assert [len(x) for x in inc]==cap
    assert all(c==1 or len(out[v])<=1 for v,c in enumerate(cap))
    adj=[inc[u][:] for u,v in E]
    C=[[int(j in adj[i]) for j in range(d)] for i in range(d)]
    comps=scc(adj); sinks=[c for c in comps if all(set(adj[i])<=c for i in c)]
    if d<=14:
        for mask in range(1<<d):
            S={i for i in range(d) if mask>>i&1}
            rr=sum(min(cap[v],len(S&set(inc[v]+out[v]))) for v in range(n))
            closed=all(set(adj[i])<=S for i in S)
            assert rr>=len(S) and (rr==len(S))==closed
            if rr==len(S) and S:
                assert any(c<=S for c in sinks)
    # Since c_ef=1, added tail form is the sum of its two basis forms.
    # It is pairwise nonproportional to them. Exact generic-rank samples.
    maxrank=0
    for _ in range(samples):
        y=[rng.randint(1,1000) for _ in E]
        gain=[Q(y[i],sum(y[j] for j in adj[i])) for i in range(d)]
        L=[[int(i==j)-gain[i]*C[i][j] for j in range(d)] for i in range(d)]
        r=rank(L); maxrank=max(r,maxrank)
        assert r<=d-len(sinks)
        assert all(sum(a*b for a,b in zip(row,y))==0 for row in L)
    assert maxrank==d-len(sinks), (E,cap,maxrank,len(sinks))
    return len(sinks),sum(len(c)>1 for c in comps)


def sample_graphs():
    rng=Random(107)
    examples=[
        ([(0,1),(1,2),(2,0)], [1,1,1]),
        ([(0,1),(1,2),(2,0),(3,4),(4,5),(5,3),(0,6),(3,6)], [1]*6+[2]),
        ([(0,1),(1,2),(2,0),(3,4),(4,5),(5,3),(0,3)], [1,1,1,2,1,1]),
    ]
    print('example (sinks,cyclic SCCs):',[orientation_check(E,c,rng) for E,c in examples])
    counts={}; trials=0
    # Choose incoming source vertices for every vertex; enforce the added
    # outdegree bound and connectedness. Small instances permit all subsets.
    while trials<300:
        n=rng.randrange(4,9)
        cap=[1+(rng.randrange(4)==0) for _ in range(n)]
        E=[(u,v) for v,c in enumerate(cap) for u in rng.sample([u for u in range(n) if u!=v],c)]
        if any(c==2 and sum(u==v for u,w in E)>1 for v,c in enumerate(cap)):continue
        # Directed opposites are allowed (the local theorem also allows a
        # two-cycle in a loopless multigraph); the source simple graph is a subclass.
        seen={0}
        while True:
            new=seen|{b for a,b in E if a in seen}|{a for a,b in E if b in seen}
            if new==seen:break
            seen=new
        if len(seen)!=n:continue
        result=orientation_check(E,cap,rng,samples=5)
        counts[result]=counts.get(result,0)+1;trials+=1
    print('exact oriented systems:',trials,'(sinks,cyclic SCCs) histogram',sorted(counts.items()))

if __name__=='__main__':
    geometry_check(); sample_graphs()
