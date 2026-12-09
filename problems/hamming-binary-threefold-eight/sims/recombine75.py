"""Search unions of certified size74 codes for a size75 subset."""
import argparse
import json
import os
import random
import resource
import threading
import time
from pathlib import Path

import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import coo_matrix
from search_simple75 import W74, exact_check


ap = argparse.ArgumentParser()
ap.add_argument('--copies', type=int, default=2)
ap.add_argument('--attempts', type=int, default=12)
ap.add_argument('--seconds', type=float, default=5.0)
ap.add_argument('--output', type=Path, default=Path(__file__).resolve().parents[1] / 'im-results' / 'recombine75.json')
args = ap.parse_args()
OUT = args.output


def guard():
    while True:
        for line in Path('/proc/self/status').read_text().splitlines():
            if line.startswith('VmRSS:') and int(line.split()[1]) > 250_000:
                print('PORTFOLIO_MEMORY_LIMIT_REACHED', flush=True)
                os._exit(88)
        time.sleep(0.5)


threading.Thread(target=guard, daemon=True).start()
rng = random.Random(280120261204)
reports = []
for attempt in range(args.attempts):
    domain_set = set(W74)
    transformations = []
    for copy in range(args.copies - 1):
        perm = list(range(8)); rng.shuffle(perm)
        translation = rng.randrange(1, 256)
        other = {translation ^ sum(((v >> b) & 1) << perm[b] for b in range(8)) for v in W74}
        assert exact_check(other)['max_ball'] == 3
        domain_set |= other
        transformations.append({'translation': translation, 'permutation': perm})
    domain = sorted(domain_set)
    index = {v: i for i, v in enumerate(domain)}
    rows, cols = [], []
    for u in range(256):
        for v in [u] + [u ^ (1 << b) for b in range(8)]:
            if v in index:
                rows.append(u); cols.append(index[v])
    for i in range(len(domain)):
        rows.append(256); cols.append(i)
    matrix = coo_matrix((np.ones(len(rows)), (rows, cols)), shape=(257, len(domain))).tocsc()
    lower = np.full(257, -np.inf); lower[-1] = 75
    upper = np.full(257, 3.0); upper[-1] = 75
    print('ATTEMPT', attempt, 'DOMAIN', len(domain), 'TRANSFORMS', transformations, flush=True)
    start = time.monotonic()
    result = milp(c=np.zeros(len(domain)), integrality=np.ones(len(domain), dtype=np.uint8),
                  bounds=Bounds(0, 1), constraints=LinearConstraint(matrix, lower, upper),
                  options={'time_limit': args.seconds, 'presolve': True, 'mip_rel_gap': 0.0,
                           'disp': False, 'threads': 1})
    report = {'attempt': attempt, 'domain_size': len(domain), 'transformations': transformations,
              'status': int(result.status), 'message': result.message,
              'elapsed_seconds': time.monotonic() - start,
              'max_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    if result.x is not None:
        words = [v for v, value in zip(domain, result.x) if value > 0.5]
        report['words'] = words
        report['exact_check'] = exact_check(words)
        report['verified_witness'] = len(words) == 75 and report['exact_check']['max_ball'] <= 3
    else:
        report['verified_witness'] = False
    reports.append(report)
    OUT.write_text(json.dumps(reports, indent=2) + '\n')
    print('RESULT', json.dumps(report, sort_keys=True), flush=True)
    if report['verified_witness']:
        break
