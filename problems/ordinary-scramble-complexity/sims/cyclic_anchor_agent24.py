#!/usr/bin/env python3
"""Exact arithmetic and finite sharp examples for cyclic-anchor scrambles."""
from fractions import Fraction as F
from itertools import combinations
from collections import deque


def moore(g, d):
    r = g // 2
    s = sum((d - 1) ** i for i in range(r))
    return 1 + d * s if g % 2 else 2 * s


def ceil(x):
    return -(-x.numerator // x.denominator)


def parity_up(n, c):
    return n + (c - n) % 2


def lower_chain(c):
    n = parity_up((3*c+1)//2-1, c)
    seq = [n]
    while n <= 4*c:
        m = parity_up(ceil(moore(c, 3-F(c,n))), c)
        if m <= n:
            break
        seq.append(m)
        n = m
    return seq


def make_graph(n, edges):
    adj = [set() for _ in range(n)]
    for u,v in edges:
        assert u != v and v not in adj[u]
        adj[u].add(v)
        adj[v].add(u)
    assert all(len(a)==3 for a in adj)
    assert len(components(adj, set(range(n))))==1
    return adj


def components(adj, S):
    todo = set(S)
    result = []
    while todo:
        q = [todo.pop()]
        for u in q:
            for v in adj[u] & todo:
                todo.remove(v)
                q.append(v)
        result.append(set(q))
    return result


def girth(adj):
    ans = len(adj)+1
    for u in range(len(adj)):
        for v in adj[u]:
            if u>v: continue
            q=deque([u]);dist={u:0}
            while q:
                w=q.popleft()
                for z in adj[w]:
                    if (w,z) in [(u,v),(v,u)]: continue
                    if z not in dist:
                        dist[z]=dist[w]+1;q.append(z)
            if v in dist:ans=min(ans,dist[v]+1)
    return ans


def cap(adj,S):
    return sum(len(adj[v]-S) for v in S)


def has_cycle(adj,S):
    return any(sum(len(adj[v]&C) for v in C)//2>=len(C)
               for C in components(adj,S))


def petersen():
    pairs=list(map(set,combinations(range(5),2)))
    A=make_graph(10,[(i,j) for i in range(10) for j in range(i) if pairs[i].isdisjoint(pairs[j])])
    return A,{i for i,p in enumerate(pairs) if 0 in p}


def heawood():
    A=make_graph(14,[(7+i,(i+j)%7) for i in range(7) for j in (0,1,3)])
    return A,{7}|(set(range(7))-{0,1,3})


def tutte():
    E=[(24,25),(25,26),(25,27),(24,28),(24,29)]
    T=[26,26,27,27,28,28,29,29]
    C1=[0,4,2,6,1,5,3,7];C2=[0,5,2,7,1,4,3,6]
    for i in range(8):
        E.extend([(i,T[i]),(8+i,8+(i+1)%8),(16+i,16+(i+1)%8),
                  (C1[i],8+i),(C2[i],16+i)])
    return make_graph(30,E),set(range(8))


def check_small_cuts(A, c, maxsize):
    n=len(A);V=set(range(n));cnt=0
    for mask in range(1,1<<(n-1)):
        S={i for i in range(n) if mask>>i&1}
        d=cap(A,S)
        if d<=c:
            assert min(len(S),n-len(S))<=maxsize
            if has_cycle(A,S) and has_cycle(A,V-S):assert d>=c
            cnt+=1
    return cnt


def check_nine():
    assert lower_chain(9)==[13,17,21,25,27,29]
    for n in (29,31):assert n*(46-n)>9*49
    for n in (33,35):
        for x in range(10):
            q=n-27+x
            assert q*(46-n)>6*q+36+2*x
    # Subdivide ten edges hitting all 8-cycles of the explicit cage,
    # then up to three more; actual girth-nine-or-higher graphs with
    # b=2 ports and a nonempty Q test the exact structural identities.
    A,_=tutte()
    base=[(0,16),(1,26),(2,27),(3,14),(4,28),(5,13),(6,23),(7,29),(9,10),(19,20)]
    extras=[(0,8),(1,12),(2,10)]
    for k in range(4):
        a=[set(z) for z in A];ports=[]
        for u,v in base+extras[:k]:
            assert v in a[u]
            a[u].remove(v);a[v].remove(u)
            w=len(a);a.append({u,v});a[u].add(w);a[v].add(w);ports.append(w)
        P=set(ports)
        b={v:len(a[v]&P) for v in range(30)}
        x=sum(z==2 for z in b.values())
        assert max(b.values())<=2 and girth(a)>=9
        Q=[v for v in b if b[v]==0]
        J={v:a[v]-P for v in b}
        av={v:sum(b[u] for u in J[v]) for v in b}
        D={}
        for v in range(len(a)):
            dist={v:0};queue=deque([v])
            while queue:
                w=queue.popleft()
                if dist[w]==4:continue
                for z in a[w]:
                    if z not in dist:dist[z]=dist[w]+1;queue.append(z)
            df=15*(v in P)+sum(2**(4-dist[z])-1 for z in P if z in dist and 1<=dist[z]<=3)
            assert 46-len(dist)==df
            D[v]=df
        for v in Q:assert D[v]==3*av[v]+sum(av[u] for u in J[v])
        assert sum(D[v] for v in Q)<=6*len(Q)+4*len(P)+2*x
        print('nine-ball',len(a),len(P),len(Q),x,sum(D[v] for v in Q),6*len(Q)+4*len(P)+2*x)


def main():
    check_nine()
    expected={10:[14,18,24,32,38,42],11:[17,25,39,55],12:[18,28,50]}
    for c,seq in expected.items():
        assert lower_chain(c)==seq and seq[-1]>4*c
    # Induction: M(c+2,d)=(d-1)M(c,d)+2; c>=13 ensures
    # both (9/4-1)c >= c+2 and (5/2-1)c >= c+2.
    for c in (13,14):
        assert moore(c,F(9,4))>2*c and moore(c,F(5,2))>4*c
    for c in (7,8):assert moore(c,F(3))>4*c-10
    for c in (10,11):assert moore(c,F(3))>4*c
    for c in (9,10):assert moore(c,F(3))>4*c
    # Exact rational short-shore rejection for the 30-vertex girth-8 graph.
    pairs=[]
    for n in range(8,16):
        for d in range(1,9):
            if (n-d)%2==0 and moore(8,3-F(d,n))<=n:pairs.append((n,d))
    assert pairs==[(8,8)]
    for fn,g,k,sizes in [(petersen,5,5,[2,2,2]),(heawood,6,6,[3,3,3]),(tutte,8,9,[6,8,8])]:
        A,D=fn();assert girth(A)==g and len(D)==k-1
        C=components(A,set(range(len(A)))-D)
        assert sorted(map(len,C))==sizes
        assert all(cap(A,S)<k and len(S)<k for S in C)
        if len(A)<20:
            count=check_small_cuts(A,k-1,k-3)
            print(fn.__name__, 'girth',g,'hitter',sorted(D),'small-cuts',count)
        else:
            print(fn.__name__,'girth',g,'hitter',sorted(D),'Moore admissible',pairs)
    print('PASS Moore chains',expected,'and sharp examples')


if __name__=='__main__':main()
