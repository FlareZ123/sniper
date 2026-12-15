"""Exact rank-three companions. SymPy 1.14.0; no floating point.
Run the modular C++ sieve through d=100 and pipe its stdout to --survivors.
The symbolic check treats Z=d-c and proves nonvanishing for all d>c,
not just the sampled d. Also verify predicted resultant factors/orders.
"""
from itertools import combinations
from math import comb, gcd
import argparse
import sympy as s


def verify_survivors(path):
    t = s.Symbol('t')
    n = 0
    with open(path) as f:
        for line in f:
            tag, d, a, b, c = line.split()
            assert tag == 'CANDIDATE'
            d, a, b, c = map(int, (d, a, b, c))
            assert 0 <= a < b < c < d
            def P(m):
                return s.Poly.from_list([comb(d,j) for j in range(m+1)], t, domain=s.ZZ)
            def F(i,j):
                return (comb(d-1,i)*P(j)-comb(d-1,j)*P(i)).exquo(s.Poly(t+1,t,domain=s.ZZ)).primitive()[1]
            g = s.gcd(F(a,b), F(b,c))
            assert g.degree() == 0, (d,a,b,c,g)
            n += 1
    print('Exact integer gcd cleared', n, 'modular candidates', flush=True)


def symbolic(limit,start=2):
    t,z = s.symbols('t z')
    n = 0
    for c in range(start,limit+1):
        Q = [s.Integer(0)]
        D = [s.Integer(1)]
        for m in range(1,c+1):
            Q.append(s.expand(m*(D[-1]+t*Q[-1])))
            D.append(s.expand(D[-1]*(z+c-m)))
        def G(a,b):
            return s.expand(Q[b]-s.prod(z+c-j for j in range(a+1,b+1))*Q[a])
        cache = {(a,b):G(a,b) for a,b in combinations(range(c+1),2)}
        for a,b in combinations(range(c),2):
            L,M = b-a,c-b
            R = s.Poly(s.resultant(cache[a,b],cache[b,c],t), z, domain=s.ZZ)
            coeff = [v for v in R.all_coeffs() if v]
            assert coeff and (all(v>0 for v in coeff) or all(v<0 for v in coeff)), (a,b,c,R)
            F = (z+c)**(a+gcd(L,M)-1)
            if a:
                F *= s.prod((z+c-r)**(a-1) for r in range(1,a+1))
            F *= s.prod((z+c-r)**(b-1) for r in range(a+1,b+1))
            H = R.exquo(s.Poly(F,z,domain=s.ZZ))
            assert H.degree() <= (b-1)*(c-1) - s.degree(F,z)
            assert all(H.eval(r-c) != 0 for r in range(b+1)), (a,b,c,H)
            assert all(R.eval(r-c) != 0 for r in range(b+1,c+1)), (a,b,c,R)
            n += 1
        print('Symbolic positive-shift resultants and exact factors through c=', c, 'triples=',n,flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--survivors')
    p.add_argument('--symbolic',type=int,default=12)
    p.add_argument('--start',type=int,default=2)
    a = p.parse_args()
    if a.survivors:
        verify_survivors(a.survivors)
    symbolic(a.symbolic,a.start)
