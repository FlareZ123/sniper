#!/usr/bin/env python3
"""Exhaustive necessary-condition cores for maximal-horizontal trace shear.
Run with Python 3; no dependencies. Finite-field encoding: base-three coefficients.
"""
from itertools import product


def run(h):
    q = 3**h
    m = q//3
    mod = {2: [1, 0, 1], 3: [1, -1, 0, 1]}[h]
    def vec(x): return [(x//3**i)%3 for i in range(h)]
    def enc(v): return sum((x%3)*3**i for i,x in enumerate(v))
    def add(a,b): return enc([x+y for x,y in zip(vec(a),vec(b))])
    def neg(a): return enc([-x for x in vec(a)])
    def mul(a,b):
        v = [0]*(2*h-1)
        for i,x in enumerate(vec(a)):
            for j,y in enumerate(vec(b)): v[i+j] += x*y
        for k in range(2*h-2,h-1,-1):
            for j in range(h): v[k-h+j] -= v[k]*mod[j]
        return enc(v[:h])
    def power(a,n):
        r = 1
        while n:
            if n&1: r=mul(r,a)
            n//=2; a=mul(a,a)
        return r
    def trace(a):
        r=0
        for i in range(h): r=add(r,power(a,3**i))
        assert 0<=r<3
        return r
    assert all(power(a,q-1)==1 for a in range(1,q))
    M = [[mul(a,b) for b in range(q)] for a in range(q)]
    P = [[add(a,b) for b in range(q)] for a in range(q)]
    D = [[P[a][neg(b)] for b in range(q)] for a in range(q)]
    T = [trace(a) for a in range(q)]
    C = [[a for a in range(q) if T[a]==i] for i in range(3)]
    assert all(len(c)==m for c in C)
    S = {M[a][a] for a in range(q) if T[a]}
    assert len(S)==m

    def search(groups, bad_target=None, forward=False):
        # group: (b, A, tuple of allowed endpoint digit pairs)
        n = len(groups)
        dom = []
        for b,A,uv in groups:
            v = [(c0,c1,P[D[c1][c0]][b],u==2 and v==2)
                 for u,v in uv for c0,c1 in product(C[u],C[v])]
            assert all(T[l]==A for c0,c1,l,bad in v)
            dom.append(v)
        # Normalize the first curve in each allowed trace type using K translations.
        first = [i for i,(c0,c1,l,bad) in enumerate(dom[0])
                 if c0==C[T[c0]][0] and c1==C[T[c1]][0]]
        masks = [[None]*n for _ in range(n)]
        for i in range(n):
            for j in range(i+1,n):
                db = D[groups[i][0]][groups[j][0]]
                assert db!=0  # all cores use distinct slopes
                arr=[]
                for c0,c1,l,bad in dom[i]:
                    mask=0
                    for k,(e0,e1,w,bad2) in enumerate(dom[j]):
                        dl=D[l][w]
                        delta=P[M[dl][dl]][M[db][D[c0][e0]]]
                        if delta in S: mask |= 1<<k
                    arr.append(mask)
                masks[i][j]=arr
        def bits(mask):
            while mask:
                b=mask&-mask
                yield b.bit_length()-1
                mask-=b
        counts=[0]*n
        def dfs(i,ds,bad):
            if i==n:
                raise AssertionError('necessary-condition assignment survives')
            for k in bits(ds[i]):
                b=bad+dom[i][k][3]
                if bad_target is not None and not b<=bad_target<=b+n-i-1: continue
                counts[i]+=1
                dd=ds.copy()
                for j in range(i+1,n): dd[j]&=masks[i][j][k]
                if forward and any(not dd[j] for j in range(i+1,n)): continue
                dfs(i+1,dd,b)
        ds=[(1<<len(v))-1 for v in dom]
        ds[0]=sum(1<<k for k in first)
        dfs(0,ds,0)
        return counts

    b_values = [3,6] if h==2 else [11,12,13,14,15,16,17]
    core=[(0,1,((1,2),))]
    for b in b_values:
        assert T[b] in (0,2)
        core.append((b,2,((2,1),) if T[b]==0 else ((1,1),)))
    counts=search(core)
    assert counts==({2:[1,3,0],3:[1,33,342,1117,1326,300,14,0]}[h])
    print(q,'distinct core',counts)
    if h==3:
        core=[(b,2,((1,1),(2,2))) for b in C[2]]
        counts=search(core,7,True)
        assert counts==[2,108,2007,8910,7668,1206,108,18,0]
        print(q,'seven-double G3 core',counts)


if __name__=='__main__':
    run(2)
    run(3)
