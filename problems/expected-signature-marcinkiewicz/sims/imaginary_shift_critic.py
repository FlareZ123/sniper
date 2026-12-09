"""Exact finite checks for imaginary-shift-critic.md (Python 3 + SymPy).
They illustrate the algebra; no finite test substitutes for the analytic proof.
"""
from itertools import product
from fractions import Fraction
import sympy as sp

def cycle_eval(word):
    n = len(word)
    mats = [sp.zeros(n), sp.zeros(n)]
    for j, a in enumerate(word):
        mats[a][j, (j+1) % n] = 1
    return mats

def check_cycles():
    cases = 0
    for n in range(1, 5):
        words = list(product(range(2), repeat=n))
        for w in words:
            mats = cycle_eval(w)
            for u in words:
                out = sp.eye(n)
                for a in u:
                    out = out * mats[a]
                assert out[0, 0] == int(u == w)
                assert all(out[i,j] == 0 for i in range(n) for j in range(n) if i != j)
                cases += 1
    return cases

def lift(M):
    I = sp.eye(M.rows)
    return sp.kronecker_product(I, M) + sp.kronecker_product(M.conjugate(), I)

def check_shift():
    t = sp.symbols("t", real=True)
    M = sp.Matrix([[1+2*sp.I, 3-4*sp.I], [5*sp.I, -6+7*sp.I]])
    assert sp.simplify(lift(M + sp.I*t*sp.eye(2))-lift(M)) == sp.zeros(4)
    return 1

def check_trace():
    # For W=2i diag(1,-1), Q=W^2 (PBW degree two).
    # In Sym^k(C^2), normalized tr(N_k(Q)^2)/k^4 tends to 16/5.
    cases = 0
    for k in range(1, 101):
        lhs = Fraction(16 * sum((k-2*j)**4 for j in range(k+1)), (k+1)*k**4)
        rhs = Fraction(16*k*(k+2)*(3*k*k+6*k-4), 15*k**4)
        assert lhs == rhs
        cases += 1
    # Scaling the generators by z scales W by z^2 and Q^2 by z^8.
    z = sp.symbols("z")
    f2 = sp.Rational(16, 5)*z**8
    assert f2.subs(z, 0) == 0 and f2.subs(z, 1) != 0
    return cases

if __name__ == "__main__":
    print("cycle word-pair checks:", check_cycles())
    print("symbolic lift shift:", check_shift())
    print("symmetric-power exact trace checks:", check_trace())
