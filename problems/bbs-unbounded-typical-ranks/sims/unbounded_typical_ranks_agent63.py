#!/usr/bin/env python3
"""Exact GF(2) replay of deterministic normal-span certificates.
The real obstruction, upper bound and all-order proof are in the manuscript.
A full GF(2) normal rank also certifies full rational normal rank.
"""
from math import isqrt


def rank2(vectors):
    pivots = {}
    for z in vectors:
        while z:
            h = z.bit_length() - 1
            if h in pivots:
                z ^= pivots[h]
            else:
                pivots[h] = z
                break
    return len(pivots)


def bits(z):
    while z:
        low = z & -z
        yield low.bit_length() - 1
        z ^= low


def tensor(u, v, r):
    return sum(v << (i*r) for i in bits(u))


def certificate(J, q):
    a, d = 2*J-q, 2*q-3*J
    assert a >= 0 and d >= 0 and 3*a+2*d == q and 2*a+d == J
    e = [1 << i for i in range(q)]
    A, B, C = e[:a], e[a:2*a], e[2*a:3*a]
    X, Y = e[3*a:3*a+d], e[3*a+d:]
    Z = [x ^ y for x,y in zip(X,Y)]
    big = [A+B+X, A+C+Y, B+C+Z]
    singles = [(x,y) for x in X for y in Y][:J]
    singles += [(0,0)]*(J-len(singles))
    U = sum(big, [])+[x for x,y in singles]
    V = sum(big, [])+[y for x,y in singles]
    assert len(U) == len(V) == 4*J
    assert rank2(U) == rank2(V) == q
    big_tensors = [tensor(u,v,q) for B in big for u in B for v in B]
    base_rank = rank2(big_tensors)
    assert base_rank == q*q-d*d, (J,q,base_rank)
    full_rank = rank2(big_tensors+[tensor(u,v,q) for u,v in singles])
    assert full_rank == q*q-max(0,d*d-J), (J,q,full_rank)
    return full_rank


def matmul(A,B):
    return [[sum(a*b for a,b in zip(row,col)) for col in zip(*B)] for row in A]


def local_maps():
    # Coordinates (Re z, Im z, Re w, Im w); new x as in proof.
    X = [[1,0,0,0],[0,0,1,0],[0,1,0,1],[0,1,1,0]]
    Xi = [[1,0,0,0],[0,-1,0,1],[0,1,0,0],[0,1,1,-1]]
    I = [[int(i==j) for j in range(4)] for i in range(4)]
    assert matmul(X,Xi)==matmul(Xi,X)==I
    # Row frame E,B for each observed row block at A0.
    B = [[0,-1,0,1],[0,0,1,-1],[1,1,0,0],[1,-1,-1,0]]
    Fs = [matmul([I[i],B[i]],X) for i in range(4)]
    assert Fs == [[[1,0,0,0],[0,1,0,0]],
                  [[0,0,1,0],[0,0,-1,1]],
                  [[0,1,0,1],[1,0,1,0]],
                  [[0,1,1,0],[1,-1,-1,-1]]]
    G = [[[1,0,0,0],[0,1,0,0]],[[0,0,1,0],[0,0,0,1]],
         [[1,0,1,0],[0,1,0,1]],[[1,0,0,-1],[0,1,1,0]]]
    target = [[[1,0],[0,1]],[[1,0],[-1,1]],[[0,1],[1,0]],[[0,1],[1,-1]]]
    assert all(matmul(t,g)==f for t,g,f in zip(target,G,Fs))
    print('PASS exact normalized real maps')


def main():
    local_maps()
    Js = sorted(set(range(1,37)) | {4*t*t for t in range(1,6)})
    for J in Js:
        b,R = 3*J//2,(3*J+isqrt(J))//2
        rank=certificate(J,R)
        assert rank==R*R
        if R<2*J:
            assert certificate(J,R+1)<(R+1)**2
        if J==9:
            assert (4*J-R,4*J-b)==(21,23)
            print('PASS J=9 rank span',rank,'typical ranks 21,22,23')
    print('PASS',len(Js),'all-order formula specializations; deterministic GF(2) witnesses and next-corank deficits')


if __name__ == '__main__':
    main()
