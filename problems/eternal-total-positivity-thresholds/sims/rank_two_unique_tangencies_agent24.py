"""Exact certificates for unique positive central tangencies, n=7..15.

Place beside rank_two_allrank_agent24.py; Python 3 + SymPy.
Uses only rational polynomial arithmetic, no approximate root isolation.
"""
from rank_two_allrank_agent24 import features, determinant_poly, minweight, t
import sympy as s
from sys import argv

POINTS = {7:'2', 8:'1', 9:'1/2', 10:'1/4', 11:'1',
          12:'1/2', 13:'1/4', 14:'3/4', 15:'1/2'}


def certify(n):
    k = n-1
    feat = features(k)
    polys = [determinant_poly(feat,k,mode) for mode in ('vv','qv','qq')]
    m = minweight(n)
    A,N,C = [s.Poly(p.as_expr()/t**m,t,domain=s.QQ) for p in polys]
    x = s.Rational(POINTS[n])
    a,b,c = A.eval(x),N.eval(x),C.eval(x)
    da,db,dc = A.diff().eval(x),N.diff().eval(x),C.diff().eval(x)
    den = a*db-b*da
    assert a>0 and den!=0
    S = (c*da-dc*a)/den
    P = -(c+S*b)/a
    assert S*S>4*P
    F = C+S*N+P*A
    Q,R = F.div(s.Poly((t-x)**2,t,domain=s.QQ))
    assert R.is_zero and Q.nth(0)>0 and Q.LC()>0
    assert all(v>=0 for v in Q.all_coeffs())
    assert Q.eval(x)>0 and F.nth(0)>0
    assert F.degree()==n*(n-1)//2-m
    print(f'n={n} t0={x} m={m} quotient_degree={Q.degree()} '
          f'coefficients={len(Q.all_coeffs())} PASS',flush=True)
    return len(Q.all_coeffs())

if __name__=='__main__':
    ns=list(map(int,argv[1:])) or list(POINTS)
    print('total coefficients:',sum(certify(n) for n in ns))
