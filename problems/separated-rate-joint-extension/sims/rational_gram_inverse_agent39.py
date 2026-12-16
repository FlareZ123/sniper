#!/usr/bin/env python3
"""Exact small-rank diagnostics for the polynomial Gram inversion theorem.

All arithmetic is rational (SymPy); no numerical integration is a premise.
"""
from functools import lru_cache
from itertools import permutations, product
from math import factorial
import sympy as sp


def comps(k, n):
    if n == 1:
        yield (k,)
    else:
        for i in range(k + 1):
            for tail in comps(k - i, n - 1):
                yield (i,) + tail


def partitions(seq):
    if not seq:
        yield ()
        return
    x, *tail = seq
    for p in partitions(tail):
        yield ((x,),) + p
        for i in range(len(p)):
            yield p[:i] + ((x,) + p[i],) + p[i + 1:]


def falling(n, k):
    return sp.prod(n - j for j in range(k))


class Gram:
    def __init__(self, d, n):
        self.d, self.n = d, n
        self.ij = [(i, j) for i in range(d) for j in range(i, d)]
        self.x = sp.symbols(' '.join(f'x{i}{j}' for i, j in self.ij))
        lookup = dict(zip(self.ij, self.x))
        self.X = sp.Matrix(d, d, lambda i, j: lookup[min(i,j), max(i,j)])
        self.det = self.poly(self.X.det())

    def poly(self, expr):
        return sp.Poly(expr, *self.x, domain=sp.QQ)

    @lru_cache(None)
    def wick(self, ids):
        if not ids:
            return sp.Integer(1)
        i = ids[0]
        return sp.expand(sum(self.X[i, ids[j]] * self.wick(ids[1:j]+ids[j+1:])
                             for j in range(1, len(ids))))

    @lru_cache(None)
    def moment(self, exps):
        entries = [ij for ij, r in zip(self.ij, exps) for _ in range(r)]
        k = len(entries)
        val = 0
        for p in partitions(list(range(k))):
            f = falling(self.n, len(p))
            if f:
                val += f * sp.prod(self.wick(tuple(sorted(v for i in block
                                                       for v in entries[i]))) for block in p)
        return self.poly(sp.expand(val / sp.Integer(2)**k))

    def apply(self, expr):
        out = self.poly(0)
        for exps, c in self.poly(expr).terms():
            out += self.moment(exps).mul_ground(c)
        return out

    def mono(self, exps):
        return sp.prod(v**e for v, e in zip(self.x, exps))

    def red(self, p, boundary):
        return p.rem(self.det) if boundary else p

    def inverse(self, expr, boundary=False):
        f = self.poly(expr)
        result = self.poly(0)
        lead = self.det.monoms()[0]
        for k in range(f.total_degree()+1):
            target = self.poly(sum(c*self.mono(e) for e,c in f.terms() if sum(e)==k))
            target = self.red(target, boundary)
            if target.is_zero:
                continue
            mons = [e for e in comps(k, len(self.x))
                    if not boundary or not all(a>=b for a,b in zip(e,lead))]
            cols = [self.red(self.moment(e), boundary) for e in mons]
            matrix = sp.Matrix([[col.coeff_monomial(e) for col in cols] for e in mons])
            vals = matrix.inv() * sp.Matrix([target.coeff_monomial(e) for e in mons])
            result += self.poly(sum(c*self.mono(e) for e,c in zip(mons,vals)))
        assert self.red(self.apply(result.as_expr())-f, boundary).is_zero
        return result


def elem(M, k):
    if k == 0:
        return sp.Integer(1)
    from itertools import combinations
    return sp.expand(sum(M.extract(I,I).det() for I in combinations(range(M.rows),k)))


def symmetrized_numerator(xs, rates):
    d = len(xs)
    return sp.Poly(sp.expand(sum(sp.prod(sp.prod(xs[j]+rates[i] for i in range(d)
                                               if i!=p[j]) for j in range(d))
                                 for p in permutations(range(d)))/factorial(d)), *xs)


def rectangular_basis(xs, n):
    d = len(xs)
    # Products of at most n elementary factors, padded by e_0=1.
    es = [elem(sp.diag(*xs),k) for k in range(d+1)]
    from itertools import combinations_with_replacement
    labels = list(combinations_with_replacement(range(d+1),n))
    pols = [sp.Poly(sp.expand(sp.prod(es[k] for k in lab)), *xs) for lab in labels]
    mons = [e for e in product(range(n+1),repeat=d) if tuple(sorted(e,reverse=True))==e]
    mat = sp.Matrix([[p.coeff_monomial(e) for p in pols] for e in mons])
    return labels, pols, mons, mat


def main():
    cases = 0
    for d in (2,3,4):
        g=Gram(d,d); X=g.X
        A=sp.Matrix(d,d,lambda i,j: (i+2)*(-1)**i if i==j else 1+i+j)
        for k in range(d+1):
            e=elem(A*X,k)
            expected=g.poly(e*falling(d,k)/sp.Integer(2)**k)
            assert g.apply(e)==expected
            cases+=1
    # Singular-rank quotient: arbitrary non-diagonal A and one determinant.
    g=Gram(3,2); X=g.X
    A=sp.Matrix([[2,1,-1],[1,-3,2],[-1,2,4]])
    Q=g.poly((sp.eye(3)+A*X).det())
    p=g.inverse(Q.as_expr(),boundary=True)
    residual=Q-g.apply(p.as_expr()); R= residual.exquo(g.det)
    h=Gram(3,4); q=h.inverse(R.as_expr())
    assert Q == g.apply(p.as_expr())+g.det*h.apply(q.as_expr())
    assert q.as_expr()==A.det()
    cases+=1
    # Full-rank inversion, non-product numerator for a mixed fast tuple.
    g=Gram(2,2); X=g.X; B=sp.Matrix([[3,1],[1,4]])
    b1,b2=2,7; e1=sp.trace(X); e2=X.det()
    Q=g.poly((sp.eye(2)-B*X).det()+sp.Rational(b1+b2,2)*(e1-sp.trace(B)*e2)+b1*b2*e2)
    p=g.inverse(Q.as_expr()); assert g.apply(p.as_expr())==Q
    cases+=1
    # Rectangular elementary basis for d-tuples: exact all coefficients.
    for d in (2,3,4):
        xs=sp.symbols(' '.join(f's{i}' for i in range(d)))
        N=symmetrized_numerator(xs,tuple(range(2,d+2)))
        labels, pols, mons, mat=rectangular_basis(xs,d-1)
        vals=mat.inv()*sp.Matrix([N.coeff_monomial(e) for e in mons])
        assert sp.Poly(sp.expand(sum(c*p.as_expr() for c,p in zip(vals,pols))),*xs)==N
        cases+=1
    print(f'PASS: {cases} exact checks; d=2,3,4 minors, rank-2 quotient, mixed tuple, rectangular bases')


if __name__=='__main__':
    main()
