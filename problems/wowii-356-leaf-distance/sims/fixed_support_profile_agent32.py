#!/usr/bin/env python3
"""Independent exact regression for the fixed-(gamma_t, support count) theorem.
No external packages. Tests new extremizers, marked random cores, and full tails.
"""
from collections import deque
from fractions import Fraction
from random import Random
import argparse


def add_vertex(g):
    g.append([])
    return len(g)-1


def edge(g, u, v):
    g[u].append(v)
    g[v].append(u)


def attach(g, u):
    v = add_vertex(g)
    edge(g, u, v)
    return v


def add_leaves(g, S):
    for u in S:
        attach(g, u)


def path(g, n):
    assert n >= 1
    p = [add_vertex(g)]
    for _ in range(n-1):
        p.append(attach(g, p[-1]))
    return p


def gamma_t(g):
    """Bottom-up exact tree DP: table indexed by own and parent selection."""
    n = len(g)
    parent = [-2]*n
    parent[0] = -1
    order = [0]
    for v in order:
        for w in g[v]:
            if w == parent[v]:
                continue
            assert parent[w] == -2
            parent[w] = v
            order.append(w)
    assert len(order) == n
    inf = n+1
    dp = [None]*n
    for v in reversed(order):
        tab = [[inf]*2 for _ in range(2)]
        children = [w for w in g[v] if parent[w] == v]
        for take in (0, 1):
            # a/b: all children feasible, with no/at least one selected child.
            a, b = 0, inf
            for w in children:
                c, d = dp[w][0][take], dp[w][1][take]
                a, b = min(inf, a+c), min(inf, b+min(c,d), a+d)
            tab[take][0] = min(inf, take+b)
            tab[take][1] = min(inf, take+min(a,b))
        dp[v] = tab
    return min(dp[0][0][0], dp[0][1][0])


def parameters(g):
    leaves = {v for v,a in enumerate(g) if len(a)==1}
    support = {g[v][0] for v in leaves}
    dist = [-1]*len(g)
    q = deque(leaves)
    for u in leaves:
        dist[u]=0
    while q:
        v=q.popleft()
        for w in g[v]:
            if dist[w]<0:
                dist[w]=dist[v]+1
                q.append(w)
    assert all(x>=0 for x in dist)
    m=len(g)-len(leaves)
    k=gamma_t(g)
    s=len(support)
    hist=[0]*(max(dist)+2)
    for v in range(len(g)):
        if v not in leaves:
            hist[dist[v]]+=1
    tails=[0]*len(hist)
    z=0
    for j in range(len(hist)-1,0,-1):
        z+=hist[j]
        tails[j]=z
    return k,s,m,tails


def positive(x):
    return max(0,x)


