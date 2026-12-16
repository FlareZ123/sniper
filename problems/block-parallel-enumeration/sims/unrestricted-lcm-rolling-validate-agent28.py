"""Independent exact validation of the rolling count output.

Checks all small cyclic totals against the earlier full-layer DP; all BP0
totals against rational generating-function convolution; period cardinalities
and maximum periods against separate prime-power knapsack recurrences.
No enumeration of large integer-partition families is used.

Run from the problem directory with no arguments to validate both published
replays, or pass one or more replay paths explicitly. The existing hyphenated
reference-module filename is loaded directly with importlib.
"""

from fractions import Fraction
from math import factorial
from pathlib import Path
import importlib.util
import json
import sys

REFERENCE_DP_PATH = Path(__file__).resolve().with_name('unrestricted-lcm-dp-agent28.py')
_reference_spec = importlib.util.spec_from_file_location(
    'unrestricted_lcm_dp_agent28', REFERENCE_DP_PATH)
if _reference_spec is None or _reference_spec.loader is None:
    raise ImportError(f'Cannot load reference DP: {REFERENCE_DP_PATH}')
_reference_module = importlib.util.module_from_spec(_reference_spec)
_reference_spec.loader.exec_module(_reference_module)
build_dp = _reference_module.build_dp
cyclic_total = _reference_module.cyclic_total

RESULTS_DIR = Path(__file__).resolve().parents[1] / 'im-results'
DEFAULT_REPLAYS = [RESULTS_DIR / f'unrestricted-lcm-rolling-n{n}-agent28.json'
                   for n in (120, 150)]


def prime_power_orders(N):
    ps = []
    for p in range(2, N+1):
        if all(p % q for q in ps if q*q <= p):
            ps.append(p)
    counts = [0]*(N+1)
    maxima = [0]*(N+1)
    counts[0] = maxima[0] = 1
    for p in ps:
        new_counts = counts.copy()
        new_maxima = maxima.copy()
        q = p
        while q <= N:
            for s in range(q, N+1):
                new_counts[s] += counts[s-q]
                if maxima[s-q]:
                    new_maxima[s] = max(new_maxima[s], maxima[s-q]*q)
            q *= p
        counts, maxima = new_counts, new_maxima
    for s in range(1, N+1):
        counts[s] += counts[s-1]
        maxima[s] = max(maxima[s], maxima[s-1])
    return counts, maxima


def validate(path):
    data = json.loads(path.read_text())
    assert data['status'] == 'PASS'
    N = data['maximum_n']
    assert len(data['counts']) == N+1
    rows = data['counts']
    for n, row in enumerate(rows):
        assert row['n'] == n
    W, landau = prime_power_orders(N)
    for n in range(N+1):
        assert rows[n]['periods'] == W[n]
        assert int(rows[n]['maximum_period']) == landau[n]
    assert data['stored_keys'] == sum(W)
    assert data['exact_divisions'] == sum(W)
    assert data['cardinality_checks'] == N*(N+1)

    # Independent product prod_j sum_m z^(jm)/(m!)^j, with exact rationals.
    a = [Fraction(0) for _ in range(N+1)]
    a[0] = Fraction(1)
    for j in range(1, N+1):
        b = [Fraction(0) for _ in range(N+1)]
        for m in range(N//j+1):
            c = Fraction(1, factorial(m)**j)
            for s in range(N-j*m+1):
                b[s+j*m] += a[s]*c
        a = b
    for n in range(N+1):
        assert a[n]*factorial(n) == int(rows[n]['zero'])

    small = min(40, N)
    D = build_dp(small)
    for n in range(1, small+1):
        assert cyclic_total(D, n) == int(rows[n]['star'])
    return {'status': 'PASS', 'file': path.name, 'all_period_counts_through': N,
            'all_maximum_periods_through': N, 'rational_BP0_checks_through': N,
            'full_layer_cyclic_checks_through': small,
            'stored_keys': data['stored_keys']}


if __name__ == '__main__':
    files = [Path(s) for s in sys.argv[1:]] or DEFAULT_REPLAYS
    results = [validate(p) for p in files]
    tables = [json.loads(p.read_text()) for p in files]
    for a, b in zip(tables, tables[1:]):
        limit = min(a['maximum_n'], b['maximum_n'])
        assert a['counts'][:limit+1] == b['counts'][:limit+1]
    print(json.dumps({'status': 'PASS', 'checks': results,
                      'overlapping_tables_equal': True}, indent=2))
