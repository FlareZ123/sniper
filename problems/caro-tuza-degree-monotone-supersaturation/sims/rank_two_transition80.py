#!/usr/bin/env python3
"""Explicit sharp odd rank-two witnesses, not a lower-bound census.

The analytic lower bound applies for k>=10**10. The witness generator and
its direct path-count tests work for k>=30 and ceil(4*k/5)<=M.
"""
from heapq import heapify, heappop, heappush


def expected(k, M):
    M0 = (5*k+3)//6
    if M >= M0:
        return k*(M+1)
    s = 5*k-6*(M+1)
    if k % 2 == 0 and s >= 0:
        return M*k
    if k % 2 and s >= 3:
        return M*k + (2 if s < 9 else 0)
    assert M == M0-1
    return M*(k+1) - {1: 0, 2: 3, 3: 0, 5: 1}[k % 6]


def reverse_internal(k, M):
    b = M+1
    s = 5*k-6*b
    low3 = False
    hh = None
    delete = None
    special = None
    if k % 2 == 0 and s >= 0:
        l = k//2
        h = b-l
        degrees = [3]*h
        degrees[0] += s//2
    elif k % 2 and s >= 3:
        l = (k-1)//2
        h = b-l
        degrees = [3]*h
        if s < 9:
            degrees[0] += (s-1)//2
            hh = (0, 1)
        else:
            low3 = True
            degrees[:3] = [4, 4, 4]
            degrees[0] += (s-9)//2
            special = (0, 1, 2)
    else:
        assert M == (5*k+3)//6-1
        S = 5*k+3-6*b
        e = k+1
        if k % 6 == 2:
            assert S == 1
            l = (e-1)//2
            degrees = [3]*(b-l)
            low3 = True
            delete = 0
        elif k % 6 in (1, 3):
            assert S in (0, 2)
            l = e//2
            degrees = [3]*(b-l)
            degrees[0] += S//2 + 1
            delete = l
        elif k % 6 == 5:
            assert S == 4
            l = (e-2)//2
            degrees = [3]*(b-l)
            degrees[0] += 1
            hh = (0, 1)
            low3 = True
            delete = 0
        else:
            raise AssertionError((k, M, S))
    assert len(degrees) >= 3
    edges = []
    if hh:
        u, v = hh
        edges.append((l+u, l+v))
        degrees[u] -= 1
        degrees[v] -= 1
    first = 0
    if low3:
        ids = special or tuple(i for i, d in enumerate(degrees) if d > 0)[:3]
        assert len(set(ids)) == 3
        for i in ids:
            assert degrees[i] > 0
            edges.append((0, l+i))
            degrees[i] -= 1
        first = 1
    assert sum(degrees) == 2*(l-first)
    assert max(degrees) <= l-first
    heap = [(-d, i) for i, d in enumerate(degrees) if d]
    heapify(heap)
    for u in range(first, l):
        d1, v1 = heappop(heap)
        d2, v2 = heappop(heap)
        assert d1 < 0 and d2 < 0 and v1 != v2
        edges.extend(((u, l+v1), (u, l+v2)))
        if d1 < -1:
            heappush(heap, (d1+1, v1))
        if d2 < -1:
            heappush(heap, (d2+1, v2))
    assert not heap
    assert len(edges) == k+(delete is not None)
    return edges, delete


def witness(k, M):
    assert k >= 30 and 5*M >= 4*k
    n = 2*M+1
    E = {(a,b) for a in range(M) for b in range(M,n)}
    if M >= (5*k+3)//6:
        q = (k+1)//2
        H = {(u,v) for u in (0,1) for v in range(2,q+2)}
        if k % 2:
            H.remove((1, q+1))
        assert max(v for _,v in H) < M
        E.update(H)
    else:
        H, deleted = reverse_internal(k,M)
        E.update((M+u,M+v) for u,v in H)
        if deleted is not None:
            E.remove((0,M+deleted))
    assert len(E) == M*(M+1)+k
    return n,E


def measure(n,E):
    N=[set() for _ in range(n)]
    for a,b in E:
        assert a != b
        N[a].add(b)
        N[b].add(a)
    d=list(map(len,N))
    P=R2=0
    for a in range(n):
        lo=sum(d[b]<d[a] for b in N[a])
        hi=sum(d[b]>d[a] for b in N[a])
        tie=d[a]-lo-hi
        P+=lo*hi+tie*(lo+hi)+tie*(tie-1)//2
        R2+=tie
    assert R2%2==0
    return P,R2//2


if __name__ == '__main__':
    count=0
    for k in range(30,151):
        M0=(5*k+3)//6
        for M in range((4*k+4)//5,M0+1):
            n,E=witness(k,M)
            assert measure(n,E)==(expected(k,M),0),(k,M,measure(n,E),expected(k,M))
            count+=1
    print(f'{count} literal simple-graph witnesses passed (k=30..150).')