def bound(k,s,q,j):
    """Tail |{distance to a leaf >= j}| upper bound."""
    b=k-s
    if j<=1:
        return k+q
    if j==2:
        return b+q
    if b==0:
        return 0
    r=b+q
    peel=positive(r-2*(j-2))
    if j==3:
        return min(peel,b+q//2+b//2-1)
    return min(peel,positive(b+2*(b//2)-2-2*(j-4)))


def q_endpoints(k,s):
    Q=2*(k//2)-2
    b=k-s
    if b==0:
        return [Q]
    q0=2*(b//2+1)
    return sorted({min(Q,q0),Q})


def short_support_path(k,s):
    """Maximal core path, end support intervals; requires s<=4+parity."""
    Q=2*(k//2)-2
    g=[]
    H=path(g,k+Q)
    if k//2==1:
        # Single selected block, possibly overlapping the two end intervals.
        t=max(1,s-1)
        S=set(H[:t]+H[-(s-t):])
    else:
        left=2+(k%2)
        right=2
        t=min(left,s-1)
        assert 1<=s-t<=right
        S=set(H[:t]+H[-(s-t):])
    assert len(S)==s
    add_leaves(g,S)
    return g


def all_support_blocks(k):
    """Maximal core, all selected vertices supports (b=0)."""
    g=[]
    blocks=[2]*(k//2)
    blocks[0]+=k%2
    H=path(g,k+2*(k//2)-2)
    S=set()
    pos=0
    for size in blocks:
        S.update(H[pos:pos+size])
        pos+=size+2
    assert len(S)==k
    add_leaves(g,S)
    return g


def long_path_construction(k,s,q):
    """Sharp tails for every even q0<=q<=Q. Main R-path + support groups."""
    b=k-s
    h=b//2
    q0=2*(h+1)
    Q=2*(k//2)-2
    assert b>=1 and q0<=q<=Q and q%2==0
    g=[]
    p=path(g,b+q0+2) # includes both support endpoints
    S={p[0],p[-1]}
    if b%2==0:
        attach_at=p[3]
        S.add(attach(g,p[0]))
    else:
        attach_at=p[1] if b==1 else p[-4]
    S.add(attach(g,p[-1]))
    for _ in range((q-q0)//2):
        x=attach(g,attach_at)
        y=attach(g,x)
        z=attach(g,y)
        S.add(z)
        S.add(attach(g,z))
    while len(S)<s:
        S.add(attach(g,p[-1]))
    assert len(S)==s
    add_leaves(g,S)
    return g


def construction(k,s,q):
    if k==s:
        assert q==2*(k//2)-2
        return all_support_blocks(k)
    if q<2*((k-s)//2+1):
        assert q==2*(k//2)-2
        return short_support_path(k,s)
    return long_path_construction(k,s,q)


def check(g, expected=None, sharp=False):
    k,s,m,tails=parameters(g)
    if expected is not None:
        assert (k,s,m)==expected,(expected,(k,s,m))
    if s==1:
        assert (k,m)==(2,1)
        return 0
    q=m-k
    Q=2*(k//2)-2
    assert 0<=q<=Q,(k,s,m)
    assert s<=k
    ep=q_endpoints(k,s)
    # Exact mixture certificate for normalized tails. q below the left
    # endpoint is dominated by that endpoint; otherwise use size weighting.
    a,z=ep[0],ep[-1]
    for j in range(2,max(len(tails),m+2)):
        actual=tails[j] if j<len(tails) else 0
        cap=bound(k,s,q,j)
        assert actual<=cap,(k,s,q,j,actual,cap)
        if sharp:
            assert actual==cap,(k,s,q,j,actual,cap)
        if q<=a:
            assert actual*(k+a)<=bound(k,s,a,j)*m
        else:
            assert z>a
            assert actual*(z-a)<=(z-q)*bound(k,s,a,j)+(q-a)*bound(k,s,z,j)
    # Check closed mean formula, including exact endpoint cases.
    mean_num=sum(tails[2:])
    scores=[]
    for w in ep:
        if k==s:
            N=w
        else:
            b=k-s
            q0=2*(b//2+1)
            P0=(b+min(q0,w)+1)**2//4
            N=P0+3*max(w-q0,0)//2
        scores.append(Fraction(N,k+w))
    assert Fraction(mean_num,m)<=max(scores),(k,s,m,mean_num,scores)
    if sharp and q in ep:
        assert Fraction(mean_num,m)==scores[ep.index(q)]
    return max(len(tails),m+2)-2


def random_marked_core(rng,m,prob):
    # Random recursive tree; then independently mark additional core vertices
    # as supports (all core leaves are compulsory). Attach a private leaf
    # to each support and sometimes duplicates, preserving the core.
    g=[[] for _ in range(m)]
    for v in range(1,m):
        edge(g,v,rng.randrange(v))
    S={v for v in range(m) if len(g[v])==1 or rng.random()<prob}
    for v in S:
        attach(g,v)
        if rng.random()<0.2:
            attach(g,v)
    return g


def random_blocks(rng,k):
    # Saturated selected-block tree with randomized incidences and random S.
    c=k//2
    g=[]
    blocks=[]
    for i in range(c):
        blocks.append(path(g,2+(k%2 if i==0 else 0)))
    for i in range(1,c):
        u=rng.choice(blocks[i]); v=rng.choice(blocks[rng.randrange(i)])
        x=attach(g,u); y=attach(g,x); edge(g,y,v)
    D=[v for block in blocks for v in block]
    S={v for v in D if len(g[v])==1 or rng.random()<rng.random()}
    assert len(S)>=2
    add_leaves(g,S)
    return g


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--max-k',type=int,default=80)
    p.add_argument('--random',type=int,default=12000)
    a=p.parse_args()
    constructed=checks=0
    for k in range(2,a.max_k+1):
        Q=2*(k//2)-2
        for s in range(2,k+1):
            for q in q_endpoints(k,s):
                g=construction(k,s,q)
                checks+=check(g,(k,s,k+q),True); constructed+=1
            # A middle even q checks non-endpoint constructions.
            q0=2*((k-s)//2+1)
            if k>s and q0+4<=Q:
                q=q0+2*((Q-q0)//4)
                checks+=check(construction(k,s,q),(k,s,k+q),True); constructed+=1
    print('sharp constructions:',constructed,'tail inequalities:',checks,flush=True)
    rng=Random(320356)
    c1=c2=0
    for i in range(a.random):
        g=random_marked_core(rng,rng.randint(2,100),rng.random())
        c1+=check(g)
        k=rng.randint(2,100)
        c2+=check(random_blocks(rng,k))
    print('random marked cores:',a.random,'tails:',c1)
    print('random saturated block trees:',a.random,'tails:',c2)
    print('PASS: independent exact tree DP, support counts, all absolute tails, normalized convex dominance and mean formula')

if __name__=='__main__':
    main()
