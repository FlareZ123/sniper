from fractions import Fraction
from math import comb
import json
import pathlib
import subprocess

base = pathlib.Path(__file__).resolve().parent

def determinant(matrix):
    """Ordinary rational Gaussian elimination with row pivoting, not Bareiss."""
    a = [[Fraction(x) for x in row] for row in matrix]
    out = Fraction(1)
    for k in range(len(a)):
        pivot = next((i for i in range(k, len(a)) if a[i][k]), None)
        if pivot is None:
            return 0
        if pivot != k:
            a[k], a[pivot] = a[pivot], a[k]
            out = -out
        diag = a[k][k]
        out *= diag
        for i in range(k + 1, len(a)):
            factor = a[i][k] / diag
            for j in range(k + 1, len(a)):
                a[i][j] -= factor * a[k][j]
            a[i][k] = 0
    assert out.denominator == 1
    return out.numerator

def minors(coeff):
    descending = list(reversed(coeff))
    degree = len(coeff) - 1
    matrix = [[descending[2*j-i+1] if 0 <= 2*j-i+1 <= degree else 0
               for j in range(degree)] for i in range(degree)]
    return [determinant([row[:k] for row in matrix[:k]]) for k in range(1, degree+1)]

cases = []
for degree in range(8, 13):
    stable = [comb(degree,k) for k in range(degree+1)]
    stable[1] = 12
    cases.append({'label': 'K_r plus isolates in complement', 'degree': degree, 'coefficients': stable})
    witness = [1,13,34,20,15,6,1]
    for _ in range(degree - 6):
        witness = [witness[0]] + [witness[k-1]+witness[k] for k in range(1,len(witness))] + [witness[-1]]
    cases.append({'label': 'order13 witness padded by isolates', 'degree': degree, 'coefficients': witness})

payload = ''.join(str(x['degree'])+' '+' '.join(map(str,x['coefficients']))+'\n' for x in cases)
proc = subprocess.run([str(base/'minimum_order13_backend_spot')], input=payload, text=True, capture_output=True, check=True)
lines = proc.stdout.splitlines()
assert len(lines) == len(cases)+1
for case,line in zip(cases,lines[1:]):
    degree,got = map(int,line.split())
    assert degree == case['degree']
    case['fraction_hurwitz_minors'] = minors(case['coefficients'])
    want = all(x>0 for x in case['fraction_hurwitz_minors'])
    case['gmp_checker_result'] = bool(got)
    case['fraction_gaussian_result'] = want
    assert bool(got) == want
    print(case['degree'],case['label'],'stable='+str(want),flush=True)

record = {'arithmetic_library':lines[0], 'method':'Python Fraction ordinary Gaussian elimination with row pivoting compared with pinned exact_stable via GMP', 'cases':cases}
(base/'minimum_order13_backend_spot.json').write_text(json.dumps(record,indent=2)+'\n')
replaypath = base/'minimum_order13_replay.json'
replay = json.loads(replaypath.read_text())
replay['gmp_version'] = lines[0]
replay['backend_spot_check'] = str(base/'minimum_order13_backend_spot.json')
replaypath.write_text(json.dumps(replay,indent=2)+'\n')
with (base/'minimum_order13_replay.log').open('a') as log:
    log.write('\n'+lines[0]+'; 10 independent Fraction/Gaussian controls matched across degrees8..12.\n')
print(lines[0]+'; all 10 independent exact arithmetic controls matched',flush=True)
