#!/usr/bin/env python3
"""Rising-edge sign certificate, importing the published even transport's
rigorous Taylor and Bernstein arithmetic (no transport gates repeated).
"""
import argparse
import importlib


def run(d, first, last):
    m = importlib.import_module(f'shifted_d{d}_cutoff15')
    # Coefficients of rising factorial B(B+1)...(B+d-1).
    weights = [0, 6, 11, 6, 1] if d == 4 else [0, 24, 50, 35, 10, 1]
    for j in range(first, last+1):
        v, a = m.node(j)
        b = m.mulq(m.PI, 2*v)
        if d == 4:
            M = m.div(m.expi(m.mulq(m.SQ2, 2*v)), m.mulq(m.mul(b, m.sqrt(b)), 2))
        else:
            M = m.div(m.expi(m.mulq(m.COS, 5*v)), m.mul(m.SQ5, m.mul(b, b)))
        assert M[0] > m.S
        h = m.f_series(v, a, d, 0)[0]
        for k in range(1, d):
            h = [m.add(x, m.mulq(y, weights[k])) for x,y in zip(h, m.f_series(v,a,k,0)[0])]
        m.positive([m.mulq(m.div(x,M), (-1)**j) for x in h], f'd={d} rising edge {j}')
    print('CERTIFICATE PASS', d, first, last, flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('d', type=int, choices=[4,5])
    p.add_argument('--first', type=int, default=2)
    p.add_argument('--last', type=int)
    a = p.parse_args()
    run(a.d, a.first, a.last or (30 if a.d==4 else 40))
