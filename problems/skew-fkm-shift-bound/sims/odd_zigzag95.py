"""Compressed integral word witnesses for odd alternating fences.
Run: python3 odd_zigzag95.py 50
All arithmetic is exact. Each Node is the evaluated polynomial of a
nonnegative integer sum of degree-d shifted products, with cap a.
The recursive witness DAG is not flattened (it has Euler-many words).
"""
from dataclasses import dataclass
from math import comb, factorial
from zigzag_cap95 import values, interpolate
import sys

@dataclass(frozen=True)
class Node:
    c: tuple
    d: int
    a: int

    @staticmethod
    def linear(a):
        assert a >= 0 and isinstance(a, int)
        return Node((a, 1), 1, a)

    def __mul__(self, other):
        c = [0] * (self.d + other.d + 1)
        for i, x in enumerate(self.c):
            for j, y in enumerate(other.c):
                c[i+j] += x*y
        return Node(tuple(c), self.d+other.d, max(self.a, other.a))

    def __add__(self, other):
        assert self.d == other.d
        return Node(tuple(x+y for x,y in zip(self.c,other.c)),
                    self.d, max(self.a,other.a))

    def scale(self, k):
        assert k >= 0 and isinstance(k,int)
        return Node(tuple(k*x for x in self.c), self.d, self.a)


def witnesses(M):
    T = Node.linear(0)
    S = Node.linear(1)
    U = T*S
    L = T+S
    Q = L*L
    O = [None,U]
    for m in range(2,M+1):
        R = Node.linear(m//2)+Node.linear((m+1)//2)
        W = R*R+(T*T).scale(4*m-4)
        assert W.c == (m*m,4*m,4*m) and W.a == (m+1)//2
        P = W*O[m-1]
        for j in range(1,(m-1)//2+1):
            k = m-1-j
            B = comb(2*m,2*j+1)
            if j == k:
                assert B % 2 == 0
                B //= 2
            else:
                assert B == comb(2*m,2*k+1)
            P = P+(Q*O[j]*O[k]).scale(B)
        assert P.d == 2*m and P.a <= (m+1)//2
        O.append(P)
    return [None]+[L*O[m] for m in range(1,M+1)]


def main(M):
    P = witnesses(M)
    V = values(2*M+1)
    count = 0
    for m in range(1,M+1):
        n = 2*m+1
        assert P[m].c == tuple(interpolate(V[n])), m
        # All coefficients independently checked by interpolation at 0,...,n.
        assert sum(P[m].c) == factorial(n)
        count += n+1
    print('Odd normalized integer cap witnesses:', M)
    print('Independent weak-map interpolation sample values:', count)
    print('Largest n:', 2*M+1, 'cap:', P[-1].a)

if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 50)
