#!/usr/bin/env python3
"""Exact diagnostics for A75 partial folding and penultimate correction.
No external packages; graph families plus all 4-by-4 small block patterns.
"""
from collections import deque
from itertools import permutations, combinations
from random import Random


def matching(A, B, E):
    """Maximum cardinality of literal bipartite graph."""
    adj = {u: [v for v in B if (u, v) in E] for u in A}
    match = {}
    def add(u, seen):
        for v in adj[u]:
            if v in seen:
                continue
            seen.add(v)
            if v not in match or add(match[v], seen):
                match[v] = u
                return True
        return False
    return sum(add(u, set()) for u in A)


def support(E):
    return {u for u, v in E}, {v for u, v in E}


def supported(E):
    A, B = support(E)
    return len(A) == len(B) == matching(A, B, E)


def assignment(W):
    """Exact clipped maximum-weight matching via full permutations."""
    n = len(W)
    return max(sum(max(0, W[i][p[i]]) for i in range(n))
               for p in permutations(range(n)))


def formula(W, m, p):
    """Middle vertices first, plus vertices last; input omits geodesics."""
    M, P = set(range(m)), set(range(m, m+p))
    E = {(i,j) for i in M for j in M if W[i][j] == 1}
    Z = {(i,j) for i in P for j in P if W[i][j] == 2}
    if not supported(Z):
        return None
    AL, AR = support(E)
    ZL, ZR = support(Z)
    RL, RR = P-ZL, P-ZR
    h = len(RL)
    assert h == len(RR)
    assert all(W[i][j] == 1 for i in RL for j in RR)
    ML = {(i,j) for i in M for j in RR if W[i][j] == 1}
    MR = {(i,j) for i in RL for j in M if W[i][j] == 1}
    nl = matching(M, M|RR, E|ML)
    nr = matching(M|RL, M, E|MR)
    ans = 2*len(ZL)+h+min(nl,nr)
    if supported(E):
        bl = matching(M-AL, RR, ML)
        br = matching(RL, M-AR, MR)
        assert nl == len(AL)+bl and nr == len(AR)+br
        assert ans == 2*len(ZL)+h+len(AL)+min(bl,br)
        return ans, min(bl,br)
    return ans, None


def small_block_tests():
    count = both = strict = 0
    # Bits: M-M edges, P-P zeros, and the two mixed rectangles.
    for bits in range(1 << 16):
        W = [[0]*4 for _ in range(4)]
        for i in range(4):
            for j in range(4):
                bit = (bits >> (4*i+j)) & 1
                W[i][j] = 1+bit if i>=2 and j>=2 else bit
        result = formula(W, 2, 2)
        if result is None:
            continue
        ans, delta = result
        assert ans == assignment(W), (W, result)
        count += 1
        both += delta is not None
        strict += delta is not None and delta > 0
    rng = Random(7514262)
    random_checked = 0
    for _ in range(3000):
        m, p = rng.randrange(1,4), rng.randrange(1,4)
        n = m+p
        W = [[(rng.randrange(1,3) if i>=m and j>=m else rng.randrange(2))
              for j in range(n)] for i in range(n)]
        result = formula(W,m,p)
        if result is not None:
            assert result[0] == assignment(W)
            random_checked += 1
    assert strict > 0
    return count, both, strict, random_checked


def bfs(A, x):
    D = {x: 0}
    q = deque([x])
    while q:
        u = q.popleft()
        for v in A[u]:
            if v not in D:
                D[v] = D[u]+1
                q.append(v)
    assert len(D) == len(A)
    return D


def graph(vertices, edges):
    A = {v:set() for v in vertices}
    for u,v in edges:
        A[u].add(v)
        A[v].add(u)
    return A


def cycle(n):
    return graph(range(n), [(i,(i+1)%n) for i in range(n)])


def dodecahedron():
    return graph(range(20), [(i,(i+1)%10) for i in range(10)] +
                 [(i,10+i) for i in range(10)] +
                 [(10+i,10+(i+2)%10) for i in range(10)])


def doubled_odd(k):
    n = 2*k+1
    S = {sum(1<<j for j in s) for s in combinations(range(n), k)}
    T = {sum(1<<j for j in s) for s in combinations(range(n), k+1)}
    return graph(S|T, [(x,x|(1<<j)) for x in S for j in range(n) if not x&(1<<j)])


