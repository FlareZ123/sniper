"""Identify exact full narrow macro-shell survivors, no histogram enumeration.
Run from any directory: python identify_shells_288_312_agent13.py
Requires numpy, sympy, Node.js and the existing A7/A14/A67 sources.
"""
import itertools as it
import subprocess as sub
from pathlib import Path
from collections import Counter
import sympy as sp
from mak_macro_bound_agent7 import build, PIV
from mak_moments_agent14 import features, null
from mak_macro_shells_agent14 import h0_matrix

HERE = Path(__file__).resolve().parent
EXPECTED = """cbbbccabeac9cdebcbdaccacbcccdcccbc|cond010011
cbbbccabfac9cffbcbcaccacbcccccccab|one:14
cbbbccabead9deebcbcaccacbcccccdcab|one:15
dcccccacead9ceeccccbccbbbbcccbddab|new55:1rev
cdbcddabdab9cddcdccbcdbbbbcdccbdcc|cond010010
ebdcbbadfa99bffccccbcebabbcccc9ecc|one:0
dcccccaceaa9ceeccccbcebabbccccaecc|one:1
ededccbefb9bbeedcdcdccdacbcccc9dbc|new55:1""".splitlines()

def main():
    N, _, _, G, _ = build()
    _, J, _ = null(G)
    assert len(J) == 15
    X = sp.zeros(50, 15)
    for i, j in enumerate(PIV):
        X[j, :] = N[i, list(J)]
    H0 = sp.Matrix(h0_matrix().tolist())
    W = sp.Matrix([list(map(int, features(w)[:50]))
                   for n in (4, 5) for w in it.permutations(range(n))])
    A = W[:, PIV]
    I = list(A.T.rref()[1])
    assert len(I) == 34
    B = A[I, :].inv() * W[I, :]
    assert A * B == W and all(v.q == 1 for v in B)
    catalogue = {}
    for line in sub.check_output(['node', str(HERE / 'conditional_twin_seeds67.js')],
                                 text=True).splitlines():
        label, key = line.split('|')
        assert key not in catalogue
        catalogue[key] = label
    assert len(catalogue) == 186
    path = HERE.parent / 'im-results' / 'shell_candidates_288_312_agent13.txt'
    actual = []
    counts = Counter()
    seen = set()
    for line in path.read_text().splitlines():
        if not line.startswith('SOLUTION '):
            continue
        q, *v = map(int, line.split()[1:])
        assert len(v) == 34
        y, p = sp.Matrix(v[:15]), sp.Matrix(v[15:])
        assert (y.T * G[list(J), list(J)] * y)[0] == q
        c = X*y + H0*p
        z = B*c
        assert A*z == W*c and all(t.q == 1 for t in z)
        assert all(0 <= int(t)+12 < 36 for t in z)
        key = ''.join('0123456789abcdefghijklmnopqrstuvwxyz'[int(t)+12] for t in z)
        assert key not in seen and key in catalogue
        seen.add(key)
        counts[q] += 1
        actual.append(key+'|'+catalogue[key])
    assert actual == EXPECTED and counts == {288: 6, 312: 2}
    totals = [tuple(map(int, line.split()[1:])) for line in path.read_text().splitlines() if line.startswith("TOTAL ")]
    assert totals == [(288,519548,1081006304,2381748358,1320603398,2135,6), (312,854058,1620013596,3470990936,1780263556,2440,2)]
    for key, label in (line.split("|") for line in actual):
        print(key, label)
    print('PASS: all 8 exact candidates identified; 103 laws through q=312')

if __name__ == '__main__':
    main()
