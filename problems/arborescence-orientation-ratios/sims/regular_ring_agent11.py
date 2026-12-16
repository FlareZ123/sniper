"""Exact replay of the four-regular two-path module and strengthened comparison."""
from fractions import Fraction as F
from triangle_ring_agent11 import det, arbs

P = (0, 1, 2, 3, 4, 5)
Q = (0, 2, 4, 1, 3, 5)


def arcs_for_paths(p, q, same):
    return list(zip(p, p[1:])) + list(zip(q, q[1:]) if same else zip(q[1:], q))


def module(same):
    A = [[0]*6 for _ in range(6)]
    for i, j in arcs_for_paths(P, Q, same):
        A[i][i] += 1
        A[i][j] -= 1
    delta = det([r[1:5] for r in A[1:5]])
    tau = det([r[:5] for r in A[:5]])
    return delta, tau


def ring(k, same):
    arcs = []
    for i in range(k):
        label = [5*i+j for j in range(5)] + [5*((i+1)%k)]
        p = [label[j] for j in P]
        q = [label[j] for j in Q]
        arcs += arcs_for_paths(p, q, same)
    assert len({tuple(sorted(e)) for e in arcs}) == len(arcs)
    assert all(sum(x==i for x,y in arcs)==sum(y==i for x,y in arcs)==2 for i in range(5*k))
    return arcs


def main():
    assert module(True)==(11,22)
    assert module(False)==(11,5)
    for k in range(3,13):
        assert arbs(5*k,ring(k,True))==22**k//2
        assert arbs(5*k,ring(k,False))==11*k*5**(k-1)
    c=F(22,5)**12*F(4419,6000)**60*F(13,9)**5
    assert c>1
    assert c**7 > (F(154,75)*F(1000,999)**4)**12
    assert F(4419,1000)**11>1000
    print('Module determinants, 20 exact ring orientations, rational threshold: PASS')


if __name__=='__main__':
    main()
