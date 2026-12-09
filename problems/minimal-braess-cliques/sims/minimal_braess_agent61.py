"""Exact rational finite diagnostic; requires sympy and networkx."""
from fractions import Fraction as Q
from math import isqrt
import networkx as nx
import sympy as sp

def moments(g):
    k = len(g)
    e = g.number_of_edges()
    s = 2*k+e
    L = sp.zeros(k)
    for i, j in g.edges():
        L[i,i] += 1
        L[j,j] += 1
        L[i,j] -= 1
        L[j,i] -= 1
    B = (sp.eye(k)+L).inv()
    d = sp.Matrix([3+g.degree(i) for i in range(k)])
    mu = k+sum(d[i]*B[i,i] for i in range(k))
    K = mu-((d.T*B*d)[0]+k)/(2*s)
    return e, Q(mu), Q(K)

def main():
    atlas = nx.graph_atlas_g()
    for k in range(3,8):
        q = k*(k-1)//2
        delta = Q(2*(k-2),k*(k-1)*(k+1)**2)
        c = Q(2,k+1)+delta/2
        s0 = 2*k
        bound = 4*((4*k+2)*(4*k+q)+3)/delta
        m = bound.numerator//bound.denominator+1
        b = isqrt(c.numerator*m*m//(2*c.denominator))
        assert 0 <= b < m
        alpha = Q(1,2)+Q(2*b*(b+1),m)
        vals = [moments(g) for g in atlas if len(g)==k]
        def term(v):
            e, mu, K = v
            s = s0+e
            return (m*mu+s*(K+alpha))/(m+s)
        baseline = term(next(v for v in vals if v[0]==0))
        for v in vals:
            e, mu, K = v
            assert 0 <= K <= mu <= 4*k
            if not e:
                continue
            ell = 4*k-mu
            if e==q:
                assert ell/e==Q(2,k+1)
                assert term(v)-baseline > 0
            else:
                assert ell/e>=Q(2,k+1)+delta
                assert term(v)-baseline < 0
        print(k, len(vals), m, b, "PASS")
if __name__=="__main__":
    main()
