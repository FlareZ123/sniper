#!/usr/bin/env python3
"""Exact diagnostic for the two-low-node divided-difference matching theorem.
No sampling is used by the theorem. This checks finite integer instances of
its path identity, pathwise coefficient inequality, and low-column budget.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb, prod

def mul(p, q):
    z = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            z[i + j] += a * b
    return z

def pol(factors):
    p = [1]
    for f in factors:
        p = mul(p, f)
    return p

def evaluate(p, x):
    ans = 0
    for a in reversed(p):
        ans = ans * x + a
    return ans

def le(p, q, scale_p=1, scale_q=1):
    for i in range(max(len(p), len(q))):
        a = p[i] if i < len(p) else 0
        b = q[i] if i < len(q) else 0
        assert scale_p * a <= scale_q * b, (i, a, b, scale_p, scale_q)

def bounds(r, ell, s, Q):
    h, d = r - 2, s - ell
    N = comb(s + h + 1, h - 1)
    L = max(4*h*Q, 4*(Q+h), 4*d*N)
    return L, N

def check_budget(ell, s, high, Q, L):
    d = s - ell
    U = pol([[1, F(1,m-s)] for m in high])
    G = pol([[1, F(1,v)] for v in range(1,s)])
    S = sum((F(1,m-s) for m in high), F(0))
    le(U[1:], U, 1, S)
    assert S <= F(1,4*d)
    # (G-U)/x + U/d >= 3U/(4d)
    lower = [F(0)] * max(len(G)-1, len(U))
    for j in range(len(G)-1):
        lower[j] += G[j+1]
    for j in range(len(U)-1):
        lower[j] -= U[j+1]
    for j in range(len(U)):
        lower[j] += U[j]/d
    le(U, lower, F(3,4*d), 1)

def check_cut(ell, s, high, q, Q, L):
    h = len(high)
    K = q + 3
    den = []
    for m in high:
        e = m-q
        den.append([[e,1],[e,1]] + [[e+v,1] for v in range(1,q)] + [[m-s],[m-ell]])
    U_num = pol([[m-s,1] for m in high])
    U_den = prod(m-s for m in high)
    xs = (0,1,3,11)
    sums = [F(0)] * len(xs)
    count = 0
    for breaks in combinations_with_replacement(range(K),h-1):
        b = (0,) + breaks + (K-1,)
        ds = []
        ns = [[q-ell,1],[q-s,1]] + [[v,1] for v in range(1,s)]
        duplicate = 0
        full = []
        for j,m in enumerate(high):
            factors = den[j][b[j]:b[j+1]+1]
            full += factors
            if b[j] == 0 and b[j+1] >= 1:
                duplicate += 1
                factors = factors[1:] # cancel u_j with level-one base
            else:
                ns.append([m-q,1])
            ds += factors
        assert duplicate == 1
        p = pol(ns)
        rhs = mul(pol(ds),U_num)
        # Same-factor cancellation leaves no repeated x-dependent denominator
        # in a column; compare the fully cleared positive polynomial exactly.
        le(p,rhs,U_den*L**(q-s+1+h),(L+Q)**h)
        for i,x in enumerate(xs):
            sums[i] += F(1,prod(evaluate(f,x) for f in full))
        count += 1
    assert count == comb(q+h+1,h-1)
    for i,x in enumerate(xs):
        u = [x+m-q for m in high]
        # (-1)^(h-1) divided difference of 1/W at high m.
        explicit = sum((F((-1)**(h-1),prod(evaluate(f,x) for f in den[j]) *
                          prod(m-n for n in high if n!=m))
                        for j,m in enumerate(high)),F(0))
        assert explicit == sums[i]
        # Restore the common high-cardinal factor and compare to direct
        # interpolation (q-1)! cancels on both sides.
        direct = F(0)
        allm = [ell,s]+list(high)
        for m in high:
            card = prod(F(q-x-n,m-n) for n in allm if n!=m)
            rising = prod(x+m-q+v for v in range(q))
            direct += card/rising
        assert direct == (q-ell-x)*(q-s-x)*prod(u)*sums[i]
    return count,len(xs)

def main():
    cases = paths = identities = 0
    # Include h=1, q=s and q>s, adjacent and widely separated high nodes,
    # and both minimal and nonminimal low-node deficits. The proof covers
    # all ranks and nodes, not merely these tests.
    for r in range(3,8):
        h = r-2
        Q = 3*r-1
        for ell,s in ((0,1),(0,3),(2,3)):
            L,N = bounds(r,ell,s,Q)
            assert L >= 4*(Q+h) and L >= 4*h*Q and L >= 4*(s-ell)*N
            for gaps in (tuple(range(h)),tuple(j*j*L+j for j in range(h))):
                high = [Q+L+v for v in gaps]
                check_budget(ell,s,high,Q,L)
                for q in range(s,min(Q,s+2)+1):
                    p,i = check_cut(ell,s,high,q,Q,L)
                    paths += p; identities += i; cases += 1
    print(f'PASS: {cases} cut cases, {paths} exact path inequalities, {identities} paired interpolation identities; 30 low budgets')

if __name__ == '__main__':
    main()
