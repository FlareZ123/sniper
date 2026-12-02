#!/usr/bin/env python3
"""Exact witness constructor and independent total-domination tree DP."""
from math import isqrt
from itertools import product


def params(k):
    assert k >= 1
    q = 0 if k == 1 else (1 + isqrt(8*k - 15)) // 2
    r = k+q+2
    B = q*(q-1)//2+2
    m0 = 1 if k == 1 else 2*B-k
    W0 = k*(2*q+k+3)//2
    return q, r, B, m0, W0


def construct(k,m,delta):
    q,r,B,m0,W0 = params(k)
    Wmax = k*(2*delta-k-1)//2
    assert delta >= r and m0 <= m <= Wmax
    adj, target = [], []
    def vertex(d):
        adj.append([]); target.append(d); return len(adj)-1
    def edge(u,v):
        adj[u].append(v); adj[v].append(u)
    # Any intermediate sum of k distinct degrees is attained by pushing
    # the rightmost entries of the initial increasing sequence upward.
    w = list(range(q+2,q+k+2))
    remaining = max(W0,m)-W0
    for i in reversed(range(k)):
        cap = (delta-k+i)-w[i]
        inc = min(cap,remaining); w[i] += inc; remaining -= inc
    assert remaining == 0 and len(set(w)) == k
    W = [vertex(d) for d in w]
    M = [vertex(delta) for _ in range(m)]
    X = [vertex(i+1) for i in range(1,q+1)]
    if k==1:
        for v in M: edge(W[0],v)
    elif m<k:
        for i in range(q-1): edge(X[i],X[i+1])
        pairs = [(W[i],M[i]) for i in range(m0)]
        pairs += [(W[i],W[i+1]) for i in range(m0,k,2)]
        assert len(pairs)==B
        stubs = [v for v in X for _ in range(target[v]-len(adj[v]))]
        assert len(stubs)==B
        for (u,v),x in zip(pairs,stubs): edge(u,v); edge(u,x)
        for u,v in zip(W,M[m0:]): edge(u,v)
    else:
        # Partition path X into h nonempty components, then use h-1
        # degree-two selected-component nodes to reconnect them.
        h = k-B+1
        blocks = [[X[i]] for i in range(h-1)] + [X[h-1:]]
        for block in blocks:
            for u,v in zip(block,block[1:]): edge(u,v)
        stubs = [[v for v in block for _ in range(target[v]-len(adj[v]))] for block in blocks]
        links=[]
        for i in range(h-1): links.append([stubs[i].pop(),stubs[i+1].pop()])
        links += [[v] for s in stubs for v in s]
        assert len(links)==k
        remaining=m-k; j=0
        for i,u in enumerate(W):
            count=1+min(remaining,w[i]-1); remaining-=count-1
            for v in M[j:j+count]: edge(u,v)
            for v in links[i]: edge(M[j],v)
            j+=count
        assert j==m and remaining==0
    for v in W+M:
        assert len(adj[v]) <= target[v]
        for _ in range(target[v]-len(adj[v])): edge(v,vertex(1))
    assert all(len(adj[v])==target[v] for v in range(len(adj)))
    return adj


def gamma_t(adj):
    # parent state p and vertex state a. Children can be selected or not;
    # if p=0, at least one selected child is required.
    n=len(adj); parent=[-2]*n; parent[0]=-1; order=[0]
    for u in order:
        for v in adj[u]:
            if v!=parent[u]:
                assert parent[v]==-2; parent[v]=u; order.append(v)
    assert len(order)==n
    inf=10*n; dp=[None]*n
    for u in reversed(order):
        children=[v for v in adj[u] if v!=parent[u]]
        states=[[0,0],[0,0]]
        for a in (0,1):
            opt=a; excess=inf
            for v in children:
                x,y=dp[v][a]; z=min(x,y); opt+=z; excess=min(excess,y-z)
            states[1][a]=opt; states[0][a]=opt+excess
        dp[u]=states
    return min(dp[0][0])


def check(k,m,delta):
    q,r,B,m0,W0=params(k); adj=construct(k,m,delta)
    deg=list(map(len,adj)); M={i for i,d in enumerate(deg) if d==delta}
    assert max(deg)==delta and len(set(deg))==r and len(M)==m
    assert all(v not in M for u in M for v in adj[u])
    assert sum(deg)==2*(len(adj)-1)
    assert len(adj)==2+m*(delta-1)+q*(q+1)//2+max(W0,m)-k
    assert gamma_t(adj)==m+k


if __name__=='__main__':
    checked=0
    for k in range(1,21):
        q,r,B,m0,W0=params(k)
        for delta in (r,r+1,r+4):
            top=k*(2*delta-k-1)//2
            if k<=10: ms=range(m0,top+1)
            else: ms=sorted({m0,min(m0+1,top),k,k+1,min(W0,top),min(W0+1,top),top-1,top})
            for m in ms: check(k,m,delta); checked+=1
    print(f'{checked} exact constructions and independent domination DP: PASS')