def radial(A, dist, x, y):
    d=dist(x,y)
    return tuple({u for u in A[x] if dist(u,y)==d+i} for i in (-1,0,1))


def witnesses(L, R, dist, d):
    _, ML, PL = L
    _, MR, PR = R
    E = {(u,w) for u in ML for w in MR if dist(u,w)==d-1}
    Z = {(u,w) for u in PL for w in PR if dist(u,w)==d}
    ZL,ZR = support(Z)
    RL,RR = PL-ZL,PR-ZR
    J = {(u,w) for u in RL for w in RR if dist(u,w)==d+1}
    return E,Z,J,RL,RR


def graph_tests():
    graphs = [cycle(2*D) for D in range(3,27)] + [dodecahedron()] + [doubled_odd(k) for k in range(1,5)]
    pairs=penultimate=partial=changed=terminal=0
    for A in graphs:
        allD={x:bfs(A,x) for x in A}
        dist=lambda x,y:allD[x][y]
        D=max(max(row.values()) for row in allD.values())
        e=D//2
        # All actual antipodal fibers; verify the fold is the literal graph metric.
        F={x:frozenset(v for v in A if dist(x,v) in (0,D)) for x in A}
        assert all(F[v]==F[x] for x in A for v in F[x])
        Q=graph(set(F.values()), [(F[x],F[y]) for x in A for y in A[x]])
        QD={x:bfs(Q,x) for x in Q}
        fd=lambda x,y:min(dist(x,y),D-dist(x,y))
        assert all(QD[F[x]][F[y]]==fd(x,y) for x in A for y in A)
        x=next(iter(A))
        # Every y within half the diameter, not just a single distance representative.
        for y in A:
            d=dist(x,y)
            if not 1<=d<=e: continue
            pairs+=1
            L,R=radial(A,dist,x,y),radial(A,dist,y,x)
            Lq,Rq=radial(A,fd,x,y),radial(A,fd,y,x)
            E,Z,J,RL,RR=witnesses(L,R,dist,d)
            Eq,Zq,Jq,RLq,RRq=witnesses(Lq,Rq,fd,d)
            if d<=e-2:
                assert (E,Z,J,RL,RR)==(Eq,Zq,Jq,RLq,RRq)
            if D%2 and d==e-1:
                penultimate+=1
                assert E==Eq and Z==Zq
                assert Jq=={(u,v) for u in RL for v in RR}
                partial+=len(RL)>0
                changed+=J!=Jq
                M1=sorted(Lq[1]);M2=sorted(Rq[1]);P1=sorted(Lq[2]);P2=sorted(Rq[2])
                assert len(M1)==len(M2) and len(P1)==len(P2)
                W=[[fd(u,y)+fd(x,w)-d-fd(u,w) for w in M2+P2] for u in M1+P1]
                result=formula(W,len(M1),len(P1))
                assert result is not None and result[0]==assignment(W)
            if d==e:
                terminal+=1
                if D%2:
                    assert Eq & {(u,v) for u in L[1] for v in R[1]} == E
                    assert not any((u in L[1]) != (v in R[1]) for u,v in Eq)
                    assert matching(L[2],R[2],Eq)==len(L[2])
                else:
                    assert Eq=={(u,v) for u in L[1] for v in R[1] if dist(u,v) in (e-1,e+1)}
            if D%2==0 and d==e-1:
                assert E==Eq and matching(Lq[2],Rq[2],Zq)==len(Lq[2])
    assert partial and changed
    return pairs,penultimate,partial,changed,terminal


def color_obstruction():
    E0={(0,0),(2,1)}
    E1={(1,0),(2,2)}
    assert supported(E0) and supported(E1)
    assert matching(range(3),range(3),E0|E1)==2
    assert support(E0|E1)==(set(range(3)),set(range(3)))


if __name__=='__main__':
    print('abstract zero-Hall, both-Hall, strict correction, random:',small_block_tests())
    print('literal folded pairs, odd penultimate, nonempty residual, changed residual graph, terminal:',graph_tests())
    color_obstruction()
    print('two-color abstract obstruction PASS')
