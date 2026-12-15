#!/usr/bin/env python3
"""Exact witnesses for the sharp k-connected chordal Eulerian Roman diameter bound.
No external libraries. Tests the graphs, Roman assignments, and matching/PEO
certificates, rather than a numerical optimization of gamma_R.
"""
from collections import deque
from itertools import combinations


def expected(k, r):
    assert k >= 1 and r >= 2
    t, e = divmod(r, 2)
    if k == 1:
        return 5*t+e
    if r == 2:
        return k + (k % 2) + 3
    if k % 2 == 0:
        if e:
            return (3*k+1)*t-k+1
        return (3*k+1)*t-2*k+2*(k == 2)
    if e and t == 1:
        return 2*k+4
    return 3*k*t-(k if e else 2*k)+6


def matrix_patterns(k, t, e):
    """Layer sizes and consecutive chain-join row degrees, k>=2.
    k=2, e=0, t>=2 is a separate special construction.
    """
    assert k >= 2 and t >= 1
    if e and k % 2 == 0:
        sizes=[1]+[k,k,k+1]*(t-1)+[k,k,1]
        return sizes, [[b]*a for a,b in zip(sizes,sizes[1:])]
    if e and t==1:
        sizes=[1,k+1,k+1,1]
        return sizes, [[b]*a for a,b in zip(sizes,sizes[1:])]
    if k % 2 == 0:
        assert not e and k>=4 and t>=2
        sizes=[1,k,k]+[k+1,k,k]*(t-2)+[k,k,1]
        rows=[[b]*a for a,b in zip(sizes,sizes[1:])]
        # Last M->R, R->L, L->M (the penultimate and final triples).
        rows[-4]=[k]*(k-1)+[k-2]
        rows[-3]=[k]*2+[k-1]*(k-3)+[k-3]
        rows[-2]=[k]*2+[k-1]*(k-2)
        return sizes,rows
    # Odd k>=3.
    if not e:
        assert t>=2
        sizes=[1,k+1,k+1]+[k,k,k]*(t-2)+[k+1,k+1,1]
        rows=[[b]*a for a,b in zip(sizes,sizes[1:])]
        if t==2:
            rows[2]=[k]*(k+1)
            rows[3]=[k]*(k+1)
        else:
            rows[2]=[k]*k+[k-2]
            rows[3]=[k]*2+[k-1]*(k-2)
            for i in range(4,len(rows)-3):
                rows[i]=[k]*(k-1)+[k-1]
            rows[-3]=[k+1]+[k]*(k-1)
        return sizes,rows
    sizes=[1,k+2,k,k]+[k,k,k]*(t-2)+[k+1,k+1,1]
    rows=[[b]*a for a,b in zip(sizes,sizes[1:])]
    rows[0]=[k+1]
    rows[1]=[k]*(k+1)+[k-1]
    for i in range(2,len(rows)-3):
        rows[i]=[k]*(k-1)+[k-1]
    rows[-3]=[k+1]+[k]*(k-1)
    return sizes,rows


def empty_graph(sizes):
    L=[];n=0
    for s in sizes:
        L.append(list(range(n,n+s)));n+=s
    return [set() for _ in range(n)],L


def add(G,u,v):
    assert u!=v
    G[u].add(v);G[v].add(u)


def join(G,A,B):
    for u in A:
        for v in B:add(G,u,v)


def clique(G,A):
    for u,v in combinations(A,2):add(G,u,v)


def layered(k,t,e):
    sizes,rows=matrix_patterns(k,t,e)
    G,L=empty_graph(sizes)
    for A in L:clique(G,A)
    center_heights=set(range(1+e,len(L)-1,3))
    centers=[]
    for i,ds in enumerate(rows):
        A,B=L[i],L[i+1]
        assert len(ds)==len(A) and all(0<=d<=len(B) for d in ds)
        assert ds==sorted(ds,reverse=True)
        # Independently align outgoing parity with already fixed incoming degree.
        pools={p:[v for v in A if len(G[v])%2==p] for p in (0,1)}
        # A center is full to both neighboring layers; force the match if needed.
        order=[]
        if i in center_heights:
            c=next(v for v in A if all(u in G[v] for u in L[i-1])
                   and len(G[v])%2==len(B)%2)
            assert ds[0]==len(B)
            centers.append(c);order.append(c);pools[ds[0]%2].remove(c)
        for d in ds[len(order):]:order.append(pools[d%2].pop())
        assert not any(pools.values())
        for u,d in zip(order,ds):
            for v in B[:d]:add(G,u,v)
    assert len(centers)==t
    return G,L,centers,[L[0][0]] if e else []


