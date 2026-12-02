#!/usr/bin/env python3
"""Exact WOWII 381 four-parameter constructions (Python 3 stdlib)."""


def new(g):
    g.append(set())
    return len(g)-1


def edge(g,u,v):
    g[u].add(v)
    g[v].add(u)


def leaves(g,v,count):
    for _ in range(count):
        edge(g,v,new(g))


def path(g,vertices):
    for u,v in zip(vertices,vertices[1:]):
        edge(g,u,v)


def cost(L):
    # Interior vertices at positions 2..L-2 must be covered by
    # interior selected neighbors of the opposite parity.
    a=sum(i%2==0 for i in range(2,L-1))
    b=max(0,L-3)-a
    return (a+1)//2+(b+1)//2


def connector(g,u,v,L):
    path(g,[u]+[new(g) for _ in range(L-1)]+[v])


def length_for(e,base):
    L=base
    while cost(L)<e:
        L+=1
    assert cost(L)==e
    return L


def feasible(k,d,s,a):
    if k<2 or d<2 or not 1<=s<=k or not 0<=a<=s:
        return False
    e,b=k-s,s-a
    if s==1:
        return a==1 and k==2
    if b==1:
        return False
    if d==2 and b:
        return (k,s,a)==(2,2,0)
    if a:
        return e>=1
    return e==0 or s>=4


def construct(k,d,s,a):
    assert feasible(k,d,s,a)
    e,b=k-s,s-a
    g=[]
    if s==1:
        leaves(g,new(g),d)
        return g
    if not a:
        S=[new(g) for _ in range(s)]
        if e==0:
            path(g,S)
        else:
            path(g,S[:2])
            path(g,S[2:])
            connector(g,S[1],S[2],length_for(e,3))
        for v in S:
            leaves(g,v,1)
        leaves(g,S[0],d-len(g[S[0]]))
        return g
    count=min(a,e)
    A=[new(g) for _ in range(a)]
    Z=[new(g) for _ in range(count)]
    for i,u in enumerate(A):
        edge(g,u,Z[i%count])
        leaves(g,u,d-1)
    B=[new(g) for _ in range(b)]
    if B:
        path(g,B)
        for v in B:
            leaves(g,v,1)
    links=[(u,v,2) for u,v in zip(Z,Z[1:])]
    if B:
        links.append((Z[-1],B[0],3))
    extra=e-count
    assert links or not extra
    for i,(u,v,L) in enumerate(links):
        connector(g,u,v,length_for(extra,L) if i==0 else L)
    return g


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


def verify(k,d,s,a):
    g=construct(k,d,s,a)
    S={next(iter(g[v])) for v in range(len(g)) if len(g[v])==1}
    A={u for u in S if not (g[u]&S)}
    N=set().union(*(g[u] for u in S))
    I={u for u in N if not (g[u]&N)}
    assert (gamma_t(g),max(len(g[v]) for v in S),len(S),len(A))==(k,d,s,a)
    assert len(I)==min(d*a,(d-1)*a+k-s)
    if A:
        assert I==set().union(*(g[u] for u in A))
        assert len(A)+len(I)-sum(len(g[u]) for u in A)==min(a,k-s)


def run():
    count=0
    for s in range(1,13):
        for a in range(s+1):
            for d in range(2,8):
                for e in range(13):
                    if feasible(s+e,d,s,a):
                        verify(s+e,d,s,a)
                        count+=1
    print(f'PASS: {count} exact feasible (k,d,s,a) sharp constructions')

if __name__=='__main__':
    run()
