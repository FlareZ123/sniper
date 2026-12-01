"""Direct certificates for the triangle expansion/diamond insertion classification."""
from itertools import combinations


def edge(u, v):
    return tuple(sorted((u, v)))


def insert(n, E, uv):
    u, v = uv
    a, b, c, d = range(n, n+4)
    assert edge(u, v) in E
    F = set(E) - {edge(u, v)}
    F.update(edge(x,y) for x,y in
             [(a,c),(a,d),(b,c),(b,d),(c,d),(u,a),(v,b)])
    return n+4, F


def masks(n, E):
    M = [0]*n
    for u,v in E:
        assert u != v
        M[u] |= 1<<v
        M[v] |= 1<<u
    assert all(x.bit_count() == 3 for x in M)
    return M


def feasible(M, S):
    s = sum(1<<v for v in S)
    return all((s & x).bit_count() <= 1+((s>>v)&1)
               for v,x in enumerate(M))


def exact(n, E):
    M = masks(n, E)
    for k in range(n, -1, -1):
        for S in combinations(range(n), k):
            if feasible(M,S):
                return k


def expanded_F():
    E = set()
    for j in range(3):
        p = list(range(3+3*j, 6+3*j))
        E.update(combinations(p,2))
        E.update(zip(range(3),p))
    return 12,E


def exceptional_E():
    n,E = 4,set(combinations(range(4),2))
    n,E = insert(n,E,(0,2))
    return insert(n,E,(0,3))


def main():
    F=expanded_F()
    E=exceptional_E()
    WF={(0,3):(0,3,4,5,6),(3,4):(0,1,3,4,5)}
    WE={
        (0,1):(0,1,2,3,4),
        (0,4):(0,1,4,8,13),
        (0,8):(0,1,4,8,13),
        (1,2):(0,1,2,3,4),
        (1,3):(0,1,2,3,4),
        (2,3):(0,1,2,4,12),
        (2,5):(0,1,5,8,13),
        (3,9):(0,1,4,9,13),
        (4,6):(0,1,6,8,13),
        (4,7):(0,1,7,8,13),
        (5,6):(1,2,3,6,13),
        (5,7):(1,2,3,7,13),
        (6,7):(0,1,4,6,12),
        (8,10):(0,1,4,10,13),
        (8,11):(0,1,4,11,13),
        (9,10):(1,2,3,10,13),
        (9,11):(1,2,3,11,13),
        (10,11):(0,1,8,10,12),
    }
    assert set(WE)==E[1]
    for G,W in [(F,WF),(E,WE)]:
        assert exact(*G)==3
        for uv,S in W.items():
            assert len(S)==5 and feasible(masks(*insert(*G,uv)),S)
        for uv in G[1]:
            M=masks(*insert(*G,uv))
            assert any(feasible(M,S) for S in combinations(range(16),5))
    print("Both exact base maxima 3; 20 explicit witnesses; all 36 insertions strictly improve.")


if __name__=="__main__":
    main()
