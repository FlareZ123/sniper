#!/usr/bin/env python3
"""Independent exact constructors and total-domination DP for WOWII 379.
Run with Python 3 (stdlib only). No exhaustive graph enumeration needed.
"""
from collections import Counter
from math import isqrt
from random import Random


def params(k):
    if k == 1:
        return 0, 0, 1
    q = (1 + isqrt(8*k - 15)) // 2
    B = q*(q-1)//2 + 2
    return q, B, 2*B-k


def forest_components(g, nodes):
    nodes = set(nodes)
    out = []
    while nodes:
        todo = [min(nodes)]
        nodes.remove(todo[0])
        comp = []
        while todo:
            v = todo.pop()
            comp.append(v)
            nxt = sorted(g[v] & nodes)
            nodes.difference_update(nxt)
            todo.extend(nxt)
        out.append(comp)
    return out


def add_edge(g, a, b):
    assert a != b and b not in g[a]
    g[a].add(b)
    g[b].add(a)


def bounded_forest(g, Y, target, h):
    # Each y has capacity target[y]-1 for Y-neighbors. Merge components;
    # a saturated component can be spliced into the unique unsaturated one.
    C = forest_components(g, Y)
    while len(C) > h:
        available = [[v for v in A for _ in range(target[v]-1-len(g[v]))] for A in C]
        active = [i for i, a in enumerate(available) if a]
        assert sum(map(len, available)) >= 2
        i = active[0]
        if len(active) >= 2:
            j = active[1]
            add_edge(g, available[i][0], available[j][0])
        else:
            j = next(j for j in range(len(C)) if j != i)
            u = C[j][0]
            v = min(g[u])
            g[u].remove(v)
            g[v].remove(u)
            add_edge(g, available[i][0], u)
            add_edge(g, available[i][1], v)
        C = forest_components(g, Y)
    return C


