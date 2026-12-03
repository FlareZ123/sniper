from bisect import bisect_right
from collections import deque


def targets(m, limit):
    s = [2**i for i in range(m)]
    while s[-1] <= limit:
        s.append(sum(s[-m:]))
    return s


def greedy(k, s):
    p = [0]*(k+1)
    used = []
    while k:
        j = bisect_right(s, 2*k)-1
        f = s[j]
        assert f > k
        t = f-k-1
        for i in range(t+1, k+1):
            p[i] = f-i
        used.append(j)
        k = t
    return p, used


def unique_graph(k, s):
    p, _ = greedy(k, s)
    inv = [0]*(k+1)
    for i in range(1, k+1):
        inv[p[i]] = i
    adj = [[] for _ in range(k+1)]
    indeg = [0]*(k+1)
    for i in range(1, k+1):
        for f in s:
            y = f-i
            if 1 <= y <= k and y != p[i]:
                j = inv[y]
                adj[i].append(j)
                indeg[j] += 1
    queue = deque(i for i in range(1, k+1) if not indeg[i])
    seen = 0
    while queue:
        i = queue.popleft(); seen += 1
        for j in adj[i]:
            indeg[j] -= 1
            if not indeg[j]:
                queue.append(j)
    return seen == k


def verify(m, limit=1200):
    s = targets(m, 2*limit)
    u = [True] + [unique_graph(k,s) for k in range(1,limit+1)]
    for k in range(1, limit+1):
        j = bisect_right(s,2*k)-1
        if j >= m+1:
            f,g,q = s[j],s[j-1],s[j-m-1]
            t = f-k-1
            pred = k >= g and u[t] and j-m-1 not in greedy(t,s)[1]
            assert u[k] == pred, (m,k,j)
        if u[k]:
            _, chain = greedy(k,s)
            for i,j in enumerate(chain[:-1]):
                if j>=m+2:
                    assert 1 <= j-chain[i+1] <= m
                    assert j-m-1 not in chain[i+1:]
    # Exact integer scale and absence checks for huge sizes,
    # not a construction of their huge matching graphs.
    s = targets(m, 10**80)
    j0=m+1
    seeds={(j0,s[j0]-2,(j0,1))}
    blocks=((2,3,3),(3,2,3)) if m==3 else ((m-1,m),(m,m-1))
    for n in range(1,9):
        new=set()
        for j,k,chain in seeds:
            for block in blocks:
                a,t,used=j,k,chain
                for d in block:
                    j2=a+d; f=s[j2]; k2=f-1-t
                    assert s[j2-1] <= k2 and f<=2*k2<s[j2+1]
                    assert j2-m-1 not in used
                    a,t,used=j2,k2,(j2,)+used
                new.add((a,t,used))
        seeds=new
        assert len({k for j,k,c in seeds}) == 2**n
        assert len({j for j,k,c in seeds}) == 1
    print(f'm={m}: exact graph checks k<= {limit}; {sum(u)-1} unique; tower levels 1..8 verified')


if __name__=='__main__':
    for m in range(3,7):
        verify(m)
