#!/usr/bin/env python3
"""Exact finite checks for Agent 4's repeated-port reduction and local obstruction."""
from itertools import product, combinations
from collections import deque


def rounding_checks():
    ncases = none = one = 0
    for groups in [((0, 0), (1, 1)), ((0, 0), (1, 2))]:
        n = max(sum(groups, ())) + 1
        roots = sum(groups, ())
        wt = [roots.count(i) for i in range(n)]
        # Territory record: root color, whether some vertex of other color exists.
        for records in product(product(range(2), range(2)), repeat=n):
            col = [x[0] for x in records]
            split = [x[1] for x in records]
            whole = {col[i] for i in range(n) if not split[i]}
            opp_whole = len(whole) == 2
            repeat_partition = any(wt[i] == 2 and all(col[i] != col[j]
                                    for j in range(n) if j != i) for i in range(n))
            for ext in product(product(range(2), range(2), range(2)), repeat=2):
                # Left/right attachment colors, and whether that neighbor is split.
                if any(not s and x != y for x, y, s in ext):
                    continue
                z = sum((x[:2] for x in ext), ())
                neighbor_cost = sum(x[2] for x in ext)
                seams = sum(z[k] != col[v] for k, v in enumerate(roots))
                for c in range(3):
                    if c < sum(split) or (len(set(col)) > 1 and c == 0):
                        continue
                    if (opp_whole or repeat_partition) and c < 2:
                        continue
                    if opp_whole and not neighbor_cost and c + seams < 3:
                        continue
                    if c + seams + neighbor_cost > 2:
                        continue
                    ncases += 1
                    assert not opp_whole
                    def new_crossings(k):
                        return sum(col[v] == z[i] != k for i, v in enumerate(roots))
                    assert min(map(new_crossings, range(2))) <= c
                    none += 1
                    for k in whole:
                        assert new_crossings(k) <= c
                        one += 1
    return ncases, none, one


def square_path(n):
    return [(i, i+j, 1) for i in range(n) for j in (1,2) if i+j<n]


def capacity(edges, side):
    return sum(w for a,b,w in edges if ((side>>a)^(side>>b))&1)


def local_checks():
    count = 0
    for n in range(6,17):
        edges = square_path(n)
        roots = [0,1,n-2,n-1]
        for s in range(1, (1<<n)-1):
            c = capacity(edges,s)
            t = sum((s>>r)&1 for r in roots)
            assert c >= max(3-t, t-1)
            assert c >= 2
            col = [(s>>r)&1 for r in roots]
            if col[0]==col[1]!=col[2]==col[3]:
                assert c>=3
            # Min over colors of the two anchor vertices.
            assert c + (col[0]!=col[1]) + (col[2]!=col[3]) >= 3
            count += 1
        flow = set()
        for i in range(1,n-2):
            cross = {(a,b,w) for a,b,w in edges if a<=i<b}
            assert len(cross)==3
            flow.update(cross)
        assert flow == set(edges)-{(0,1,1),(n-2,n-1,1)}
        for v in range(2,n-2):
            assert len({a if b==v else b for a,b,w in flow if v in (a,b)})==4
    return count


def mincut(n, edges, left, right):
    """Integer augmenting-path max flow with terminal supersource/sink."""
    N=n+2; s=n; t=n+1
    r=[[0]*N for _ in range(N)]
    for a,b,w in edges:
        r[a][b]+=w; r[b][a]+=w
    big=1+sum(w for _,_,w in edges)
    for a in left:r[s][a]=big
    for b in right:r[b][t]=big
    value=0
    while True:
        p=[-1]*N;p[s]=s; q=deque([s])
        while q and p[t]<0:
            a=q.popleft()
            for b,c in enumerate(r[a]):
                if c and p[b]<0:
                    p[b]=a;q.append(b)
        if p[t]<0:return value
        b=t; d=big
        while b!=s:
            a=p[b]; d=min(d,r[a][b]); b=a
        b=t
        while b!=s:
            a=p[b]; r[a][b]-=d; r[b][a]+=d; b=a
        value+=d


def embedded_checks():
    pair_checks=global_checks=bead_checks=0
    for n in range(6,26):
        u,a3,a4,v1,v2,b3,b4,p,q1,q2=range(n,n+10)
        U={u,a3,a4};V={v1,v2,b3,b4}; A=U|V
        B=set(range(n))|{p,q1,q2}
        E=square_path(n)+[(a,b,5) for S in (U,V,{q1,q2}) for a,b in combinations(sorted(S),2)]
        E += [(a3,b3,1),(a4,b4,1),(u,p,1),(p,0,1),(p,1,1),
              (n-2,q1,1),(n-1,q2,1),(q1,v1,1),(q2,v2,1)]
        eggs=[{u,p,0,1},{v1,q1,n-2},{v2,q2,n-1},{a3,b3},{a4,b4}]
        assert sum(map(len,eggs))==len(set.union(*eggs))
        for X in eggs:
            assert X&A
            seen={next(iter(X))}
            while True:
                nex=seen|{b for a,b,w in E if a in seen and b in X}|{a for a,b,w in E if b in seen and a in X}
                if nex==seen:break
                seen=nex
            assert seen==X
        for X,Y in combinations(eggs,2):
            assert mincut(n+10,E,X,Y)>=5
            pair_checks+=1
        for j in range(1,n+10):
            assert mincut(n+10,E,{0},{j})>=3
            global_checks+=1
        BE=[(a,b,w) for a,b,w in E if a in B and b in B]
        for j in range(1,n):
            assert mincut(n+10,BE,{0},{j})>=3
            bead_checks+=1
        mask=lambda S: sum(1<<i for i in S)
        assert capacity(E,mask(B))==3
        assert capacity(BE,mask({p}))==2
        assert capacity(BE,mask({p}|set(range(n))))==2
        L=U|{p}; R=L|set(range(n))
        assert capacity(E,mask(L))==capacity(E,mask(R))==4
        assert not any(X<=L for X in eggs)
        assert any(not (X&L) for X in eggs)
        assert any(X<=R for X in eggs)
        assert all(X&R for X in eggs)
    return pair_checks,global_checks,bead_checks


if __name__=='__main__':
    print('rounding states, no-touch, one-touch:',rounding_checks())
    print('square-path cuts:',local_checks())
    print('embedded pair/global/bead flow checks:',embedded_checks())