def special_two(t):
    assert t>=2
    sizes=[1,2,2]+[3,2,2]*(t-2)+[3,3,1]
    G,L=empty_graph(sizes)
    # Full clique-layer joins until the terminal group.
    for A in L[:-2]:clique(G,A)
    for A,B in zip(L[:-3],L[1:-2]):join(G,A,B)
    A,B,C=L[-3:]; h,u,v=B
    # A clique, h universal, u attached to A[1],A[2],C; v to A[0].
    for x in A+[u,v]+C:add(G,h,x)
    for x in [A[1],A[2],C[0]]:add(G,u,x)
    add(G,v,A[0])
    return G,L,[L[i][0] for i in range(1,len(L),3)],[]


def one_connected(t,e):
    if not e:
        sizes=[2,1,2]*t
        G,L=empty_graph(sizes)
        for A in L:clique(G,A)
        for A,B in zip(L,L[1:]):join(G,A,B)
        return G,L,[L[i][0] for i in range(1,len(L),3)],[]
    sizes=[1,2,2]*t+[1]
    G,L=empty_graph(sizes)
    for A in L:clique(G,A)
    for A,B in zip(L,L[1:]):join(G,A,B)
    return G,L,[L[i][0] for i in range(1,len(L),3)],[L[-1][0]]


def construct(k,r):
    t,e=divmod(r,2)
    if k==1:return one_connected(t,e)
    if r==2:
        s=k+(k%2);G,L=empty_graph([1,s+1,1])
        # K_s joined to three independent leaves; one leaf shares height 1.
        mid=L[1]; core=mid[:s]
        clique(G,core);join(G,core,L[0]+mid[s:]+L[2]);return G,L,[core[0]],[]
    if k==2 and not e:return special_two(t)
    return layered(k,t,e)


def bfs(G,s,removed=frozenset()):
    d={s:0};Q=deque([s])
    while Q:
        v=Q.popleft()
        for u in G[v]-removed-d.keys():d[u]=d[v]+1;Q.append(u)
    return d


def chordal(G):
    # MCS ordering; earlier-selected neighbors must form a clique.
    n=len(G);unseen=set(range(n));seen=set();score=[0]*n
    for _ in range(n):
        v=max(unseen,key=lambda u:score[u]);old=G[v]&seen
        if any(y not in G[x] for x,y in combinations(old,2)):return False
        unseen.remove(v);seen.add(v)
        for u in G[v]&unseen:score[u]+=1
    return True


def matching_size(G,A,B):
    # Independent augmenting path matcher.
    B=set(B);mate={}
    def go(a,seen):
        for b in sorted(G[a]&B-seen):
            seen.add(b)
            if b not in mate or go(mate[b],seen):mate[b]=a;return True
        return False
    return sum(go(a,set()) for a in A)


def verify(k,r,slow=False):
    G,L,C,O=construct(k,r);n=len(G);height={u:i for i,A in enumerate(L) for u in A}
    assert n==expected(k,r),(k,r,n,expected(k,r))
    assert all(v not in G[v] and len(G[v])%2==0 and all(v in G[u] for u in G[v]) for v in range(n))
    assert all(abs(height[v]-height[u])<=1 for v in range(n) for u in G[v])
    assert 2*len(C)+len(O)==r and len(set(C+O))==len(C+O)
    assert set(C+O)|set().union(*(G[c] for c in C))==set(range(n))
    assert chordal(G),(k,r,'chordal')
    ds=bfs(G,L[0][0]);assert len(ds)==n and ds[L[-1][0]]==len(L)-1==3*r//2-1
    # The all-graph diameter upper bound proves equality and optimality.
    if slow:assert max(max(bfs(G,v).values()) for v in range(n))==len(L)-1
    if k==1:return
    if r==2:
        assert sum(len(G[v])==n-1 for v in range(n))>=k
    elif k==2 and r%2==0:
        for v in range(n):assert len(bfs(G,(v+1)%n,{v}))==n-1
    else:
        assert all(len(A)>=k for A in L[1:-1])
        assert all(all(v in G[u] for u,v in combinations(A,2)) for A in L)
        assert len(G[L[0][0]])>=k and len(G[L[-1][0]])>=k
        for A,B in zip(L[1:-2],L[2:-1]):assert matching_size(G,A,B)>=k
    if slow and k<=3:
        for h in range(k):
            for S in combinations(range(n),h):
                S=set(S);assert len(bfs(G,next(v for v in range(n) if v not in S),S))==n-h


def main():
    total=0
    for k in range(1,17):
        for r in range(2,27):
            verify(k,r,slow=k<=3 and r<=8);total+=1
    print(f'PASS {total} exact witnesses; parity, PEO, Roman coverage, height distance, matching cuts; small independent deletion/APSP checks')

if __name__=='__main__':main()
