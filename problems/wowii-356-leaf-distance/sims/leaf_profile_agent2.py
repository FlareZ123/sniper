#!/usr/bin/env python3
"""WOWII 356: exact distribution and support-conditioned constructions."""
from collections import Counter, deque
from fractions import Fraction


def new(g):
    g.append(set())
    return len(g)-1


def edge(g,u,v):
    g[u].add(v)
    g[v].add(u)


def path(g,vertices):
    for u,v in zip(vertices,vertices[1:]):
        edge(g,u,v)


def add_leaves(g,S):
    for u in S:
        edge(g,u,new(g))
    return g


def broom(m,s):
    g=[set() for _ in range(m)]
    path(g,list(range(m)))
    left=min(2,s-1)
    S=list(range(left))+list(range(m-s+left,m))
    return add_leaves(g,S)


def fork(k):
    g=[set()]
    S=[]
    for length in (1,1,2*k-6):
        arm=[new(g) for _ in range(length)]
        path(g,[0]+arm)
        S.append(arm[-1])
    return add_leaves(g,S)


def maximal_support(k,p):
    g=[set() for _ in range(k)]
    c=k//2
    groups=[[2*i,2*i+1] for i in range(c)]
    if k%2:
        groups[0].append(k-1)
    for group in groups:
        path(g,group)
    # Vertex 0 is the extra selected non-support when p=1.
    # At k=3 its core degree must be at least two: choose the central vertex.
    z=groups[0][1] if len(groups[0])==3 else groups[0][0]
    for i in range(1,c):
        u=z if p else groups[i-1][-1]
        v=groups[i][0]
        path(g,[u,new(g),new(g),v])
    return add_leaves(g,[u for u in range(k) if not p or u!=z])


def distances(g,seeds):
    d=[-1]*len(g)
    todo=deque(seeds)
    for u in seeds:
        d[u]=0
    while todo:
        u=todo.popleft()
        for v in g[u]:
            if d[v]<0:
                d[v]=d[u]+1
                todo.append(v)
    assert min(d)>=0
    return d


def gamma_t(g):
    par=[-2]*len(g)
    par[0]=-1
    order=[0]
    for u in order:
        for v in g[u]:
            if v!=par[u]:
                assert par[v]==-2
                par[v]=u
                order.append(v)
    assert len(order)==len(g)
    inf=len(g)+1
    dp=[None]*len(g)
    for u in reversed(order):
        d=[[inf,inf],[inf,inf]]
        for s in (0,1):
            no,yes=0,inf
            for v in g[u]:
                if par[v]==u:
                    x,y=dp[v][s]
                    no,yes=min(inf,no+x),min(inf,yes+min(x,y),no+y)
            d[0][s]=min(inf,s+yes)
            d[1][s]=min(inf,s+min(no,yes))
        dp[u]=d
    return min(dp[0][0])


def check(g,k,m,s,c=None,tail=None):
    L=[u for u in range(len(g)) if len(g[u])==1]
    hist=Counter(distances(g,L))
    assert len(g)-len(L)==m and hist[1]==s and gamma_t(g)==k
    if c:
        x=max(range(len(g)),key=lambda v:distances(g,[0])[v])
        diameter=max(distances(g,[x]))
        assert 1+diameter%2==c
    if tail is None:
        tail=lambda j:max(m-s-2*(j-2),0)
    for j in range(2,m+3):
        assert sum(v for d,v in hist.items() if d>=j)==tail(j),(k,m,s,j,hist)
    return Fraction(sum(d*v for d,v in hist.items()),m)


def run():
    count=0
    for k in range(2,101):
        M=k+2*(k//2)-2
        for s in range(2,min(k,4+k%2)+1):
            check(broom(M,s),k,M,s)
            count+=1
        if k%2==0 and k>=4:
            check(broom(M-1,2),k,M-1,2,1)
            count+=1
        if k%2 and k>=5:
            check(fork(k),k,M,3,2)
            count+=1
        for p in (0,1):
            if k-p<2:
                continue
            s=k-p
            t=k//2-1 if p else 0
            a=check(maximal_support(k,p),k,M,s,tail=lambda j: M-s if j==2 else t if j==3 else 0)
            assert a==1+Fraction(M-s+t,M)
            count+=1
    print(f'PASS: {count} distribution-sharp constructions')

if __name__=='__main__':
    run()
