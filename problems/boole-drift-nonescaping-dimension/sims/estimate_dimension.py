#!/usr/bin/env python3
"""Exploratory (NOT certified) finite-grid pressure estimates.
Requires NumPy and SciPy. The proof and certified abstract truncation
bounds in the companion manuscript do not depend on these estimates.
The omitted branch tail is modeled asymptotically; interpolation is not
a rigorous error enclosure.
"""
import numpy as np
from scipy.special import zeta
from scipy.sparse import coo_matrix
from scipy.optimize import brentq

def calc(a, G=120, K=10000):
    y = np.linspace(0, 1/a, G)
    step = y[1]-y[0]
    v = -y.copy()
    d = np.ones(G)
    cells, frac, ws = [], [], []
    for k in range(K):
        x = v+a
        v = (x+np.hypot(x, 2))/2
        r = d/(1+v*v)
        X = (1/v)/step
        ix = np.minimum(np.floor(X).astype(int), G-2)
        cells.append(ix)
        frac.append(X-ix)
        ws.append(r)
        d *= v*v/(1+v*v)
    cells, frac, ws = np.array(cells), np.array(frac), np.array(ws)
    rows = np.tile(np.arange(G), K)
    low, high, f = cells.ravel(), cells.ravel()+1, frac.ravel()
    def rad(s):
        w = ws.ravel()**s
        M = coo_matrix((np.concatenate([w*(1-f), w*f]),
                       (np.concatenate([rows, rows]),
                        np.concatenate([low, high]))),
                       shape=(G, G)).tocsr()
        tail = d**s*a**(-2*s)*zeta(2*s, K+1)
        q = np.ones(G)
        for _ in range(500):
            v = M@q+tail*q[0]
            r = v.max()
            q = v/r
        return r
    s = brentq(lambda s: rad(s)-1, 0.65, 1, xtol=1e-8)
    print(a, s, (1-s)/a, 1/(2*np.pi), flush=True)

if __name__ == "__main__":
    for a in [.25,.1,.05]:
        calc(a)
