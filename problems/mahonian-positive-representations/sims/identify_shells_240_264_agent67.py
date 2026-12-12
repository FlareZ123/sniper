"""Identify exact full narrow macro-shell survivors, no histogram enumeration.
Run from any directory: python identify_shells_240_264_agent67.py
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
EXPECTED = """cbbbccabeab9beebcbdaccacbcccccbdcd|one:10
bbabccbacbdaeccbcbcacdacbcccdcecbc|cond001001
dcdcccbdebbbaeeccccccbccccccdcacbc|cond000111
ededccbeebabaeedcdcdccdbcbbccc9dcc|cond000110
ccbcccbbcbcaeccccccbcebbbbbcccddcc|cond001000
cdbcddabdab9cddcdccbccbcbbdcccbdcc|one:5
dcccccaceab9beeccccbcebbbbbcccaecc|cond000010
dcccccaceab9ceeccccbcebbbabcccaecc|rot:shell43 R 264
cbbbccabead9ceebcbcaccacbcccccddab|rot:shell39 L 264
bbabccbadbdadddbcbcacdacbcccccdeab|one:13
dadbbbbdebbbbdebcbcbccbcccccccbdbd|rot:shell32 L 264
dadbbbbdebbbbeebcbcbccbcccccdcacbd|rot:shell41 L 264
cbbbccabead9deebcbcaccacbcccccddaa|rot:shell18 L 264
bbabccbaebdadeebcbcaccacbcccccddaa|rot:shell19 L 264
cbbbccabfac9cffbcbcaccacbcccdcccaa|rot:shell23 L 264
bbabccbadbeaeddbcbcaccacbcccdcecaa|L10
dcdcccbdebbbbeeccccccbccccccdcabbc|cond000011
dcccccaceaa9ceeccccbcdbbbacdccaecc|rot:shell31 R 264
ebecbbbefb9baffccccccdcaccbccc9dcc|rot:shell16 R 264
dbdcbbcddcbccddccccccdcaccbcccbdcc|R10
dcdcccbdebabbeeccccccccaccccccadcc|rot:shell11 R 264
eaecaaceecacbeeccccccccaccccccadcc|rot:shell12 R 264
ecedbbcedcbccdddcdcdcbdacbccccbccc|one:2
ededccbeeb9bbeedcdcdccdacbcccc9dcc|rot:shell33 R 264""".splitlines()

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
    path = HERE.parent / 'im-results' / 'shell_candidates_240_264_agent103.txt'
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
    assert actual == EXPECTED and counts == {240: 6, 264: 18}
    print('PASS: all 24 exact candidates identified; 95 laws through q=264')

if __name__ == '__main__':
    main()
