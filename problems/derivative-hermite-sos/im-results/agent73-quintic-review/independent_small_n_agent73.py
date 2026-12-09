"""Independent nonzero normalization checks for n=5,6,7; no author helper."""
from fractions import Fraction
from itertools import permutations
from math import factorial
from pathlib import Path
import json
import sys
import sympy as sp

if not __debug__ or sys.flags.optimize:
    raise RuntimeError('Assertions must be enabled for the author replay environment')

root = Path(__file__).resolve().parent
source = root if (root/'quintic_threshold_certificates_agent60.json').is_file() else root.parent
bundle = json.loads((source/'quintic_threshold_certificates_agent60.json').read_text())
t = sp.Symbol('t')
records = []
for case in bundle['certificates']:
    n = case['n']
    for row in case['terms']:
        v,flat = row['graph']
        if type(v) is not int or v < 1 or v > n or len(flat) != v*(v-1)//2:
            raise ValueError('Malformed vertex count or adjacency length')
        if any(type(m) is not int or m < 0 for m in flat):
            raise ValueError('Invalid edge multiplicity')
    if n > 7:
        continue
    for roots in [tuple(range(n)), tuple([-3,0,1,4,8,12,19][:n])]:
        P = sp.prod(t-x for x in roots)
        derivative = sp.diff(P,t,n-5) * sp.Rational(factorial(5),factorial(n))
        expected = Fraction(sp.discriminant(derivative,t))
        if not expected:
            raise ValueError('The normalization test must be nondegenerate')
        observed = Fraction(0)
        for row in case['terms']:
            v,flat = row['graph']; edges=[]; index=0
            for a in range(v):
                for b in range(a+1,v):
                    if flat[index]:
                        edges.append((a,b,2*flat[index]))
                    index+=1
            orbit = 0
            for xs in permutations(roots):
                value = 1
                for a,b,power in edges:
                    value *= (xs[a]-xs[b])**power
                orbit += value
            observed += Fraction(row['coefficient'])*orbit
        if observed != expected:
            raise ValueError(f'Normalization failure: n={n}, roots={roots}')
        records.append({'n':n,'roots':roots,'full_permutations_per_ray':factorial(n),
                        'exact_discriminant':str(expected),'verdict':'PASS'})

print(json.dumps({'verdict':'PASS','all_graph_schemas_valid':True,
                  'python_assertions_enabled':__debug__,'records':records},indent=2))
