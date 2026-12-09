"""Exact E and E* for alternating standard binary F/N phases.

F(p,r): 0->0^p1, 1->0^r, p>=r>=1.
N(p,r): 0->0^p1, 1->0^r1, p>r>=1.

All comparisons use rational arithmetic and exact signs in a real quadratic
field. The finite tail bound is proved in simple_nonsimple_phase_pairs.md.
There is no floating-point stopping criterion and no arbitrary search cutoff.
"""

from dataclasses import dataclass
from fractions import Fraction as F
from functools import total_ordering
from math import sqrt
import json


@total_ordering
@dataclass(frozen=True, eq=False)
class Quad:
    a: F
    b: F
    disc: int

    def __post_init__(self):
        object.__setattr__(self, 'a', F(self.a))
        object.__setattr__(self, 'b', F(self.b))

    def cast(self, x):
        if isinstance(x, Quad):
            assert x.disc == self.disc
            return x
        return Quad(F(x), F(0), self.disc)

    def __add__(self, x):
        x = self.cast(x)
        return Quad(self.a+x.a, self.b+x.b, self.disc)

    __radd__ = __add__

    def __neg__(self):
        return Quad(-self.a, -self.b, self.disc)

    def __sub__(self, x):
        return self+-self.cast(x)

    def __rsub__(self, x):
        return self.cast(x)+-self

    def __mul__(self, x):
        x = self.cast(x)
        return Quad(self.a*x.a+self.b*x.b*self.disc,
                    self.a*x.b+self.b*x.a, self.disc)

    __rmul__ = __mul__

    def __truediv__(self, x):
        x = self.cast(x)
        norm = x.a*x.a-x.b*x.b*self.disc
        if not norm:
            raise ZeroDivisionError
        return self*Quad(x.a/norm, -x.b/norm, self.disc)

    def __rtruediv__(self, x):
        return self.cast(x)/self

    def __pow__(self, n):
        if n < 0:
            return (1/self)**(-n)
        value, base = self.cast(1), self
        while n:
            if n & 1:
                value *= base
            base *= base
            n >>= 1
        return value

    def sign(self):
        a, b = self.a, self.b
        if not b:
            return (a > 0)-(a < 0)
        if not a:
            return (b > 0)-(b < 0)
        if (a > 0) == (b > 0):
            return 1 if a > 0 else -1
        difference = a*a-b*b*self.disc
        if not difference:
            return 0
        winner = a if difference > 0 else b
        return 1 if winner > 0 else -1

    def __eq__(self, x):
        return (self-self.cast(x)).sign() == 0

    def __lt__(self, x):
        return (self-self.cast(x)).sign() < 0

    def __abs__(self):
        return self if self.sign() >= 0 else -self

    def __float__(self):
        return float(self.a)+float(self.b)*sqrt(self.disc)

    def __str__(self):
        if not self.b:
            return str(self.a)
        return f'{self.a} + ({self.b})*sqrt({self.disc})'


I = ((1, 0), (0, 1))


def mm(A, B):
    return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)) for i in range(2))


def mv(A, v):
    return tuple(sum(A[i][j]*v[j] for j in range(2)) for i in range(2))


def mpow(A, n):
    value = I
    while n:
        if n & 1:
            value = mm(value, A)
        A = mm(A, A)
        n >>= 1
    return value


def add(v, w):
    return tuple(x+y for x, y in zip(v, w))


def inverse(A):
    a, b = A[0]; c, d = A[1]
    det = a*d-b*c
    return ((F(d, det), F(-b, det)), (F(-c, det), F(a, det)))


def exact_exponents(phase0, phase1):
    phases = phase0, phase1
    for p, r, epsilon in phases:
        if not (epsilon in (0, 1) and p >= r >= 1 and (not epsilon or p > r)):
            raise ValueError(f'Invalid phase {p,r,epsilon}')
    matrices = [((p, r), (1, epsilon)) for p, r, epsilon in phases]
    offsets = [(p, 0) if not epsilon else (2*r, 1) for p, r, epsilon in phases]
    K = [p+(1-epsilon)*r-1 for p, r, epsilon in phases]
    A, A1 = matrices
    M = mm(A, A1)
    h = add(offsets[0], mv(A, offsets[1]))
    w = mv(inverse(((M[0][0]-1, M[0][1]), (M[1][0], M[1][1]-1))), h)
    D = sum(w)
    tau = M[0][0]+M[1][1]
    det = M[0][0]*M[1][1]-M[0][1]*M[1][0]
    disc = tau*tau-4*det
    lam = Quad(F(tau,2), F(1,2), disc)
    mu = Quad(F(tau,2), F(-1,2), disc)
    assert lam > 1 and 0 < abs(mu) < 1
    P = tuple(tuple((M[i][j]-(mu if i == j else 0))/(lam-mu) for j in range(2)) for i in range(2))
    chains = [
        ('zero_even', (K[0],0), (1,0), 0),
        ('zero_odd', add(mv(A,(K[1],0)),offsets[0]), mv(A,(1,0)), 0),
    ]
    if phase1[2]:
        chains.append(('empty_even', (0,0), (0,1), 1))
    if phase0[2]:
        chains.append(('empty_odd', offsets[0], mv(A,(0,1)), 0))
    candidates, limits, details = [], [], []
    for name,v,z,start in chains:
        vw = add(v,w)
        alpha = sum(mv(P,z))
        beta = sum(z)-alpha
        gamma = sum(mv(P,vw))
        eta = sum(vw)-gamma
        L = 1+gamma/alpha
        B = eta-(gamma/alpha)*beta
        limits.append(L); candidates.append((L,name,'limit'))
        if D >= 0:
            stop = start+1 if mu < 0 else start
        else:
            assert phase0[2] == phase1[2] == 1 and mu > 0
            C = abs(B)*(lam-mu)+abs(beta/alpha)*abs(D)*(1-mu)
            bound = abs(D)*(lam-1)
            stop = start
            power = mu**stop
            while not C*power < bound:
                stop += 1
                power *= mu
        finite = []
        for n in range(start,stop+1):
            Mn = mpow(M,n)
            R = 1+(sum(mv(Mn,vw))-D)/sum(mv(Mn,z))
            candidates.append((lam.cast(R),name,n))
            finite.append((n,str(R)))
        details.append({'name':name,'limit':str(L),'finite_candidates':finite,'tail_bound':stop,'D':str(D)})
    maximum = max(candidates,key=lambda item:item[0])
    E,Estar = maximum[0],max(limits)
    return {'phases':phases,'E':str(E),'E_star':str(Estar),
            'E_decimal':float(E),'E_star_decimal':float(Estar),
            'equality':E==Estar,'winner':maximum[1:],
            'lambda':str(lam),'mu':str(mu),'chains':details},E,Estar


def examples():
    examples = [((2,2,0),(2,1,0)), ((2,2,0),(3,1,1)),
                ((3,1,1),(2,2,0)), ((5,1,1),(5,1,1))]
    output = []
    for phases in examples:
        result,E,Estar = exact_exponents(*phases)
        output.append(result)
    assert exact_exponents(*examples[0])[1] == Quad(F(35,8),F(1,8),41)
    assert exact_exponents(*examples[1])[1] == Quad(F(133,36),F(5,36),97)
    assert exact_exponents(*examples[3])[1] == F(177,32)
    print(json.dumps(output,indent=2))


if __name__ == '__main__':
    import sys
    if len(sys.argv)==7:
        values = list(map(int,sys.argv[1:]))
        print(json.dumps(exact_exponents(tuple(values[:3]),tuple(values[3:]))[0],indent=2))
    else:
        examples()
