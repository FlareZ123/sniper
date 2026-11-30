#!/usr/bin/env python3
"""Independent exact checks for the beta-model proof review."""
from itertools import combinations
from math import isqrt


def eg_slacks(degree):
    d = sorted(degree, reverse=True)
    prefix = 0
    out = []
    for k, _ in enumerate(d, 1):
        prefix += d[k-1]
        rhs = k*(k-1) + sum(min(k, x) for x in d[k:])
        out.append(rhs-prefix)
    return out


def graph_agent1(m, sparse=False):
    core_n = 4*m
    A = [tuple(range(2*i, 2*i+2)) for i in range(m)]
    B = [tuple(range(2*m+2*i, 2*m+2*i+2)) for i in range(m)]
    edges = {tuple(e) for e in combinations(range(2*m), 2)}
    for i in range(m):
        for j in range(i):
            edges.update((a,b) for a in A[i] for b in B[j])
        edges.update(zip(A[i], B[i]))
    if not sparse:
        edges.remove(tuple(sorted(A[-1])))
        edges.add(tuple(sorted(B[-1])))
        n = core_n
        H, Q = set(), set()
    else:
        L = isqrt(m**3)
        H = {core_n, core_n+1}
        Q = set(range(core_n+2, core_n+2+2*L))
        edges.add(tuple(sorted(H)))
        edges.update(tuple(sorted((v,h))) for v in range(core_n) for h in H)
        edges.update(tuple(sorted((core_n+(q-(core_n+2))//L,q))) for q in Q)
        edges.remove(tuple(sorted(H)))
        edges.add(tuple(sorted((core_n+2,core_n+2+L))))
        n = core_n+2+2*L
    d = [0]*n
    for x,y in edges:
        d[x] += 1
        d[y] += 1
    return edges,d,A,B,H,Q


def verify_agent1(m, sparse=False):
    edges,d,A,B,H,Q = graph_agent1(m,sparse)
    eg = eg_slacks(d)
    assert min(eg)>0, (m,sparse,min(eg))
    assert sum(d)==2*len(edges)
    for k in range(1,m+1):
        S = set(H) | {v for group in A[k-1:] for v in group}
        T = set(Q) | {v for group in B[k-1:] for v in group}
        U = set(range(len(d)))-S-T
        delta = len(S)*(len(S)-1+len(U))-sum(d[v] for v in S)+sum(d[v] for v in T)
        assert delta==4, (m,sparse,k,delta)
    return len(d),sum(d),min(eg)


def graph_agent33_odd(m):
    A = list(range(m))
    B = list(range(m,2*m))
    u = 2*m
    n = 2*m+1
    edges = {tuple(e) for e in combinations(A,2)}
    for i in range(m):
        for j in range(i+1):
            edges.add((A[i],B[j]))
    edges.update((a,u) for a in A[1:])
    edges.add((u,B[-1]))
    edges.remove((A[-1],B[-1]))
    d = [0]*n
    for x,y in edges:
        d[x] += 1
        d[y] += 1
    return edges,d,A,B,[u]


def graph_agent33_even(m):
    A = list(range(m))
    B = list(range(m,2*m))
    U = [2*m,2*m+1]
    n = 2*m+2
    edges = {tuple(e) for e in combinations(A,2)}
    for i in range(m):
        for j in range(i+1):
            edges.add((A[i],B[j]))
    edges.update((a,u) for a in A[1:] for u in U)
    edges.add((U[0],B[-1]))
    edges.remove((A[-1],B[-1]))
    d = [0]*n
    for x,y in edges:
        d[x] += 1
        d[y] += 1
    return edges,d,A,B,U


def verify_agent33(m, even=False):
    build = graph_agent33_even if even else graph_agent33_odd
    edges,d,A,B,U = build(m)
    eg = eg_slacks(d)
    assert min(eg)>0, (m,even,[i+1 for i,x in enumerate(eg) if x==0])
    n = len(d)
    if even:
        assert n==2*m+2 and sum(d)==2*m*m+4*m-4
        assert d[A[0]]==m and d[A[-1]]==2*m
        assert [d[a] for a in A[1:-1]]==[m+i+1 for i in range(2,m)]
        assert [d[u] for u in U]==[m,m-1]
    else:
        assert n==2*m+1 and sum(d)==2*m*m+2*m-2
        assert d[A[0]]==m and d[A[-1]]==2*m-1
        assert [d[a] for a in A[1:-1]]==[m+i for i in range(2,m)]
        assert [d[u] for u in U]==[m]
    assert [d[b] for b in B]==[m-i for i in range(m-1)]+[1]
    assert [d[a] for a in A]==sorted(d[a] for a in A)
    for k in range(2,m+1):
        S=set(A[k-1:])
        T=set(B[k-1:])
        Uset=set(range(n))-S-T
        delta=len(S)*(len(S)-1+len(Uset))-sum(d[v] for v in S)+sum(d[v] for v in T)
        assert delta==1,(m,even,k,delta)
    return n,sum(d),min(eg)


def main():
    dense=[verify_agent1(m,False) for m in range(2,101)]
    sparse=[verify_agent1(m,True) for m in range(2,101)]
    odd=[verify_agent33(m,False) for m in range(2,101)]
    even=[verify_agent33(m,True) for m in range(2,101)]
    print(f"Agent 1 dense: {len(dense)} cases, min strict EG slack={min(x[2] for x in dense)}, cut slack=4")
    print(f"Agent 1 sparse: {len(sparse)} cases, min strict EG slack={min(x[2] for x in sparse)}, cut slack=4")
    print(f"Agent 33 odd: {len(odd)} cases, min strict EG slack={min(x[2] for x in odd)}, cut slack=1 for k=2..m")
    print(f"Agent 33 even: {len(even)} cases, min strict EG slack={min(x[2] for x in even)}, cut slack=1 for k=2..m")
    print(f"Agent 33 endpoints m=100: odd (n,M)={odd[-1][:2]}, even (n,M)={even[-1][:2]}")


if __name__ == "__main__":
    main()
