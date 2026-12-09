#!/usr/bin/env python3
"""Exact rational support-preserving rounding; deterministic diagnostics.
No external packages. All array indices are zero-based.
"""
from fractions import Fraction as F
from random import Random
from collections import defaultdict


def nullvec(rows, n):
    """One exact nonzero kernel vector, or None if full column rank."""
    a = [list(map(F, row)) for row in rows]
    pivot = []
    r = 0
    for c in range(n):
        p = next((i for i in range(r, len(a)) if a[i][c]), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        d = a[r][c]
        a[r] = [v / d for v in a[r]]
        for i in range(len(a)):
            if i != r and a[i][c]:
                d = a[i][c]
                a[i] = [u - d*v for u, v in zip(a[i], a[r])]
        pivot.append(c)
        r += 1
    free = next((c for c in range(n) if c not in pivot), None)
    if free is None:
        return None
    z = [F(0)]*n
    z[free] = F(1)
    for i,c in enumerate(pivot):
        z[c] = -a[i][free]
    assert all(not sum(a*zv for a,zv in zip(row,z)) for row in rows)
    return z


def edges(x):
    return [(b,i) for b,row in enumerate(x) for i,v in enumerate(row) if v]


def totals(x, vals):
    t = len(x[0])
    return [[sum(v[b]*x[b][i] for b in range(len(x))) for i in range(t)] for v in vals]


def quotas(x, colors):
    t = len(x[0]); k = max(colors)+1
    return [[sum(x[b][i] for b,c in enumerate(colors) if c==j) for i in range(t)] for j in range(k)]


def graph(x, colors):
    """The positive fractional-edge graph after integral bead rows are removed."""
    g = defaultdict(list)
    for b,i in edges(x):
        if x[b][i]==1:
            continue
        u,v=(0,b),(1,colors[b],i)
        g[u].append(v); g[v].append(u)
    return g


def components(g):
    todo=set(g); n=0
    while todo:
        n+=1; q=[todo.pop()]
        for u in q:
            for v in g[u]:
                if v in todo:
                    todo.remove(v); q.append(v)
    return n


def dimension(x,colors):
    g=graph(x,colors)
    return sum(map(len,g.values()))//2-len(g)+components(g)


def cycle(g):
    """Find a simple cycle, if one exists (bipartite graph)."""
    seen={}; parent={}
    for root in g:
        if root in seen:
            continue
        seen[root]=0; parent[root]=None; stack=[(root,iter(g[root]))]
        while stack:
            u,it=stack[-1]
            v=next(it,None)
            if v is None:
                stack.pop(); seen[u]=2; continue
            if v==parent[u]:
                continue
            if v not in seen:
                parent[v]=u; seen[v]=0; stack.append((v,iter(g[v])))
            elif seen[v]==0:
                path=[u]
                while path[-1]!=v:
                    path.append(parent[path[-1]])
                assert len(path)>=4 and len(path)%2==0
                return path
    return None


def reduce_support(x,colors,vals):
    """Preserve every colour quota and each valuation total; shrink to a vertex."""
    t=len(x[0]); k=max(colors)+1
    while True:
        e=edges(x)
        rows=[[int(b==bb) for b,i in e] for bb in range(len(x))]
        rows += [[int(colors[b]==c and i==j) for b,i in e]
                 for c in range(k) for j in range(t)]
        rows += [[v[b] if i==j else 0 for b,i in e]
                 for v in vals for j in range(t-1)]
        z=nullvec(rows,len(e))
        if z is None:
            return
        step=min(x[b][i]/(-s) for (b,i),s in zip(e,z) if s<0)
        assert step>0
        for (b,i),s in zip(e,z):
            x[b][i]+=step*s
        assert all(v>=0 for row in x for v in row)
        assert len(edges(x))<len(e)


def round_support(x,colors,vals):
    """Return a quota-preserving integral support rounding and certificate data."""
    x=[list(map(F,row)) for row in x]
    t=len(x[0]); k=max(colors)+1
    base=[row[:] for row in x]
    q=quotas(x,colors); v0=totals(x,vals)
    assert all(a.denominator==1 for row in q for a in row)
    assert all(sum(row)==1 and min(row)>=0 for row in x)
    reduce_support(x,colors,vals)
    assert quotas(x,colors)==q and totals(x,vals)==v0
    D=dimension(x,colors)
    assert D<=len(vals)*(t-1)
    d= D; steps=[]
    while True:
        path=cycle(graph(x,colors))
        if path is None:
            break
        terms=[]
        for j,u in enumerate(path):
            v=path[(j+1)%len(path)]
            b,i=(u[1],v[2]) if u[0]==0 else (v[1],u[2])
            terms.append((b,i,1 if j%2==0 else -1))
        plus=min(x[b][i] for b,i,s in terms if s==-1)
        minus=min(x[b][i] for b,i,s in terms if s==1)
        delta=plus if plus<=minus else -minus
        assert abs(delta)<=F(1,2)
        for b,i,s in terms:
            x[b][i]+=s*delta
        new_d=dimension(x,colors)
        assert new_d<d
        d=new_d; steps.append(delta)
        assert quotas(x,colors)==q
    assert all(v in (0,1) for row in x for v in row)
    assert all(sum(row)==1 for row in x)
    assert all(not x[b][i] or base[b][i] for b,i in edges(x))
    assert len(steps)<=D
    v1=totals(x,vals)
    for v,a,b in zip(vals,v0,v1):
        R=max(max(v[j] for j in range(len(x)) if colors[j]==c)-
              min(v[j] for j in range(len(x)) if colors[j]==c) for c in range(k))
        assert all(abs(u-w)<=F(D,2)*R for u,w in zip(a,b))
        err=[w-u for u,w in zip(a,b)]
        assert max(err)-min(err)<=D*R
    return x,D,steps


def run_tests():
    rng=Random(13979); cases=0; maxD=0; max_steps=0; nonintegral=0
    for t in range(2,7):
        for k in range(1,4):
            for _ in range(20):
                colors=[c for c in range(k) for __ in range(t)]
                rng.shuffle(colors)
                n=len(colors); x=[[F(0)]*t for __ in colors]
                L=rng.randrange(2,6)
                weights=[rng.randrange(1,6) for __ in range(L)]
                for weight in weights:
                    for c in range(k):
                        p=list(range(t)); rng.shuffle(p)
                        for b,i in zip([b for b,j in enumerate(colors) if j==c],p):
                            x[b][i]+=F(weight,sum(weights))
                vals=[[F(rng.randrange(-3,12),rng.randrange(1,5)) for __ in colors] for __ in range(rng.randrange(1,3))]
                y,D,steps=round_support(x,colors,vals)
                cases+=1; maxD=max(maxD,D); max_steps=max(max_steps,len(steps)); nonintegral+=bool(D)
    print(f"PASS {cases} exact rational cases; {nonintegral} nonintegral vertices; maximum dimension {maxD}; maximum cycle steps {max_steps}")


if __name__=='__main__':
    run_tests()
