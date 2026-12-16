#!/usr/bin/env python3
"""Independent exact regression for the rank-sign and modal crossover theorem."""
from math import comb, factorial
from itertools import combinations


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def count(a, b, k):
    if a == 1 or a == b == 2:
        return C(a * b, k)
    if k <= 2:
        return C(a * b, k)
    if a == 2:
        return 2 * C(b, k)
    return (a * C(b, k) + b * C(a, k) + factorial(k) * C(a, k) * C(b, k)
            + C(a, 2) * C(b, 2) * C(4, k))


def sign(x):
    return (x > 0) - (x < 0)


def upper(a):
    return 39 if a == 4 else (a + 1) * factorial(a - 1) + 2 * a + 1


def predicted(a, b, k):
    assert 4 <= a <= b and 0 <= k < b
    if k <= 2:
        return 1
    if k == 3:
        return -1 if (a == 4 and b <= 8) or a == b == 5 else 1
    if k < a:
        return 1 if (a-k)*(b-k) > k+1 else -1
    if k == a:
        return 1 if b > upper(a) else -1
    return sign(b - 2*k - 1)


def prefix(a, b):
    if a == 2:
        return count(a, b, 2)
    return count(a, b, a)


def right(a, b):
    return a * C(b, b//2)


def switch(a):
    lo = 8 if a == 2 else 11 if a == 3 else 2*a + 4
    hi = 8 if a == 2 else 17 if a == 3 else upper(a)
    l, r = lo-1, lo
    while right(a, r) < prefix(a, r):
        assert r < hi
        r = min(hi, 2*r)
    while r-l > 1:
        m = (r+l)//2
        if right(a, m) >= prefix(a, m):
            r = m
        else:
            l = m
    return r, right(a, r) == prefix(a, r)


def metric_counts(a, b):
    # Enumerate maximal forbidden triples from explicit distance matrix,
    # then all subsets. The matrix is independently obtained by BFS.
    n = a*b
    cells = [(i,j) for i in range(a) for j in range(b)]
    adj = [[v for v,(r,s) in enumerate(cells) if r!=i and s!=j]
           for i,j in cells]
    D = []
    for u in range(n):
        d = [-1]*n; d[u]=0; q=[u]
        for v in q:
            for w in adj[v]:
                if d[w]<0:
                    d[w]=d[v]+1; q.append(w)
        D.append(d)
    forbidden=[]
    for t in combinations(range(n),3):
        if any(D[x][z]>=0 and D[x][y]>=0 and D[y][z]>=0 and
               D[x][z]==D[x][y]+D[y][z] for x,y,z in
               (t,(t[1],t[0],t[2]),(t[0],t[2],t[1]))):
            forbidden.append(sum(1<<v for v in t))
    res=[0]*(n+1)
    # Branch on the cells, pruning as soon as a forbidden triple appears.
    def dfs(v,mask,k):
        if v==n:
            res[k]+=1; return
        dfs(v+1,mask,k)
        m=mask|(1<<v)
        if all(m&f!=f for f in forbidden):
            dfs(v+1,m,k+1)
    dfs(0,0,0)
    return res


def main():
    small=0
    for a in range(1,5):
        for b in range(a,19//a+1):
            if a==1 and b>9:
                continue
            assert metric_counts(a,b)==[count(a,b,k) for k in range(a*b+1)]
            small+=1
    checks=0; pairs=0
    for a in range(4,81):
        for b in range(a,251):
            vals=[count(a,b,k) for k in range(b+1)]
            for k,(u,v) in enumerate(zip(vals,vals[1:])):
                assert sign(v-u)==predicted(a,b,k),(a,b,k,u,v)
                checks+=1
            signs=[sign(v-u) for u,v in zip(vals,vals[1:])]
            valley=any(s<0 and 1 in signs[i+1:] for i,s in enumerate(signs))
            assert valley==(2*a+4<=b<=upper(a)),(a,b)
            pairs+=1
    junctions=0
    for a in range(4,101):
        t=upper(a)
        for b in [a+1,2*a+3,2*a+4,t-1,t,t+1,t+2]:
            assert sign(count(a,b,a+1)-count(a,b,a))==predicted(a,b,a)
            junctions+=1
    switches=[]
    for a in range(2,101):
        s,tie=switch(a)
        if a>=3:
            assert right(a,s-1)<prefix(a,s-1)
        assert right(a,s)>=prefix(a,s)
        assert right(a,s+1)>prefix(a,s+1)
        switches.append((a,s,tie))
    print(f'PASS: {small} exact metric cases, {pairs} grids, {checks} signs, {junctions} factorial-scale junctions, {len(switches)} modal switches')
    print('first 19 switches:', switches[:19])
    print('ties in tested switches:', [x for x in switches if x[2]])

if __name__=='__main__':
    main()