def construct(k, m, Delta, w, y):
    q, B, m0 = params(k)
    assert len(w) == k and len(set(w)) == k
    assert len(set(y)) == q and not (set(y) & set(w))
    assert all(2 <= d < Delta for d in w+y) and m >= m0
    assert sum(w) >= m
    M, W, Y = list(range(m)), list(range(m,m+k)), list(range(m+k,m+k+len(y)))
    target = dict(zip(M+W+Y, [Delta]*m+w+y))
    g = [set() for _ in target]
    if k == 1:
        for v in M:
            add_edge(g, v, W[0])
    else:
        c = min(k,(m+k)//2)
        E = sum(d-2 for d in y)
        assert E <= c-2 and E+len(y) <= 2*c-2
        h = c-1-E
        assert 1 <= h <= len(y)
        C = bounded_forest(g, Y, target, h)
        stubs = [[v for v in A for _ in range(target[v]-len(g[v]))] for A in C]
        assert all(len(s) >= 2 for s in stubs)
        # Construct D-components, remembering the designated host for cross edges.
        hosts = []
        if m >= k:
            a = [1]*k
            left = m-k
            for i, d in enumerate(w):
                extra = min(left,d-1)
                a[i] += extra
                left -= extra
            assert left == 0
            pos = 0
            for v, count in zip(W,a):
                hosts.append(M[pos])
                for u in M[pos:pos+count]:
                    add_edge(g,v,u)
                pos += count
        else:
            # Pair low W degrees with maxima. In the odd case a W-M-W
            # triple uses one maximum as host and absorbs up to two low W.
            W.sort(key=lambda v:target[v])
            if (m+k)%2:
                u = M.pop(0)
                add_edge(g,u,W.pop(0))
                add_edge(g,u,W.pop(0))
                hosts.append(u)
            for u in M:
                add_edge(g,u,W.pop(0))
                hosts.append(u)
            while W:
                u,v = W.pop(0),W.pop(0)
                add_edge(g,u,v)
                hosts.append(u)
        assert len(hosts) == c
        # A chain of the Y-components, subdivided by h-1 D-components.
        for i in range(h-1):
            add_edge(g,hosts[i],stubs[i].pop())
            add_edge(g,hosts[i],stubs[i+1].pop())
        pos=h-1
        for ss in stubs:
            for v in ss:
                add_edge(g,v,hosts[pos])
                pos += 1
        assert pos == c
    for v,d in target.items():
        assert len(g[v]) <= d
        for _ in range(d-len(g[v])):
            g.append(set())
            add_edge(g,v,len(g)-1)
    return g


def gamma_t(g):
    # Rooted DP on a tree: selected parent p and current vertex s.
    parent = [-2]*len(g)
    parent[0] = -1
    order = [0]
    for v in order:
        for u in g[v]:
            if u == parent[v]:
                continue
            assert parent[u] == -2
            parent[u] = v
            order.append(u)
    assert len(order) == len(g)
    inf = len(g)+1
    dp = [None]*len(g)
    for v in reversed(order):
        vals = [[inf,inf],[inf,inf]]
        kids = [u for u in g[v] if parent[u] == v]
        for s in (0,1):
            # Prefix minimum costs for zero or >=1 selected children.
            zero,one=0,inf
            for u in kids:
                a,b=dp[u][s]
                zero,one=min(inf,zero+a),min(inf,one+min(a,b),zero+b)
            vals[0][s]=min(inf,s+one)
            vals[1][s]=min(inf,s+min(zero,one))
        dp[v]=vals
    return min(dp[0][0])


def verify(k,m,Delta,w,y):
    g=construct(k,m,Delta,list(w),list(y))
    ds=Counter(map(len,g))
    expected=Counter([Delta]*m+list(w)+list(y))
    expected[1]=2+sum(d-2 for d in expected.elements())
    assert ds==expected,(k,m,Delta,w,y,ds,expected)
    assert sum(map(len,g))==2*(len(g)-1)
    M=[v for v in range(len(g)) if len(g[v])==Delta]
    assert len(M)==m and all(not (set(M)&g[v]) for v in M)
    assert gamma_t(g)==m+k,(k,m,Delta,w,y)
    return len(g)


def degree_sums(lo,hi,k,total):
    w=list(range(lo,lo+k))
    left=total-sum(w)
    for i in reversed(range(k)):
        extra=min(left,hi-(k-1-i)-w[i])
        w[i]+=extra
        left-=extra
    assert left==0 and len(set(w))==k
    return w


def run():
    rng=Random(37920261202)
    arbitrary=0
    # Diverse exact degree multisets, with repeat degree 2 and occasional
    # repeated higher witnesses, plus m<k, m=k, and m>k incl. saturation.
    for _ in range(2500):
        k=rng.randrange(2,26)
        q,B,m0=params(k)
        Delta=k+q+2+rng.randrange(0,7)
        m=rng.choice([m0,k,max(m0,k-1),k+1])
        c=min(k,(m+k)//2)
        X=list(range(2,q+2))
        for j in reversed(range(q)):
            E=sum(x-2 for x in X)
            cap=min(c-2-E,(X[j+1]-1 if j+1<q else Delta-1)-X[j])
            X[j]+=rng.randrange(cap+1)
        W=sorted(rng.sample([d for d in range(2,Delta) if d not in X],k))
        if rng.randrange(3)==0 and c==k:
            m=rng.randint(k,sum(W))
        if m>sum(W):
            continue
        Y=X[:]
        while True:
            E=sum(d-2 for d in Y)
            choices=[x for x in X if E+x-2<=c-2 and len(Y)+E+x-1<=2*c-2]
            if not choices or rng.randrange(3)==0:
                break
            Y.append(rng.choice(choices))
        verify(k,m,Delta,W,Y)
        arbitrary+=1
    intervals=0
    for k in range(1,9):
        q,B,m0=params(k)
        r=k+q+2
        W0=k*(2*q+k+3)//2
        for Delta in range(r,r+3):
            Wmax=k*(2*Delta-k-1)//2
            for m in sorted(set([m0,k,min(k+1,Wmax),Wmax])):
                c=min(k,(m+k)//2)
                low=max(W0,m)
                zlo=q*(q+1)//2
                zhi=2*c-2
                for s in range(low,Wmax+1):
                    w=degree_sums(q+2,Delta-1,k,s)
                    for z in range(zlo,zhi+1):
                        y=list(range(2,q+2))+[2]*(z-zlo)
                        n=verify(k,m,Delta,w,y)
                        assert n==2+m*(Delta-1)+s-k+z
                        intervals+=1
    print(f'PASS: {arbitrary} diverse degree multisets, {intervals} exact interval constructions')

if __name__=='__main__':
    run()
