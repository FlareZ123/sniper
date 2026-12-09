#!/usr/bin/env python3
"""Exact standard-library certificate for the all-length tube comparison."""
from itertools import product

NEG = -10**9


def mul(A, B):
    """Max-plus product, with genuinely absorbing minus infinity."""
    C = [[NEG] * len(B[0]) for _ in A]
    for i, row in enumerate(A):
        for h, a in enumerate(row):
            if a == NEG:
                continue
            for j, b in enumerate(B[h]):
                if b != NEG:
                    C[i][j] = max(C[i][j], a+b)
    return C


def powers(M, length):
    n = len(M)
    P = [[[0 if i == j else NEG for j in range(n)] for i in range(n)]]
    for _ in range(length):
        P.append(mul(P[-1], M))
    return P


def valid(a, b, c, cap, port, ext, cyc):
    # a,c: adjacent rail masks. b: current rails and hub(s).
    for v in range(5 if cap else 4):
        x = b >> v & 1
        if v < 3:
            d = (a >> v & 1)+(c >> v & 1)+(b >> 3 & 1)+(b >> 4 & 1)
            if cap and v == port:
                d += (ext & 1)-(b >> 3 & 1)
        elif v == 3:
            d = (b & 7).bit_count()
            if cap:
                d += (ext >> 1 & 1)-(b >> port & 1)
        else:
            d = (b & 7).bit_count()
        if cyc:
            if x and d != 2:
                return False
        elif d < 1+x:
            return False
    return True


def bulk(cyc):
    M = [[NEG]*64 for _ in range(64)]
    for a, b, c, h in product(range(8), range(8), range(8), range(2)):
        s = b+8*h
        if valid(a, s, c, False, 0, 0, cyc):
            w = s.bit_count()*(1 if cyc else -1)
            M[8*a+b][8*b+c] = max(M[8*a+b][8*b+c], w)
    return M


def cap(port, cyc, right=False):
    X = [[NEG]*64 for _ in range(16)]
    for mask, e, c in product(range(32), range(4), range(8)):
        p = (mask >> port & 1)+2*(mask >> 3 & 1)
        if valid(0, mask, c, True, port, e, cyc):
            w = mask.bit_count()*(1 if cyc else -1)
            i, j = 4*p+e, 8*(mask & 7)+c
            X[i][j] = max(X[i][j], w)
    if not right:
        return X
    return [[X[i][8*b+a] for i in range(16)] for a,b in product(range(8), repeat=2)]


def table(P, k, j, cyc):
    return mul(mul(cap(0,cyc), P[k-2]),cap(j,cyc,True))


def get(T, p, e):
    return T[4*(p & 3)+(e & 3)][4*(p >> 2)+(e >> 2)]


def Cvalue(T, q, color):
    return max(get(T,p,q) for p in range(16) if p&q == q and p&~(q|color) == 0)


def averages(C,D,k):
    a = 5 if k%2 else 9
    colors = [a,15^a]
    csum = sum(Cvalue(C,q,z) for q in range(16) if q.bit_count()%2 == 0 for z in colors)
    f = [min(-get(D,p,q) for p in range(16) if p&q == q) for q in range(16)]
    assert all(v < -NEG for v in f)
    assert all(Cvalue(C,q,z) != NEG for q in range(16) if q.bit_count()%2 == 0 for z in colors)
    dsums = [sum(f[q] for q in range(16) if q.bit_count()%2 == t) for t in (0,1)]
    return csum, *dsums


def direct(k, j):
    # Independent graph-level mask enumeration, no layer recurrence.
    rails = [[3*i+r for r in range(3)] for i in range(k)]
    hub = [3*k+i for i in range(k)]
    n = 4*k+2
    edges = [(rails[i][r],rails[i+1][r]) for i in range(k-1) for r in range(3)]
    edges += [(rails[i][r],hub[i]) for i in range(k) for r in range(3)]
    edges += [(rails[0][r],n-2) for r in range(3)] + [(rails[-1][r],n-1) for r in range(3)]
    ports = [rails[0][0],hub[0],rails[-1][j],hub[-1]]
    edges.remove((ports[0],ports[1])); edges.remove((ports[2],ports[3]))
    adj = [0]*n
    for u,v in edges:
        adj[u] |= 1<<v; adj[v] |= 1<<u
    ix = {v:i for i,v in enumerate(ports)}
    C = [[NEG]*16 for _ in range(16)]; D = [[NEG]*16 for _ in range(16)]
    for s in range(1<<n):
        p = sum((s>>v&1)<<i for i,v in enumerate(ports)); w=s.bit_count()
        d = [(s&a).bit_count() for a in adj]
        cc = all(not (s>>v&1) or d[v]==2 for v in range(n) if v not in ix)
        dd = all(d[v]>=1+(s>>v&1) for v in range(n) if v not in ix)
        if not (cc or dd):
            continue
        for e in range(16):
            row,col = 4*(p&3)+(e&3),4*(p>>2)+(e>>2)
            if cc and all(not (p>>i&1) or d[v]+(e>>i&1)==2 for i,v in enumerate(ports)):
                C[row][col] = max(C[row][col],w)
            if dd and all(d[v]+(e>>i&1)>=1+(p>>i&1) for i,v in enumerate(ports)):
                D[row][col] = max(D[row][col],-w)
    return C,D


def run():
    PC, PD = powers(bulk(True),14), powers(bulk(False),14)
    nc = nd = 0
    for i,j in product(range(64),repeat=2):
        if PC[2][i][j] != NEG:
            assert PC[5][i][j] >= PC[2][i][j]+6
            nc += 1
        if PD[8][i][j] == NEG:
            assert PD[14][i][j] == NEG
        else:
            assert PD[14][i][j] == PD[8][i][j]-12
            nd += 1
    S = [s for s in range(64) if PC[6][s][s] >= 18]
    assert S == [29,30,43,46,51,53,63]
    print('bulk certificates:', nc, nd, 'critical states:', S)
    print('k type 16*A_C 8*A_D_even 8*A_D_odd 16*(A_C-A_D_odd)')
    pumped = 0
    for k in range(2,16):
        for j in (0,1):
            C,D = table(PC,k,j,True),table(PD,k,j,False)
            if k<=3:
                assert (C,D)==direct(k,j)
            ac,de,do = averages(C,D,k)
            assert de-do<8
            if k==2 and j==0:
                assert ac-2*do == -24
            else:
                assert ac-2*do >= 8*max(0,k-4)
            print(k,j,ac,de,do,ac-2*do)
            if k>=10:
                t = k-2
                L,R = cap(0,True),cap(j,True,True)
                W = [[NEG]*16 for _ in range(16)]
                for h in range(t+1):
                    X = mul(L,PC[h]); Y=mul(PC[t-h],R)
                    Z = mul([[row[s] for s in S] for row in X],[Y[s] for s in S])
                    W = [[max(x,y) for x,y in zip(r,z)] for r,z in zip(W,Z)]
                a = 5 if k%2 else 9
                for q,z in product((5,6,9,10),(a,15^a)):
                    assert Cvalue(W,q,z)==Cvalue(C,q,z)
                    pumped+=1
    assert pumped==96
    print('PASS: 4 direct tables, 28 base tube cases, 96 critical-path certificates.')


if __name__ == '__main__':
    run()
