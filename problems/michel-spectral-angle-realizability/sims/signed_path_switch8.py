#!/usr/bin/env python3
"""Exact regression of quarter-turn path exchange certificates; stdlib only."""
from collections import Counter
from itertools import product
import random


def paths(n, edges):
    out = [[] for _ in range(n)]
    for i, (u, v, gain) in enumerate(edges):
        assert 0 <= u < v < n and 0 <= gain < 4
        out[u].append((i, v, gain))
    ans = []
    def dfs(u, key, seq, phase):
        if u == n - 1:
            ans.append((key, tuple(seq), phase % 4))
            return
        for i, v, g in out[u]:
            dfs(v, key + (1 << (2*i)), seq+[v], phase+g)
    dfs(0, 0, [0], 0)
    return ans


def adjacent(a, b):
    # Split the paths at all their common vertices, in the DAG order.
    common = set(a) & set(b)
    def segments(seq):
        start = 0
        for j in range(1, len(seq)):
            if seq[j] in common:
                yield seq[start:j+1]
                start = j
    return sum(x != y for x, y in zip(segments(a), segments(b))) == 1


def polynomials(n, edges):
    ps = paths(n, edges)
    I = [key for key, _, d in ps if d == 1]
    N = [key for key, _, d in ps if d == 2]
    J = [key for key, _, d in ps if d == 3]
    A, B = [], []
    for key, p, d in ps:
        if d != 0:
            continue
        pol = {e for _, q, e in ps if e % 2 and adjacent(p,q)}
        if pol == {1,3}:
            return None
        if pol == {1}:
            A.append(key)
        elif pol == {3}:
            B.append(key)
        else:
            assert not I and not J
    return A,B,I,J,N


def mul(*args):
    # Base-4 edge multiplicities are carry-free for up to three paths.
    return Counter(map(sum, product(*args)))


def check(n, edges):
    data = polynomials(n, edges)
    if data is None:
        return 0
    A,B,I,J,N=data
    assert not (mul(A,J)-mul(N,I))
    assert not (mul(B,I)-mul(N,J))
    return 1


def main():
    # Exhaust every edge either absent or assigned one of four quarter-turn gains.
    cnt = 0
    for n in range(2,5):
        slots = [(u,v) for u in range(n) for v in range(u+1,n)]
        for g in product(range(-1,4),repeat=len(slots)):
            edges=[(u,v,d) for (u,v),d in zip(slots,g) if d>=0]
            cnt+=check(n,edges)
    print('exhaustive no-mixed graphs:',cnt)
    rng=random.Random(81216)
    cnt=0
    for _ in range(100000):
        n=rng.randrange(5,10)
        edges=[(u,v,rng.randrange(4)) for u in range(n) for v in range(u+1,n) if rng.random()<.55]
        cnt+=check(n,edges)
    print('seeded no-mixed graphs:',cnt)
    # 3-by-3 series product (-a-ib+ic)(d-ie+if) with independent path arcs.
    # A=ce, B=bf, I=ae+cd, J=af+bd, N=ad+be+cf.
    a,b,c,d,e,f=[1<<(2*j) for j in range(6)]
    A,B,I,J,N=[c+e],[b+f],[a+e,c+d],[a+f,b+d],[a+d,b+e,c+f]
    coeff=mul(N,I,J); rhs=mul(A,J,J)+mul(B,I,I)
    k=a+b+c+d+e+f
    assert (coeff[k],rhs[k])==(2,4)
    print('triple coefficient conjecture refuted:',coeff[k],rhs[k])
    # Lift the same product to a simple 7-vertex DAG using two-edge branches.
    edges=[(0,1,2),(1,3,0),(0,2,3),(2,3,0),(0,3,1),
           (3,4,0),(4,6,0),(3,5,3),(5,6,0),(3,6,1)]
    data=polynomials(7,edges)
    assert data is not None and [len(x) for x in data]==[1,1,2,2,3]
    ps=paths(7,edges); r=[p for _,p,d in ps if d==0]
    assert len(r)==2 and not adjacent(*r)
    assert check(7,edges)==1
    print('simple-DAG mixed-polarity obstruction: PASS')
    # Arithmetic cube classification, independent of graph enumeration.
    cases=0
    for k in range(1,50):
        for e in range(50):
            if (k+2*e)%4==3 and all(j in (0,k) for j in range(k+1) for h in range(e+1) if (j+2*h)%4==0):
                assert (k==3 and e==0) or (k==1 and e%2==1)
                cases+=1
    print('cube profiles:',cases)


if __name__=='__main__':
    main()
