#!/usr/bin/env python3
"""Independent exact integer replay of the finite Hensel certificate.
Only literal data are read from WildQuartic4.lean, not Lean's algorithms.
No external dependencies. Run from any directory with Python 3.
"""
from ast import literal_eval
from pathlib import Path
import re

text = Path(__file__).with_name('WildQuartic4.lean').read_text()

def datum(name):
    raw = re.search(r'^def '+name+r' : .*? := (.*?)(?=\ndef |\n\ntheorem |\Z)', text, re.M | re.S).group(1).strip()
    return literal_eval(raw.replace('#[', '['))

r, s, g, z = (datum(n) for n in ('r', 's', 'g', 'z'))
keys, cert = datum('keys'), datum('cert')
assert list(map(len, (r, s, g, z))) == [5, 5, 9, 9]
assert len(keys) == len(set(keys)) == 23 and len(cert) == 23
assert all(len(row) == 23 for row in cert)
assert set(keys) == {(u, i) for u, p in enumerate((r, s, g, z)) for i in range(len(p))} - {(0,0), (0,1), (1,0), (1,1), (3,8)}

def mul(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y*(3 if i%3+j%3 >= 3 else 1)
    return c

def pw(a, n):
    c = [1]
    for _ in range(n):
        c = mul(c, a)
    return c

def add(*ps):
    c = [0] * max(map(len, ps))
    for p in ps:
        for i, x in enumerate(p):
            c[i] += x
    return c

def sc(a, k):
    return [k*x for x in a]

def get(a, i):
    return a[i] if i < len(a) else 0

F = add(sc(pw(s,6),8), sc(pw(r,6),-8), pw(g,3), sc(mul(g,pw(z,2)),3))
assert len(F) == 25 and all(x % 3**10 == 0 for x in F[2:])
assert F[0] % 9 == 7 and F[1] % 9 == 0 and F[1] % 27 != 0
assert s[0] == s[1] == 1 and r[0] == 0 and r[1] % 3 != 0
assert all(p[i] % 3 == 0 for p in (r,s,g,z) for i in range(0,len(p),3) if p is r)
assert s[3] % 3 == 1 and z[3] % 3 == 1
assert g[0] % 3 == 2 and z[0] % 3 == 0
assert r[4] % 3 != 0 and g[8] % 3 != 0
D = [sc(pw(r,5),-48), sc(pw(s,5),48), sc(add(pw(g,2),pw(z,2)),3), sc(mul(g,z),6)]
cols = [mul(D[u], [0]*i+[1]) for u,i in keys]
M = [[get(c,i) for c in cols] for i in range(2,25)]
assert all((sum(M[i][k]*cert[k][j] for k in range(23))-27*(i==j)) % 81 == 0 for i in range(23) for j in range(23))
print('PASS: all 23 nonlinear coefficients vanish mod 3^10; F0=7 mod 9; v3(F1)=2; 529 modular right-inverse equations.')
