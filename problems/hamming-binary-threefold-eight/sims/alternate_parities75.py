"""Bounded alternating exact-neighborhood search, using MILP only as a search aid."""
import argparse
import json
import os
import resource
import threading
import time
from pathlib import Path

import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import coo_matrix
from search_simple75 import W74, exact_check


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--seconds', type=float, default=20)
    ap.add_argument('--cycles', type=int, default=1)
    ap.add_argument('--step-seconds', type=float, default=10)
    ap.add_argument('--seed', type=int, default=280122)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    start = time.monotonic()
    rng = np.random.default_rng(args.seed)
    current = set(W74)
    records = []

    def guard():
        while True:
            for line in Path('/proc/self/status').read_text().splitlines():
                if line.startswith('VmRSS:') and int(line.split()[1]) > 250_000:
                    print('PORTFOLIO_MEMORY_LIMIT_REACHED', flush=True)
                    os._exit(88)
            time.sleep(0.5)
    threading.Thread(target=guard, daemon=True).start()

    for cycle in range(args.cycles):
        cycle_start = set(current)
        for parity in [0, 1]:
            for improve in [True, False]:
                remaining = args.seconds - (time.monotonic() - start)
                if remaining <= 0:
                    return
                # The initial two calls assess each fixed-half improvement only.
                if args.cycles == 1 and not improve:
                    continue
                fixed = {v for v in current if v.bit_count() % 2 != parity}
                old_variable = current - fixed
                domain = [v for v in range(256) if v.bit_count() % 2 == parity]
                other = [v for v in range(256) if v.bit_count() % 2 != parity]
                index = {v: i for i, v in enumerate(domain)}
                rows, cols = [], []
                for r, u in enumerate(other):
                    for b in range(8):
                        rows.append(r); cols.append(index[u ^ (1 << b)])
                target = (75 if improve else len(current)) - len(fixed)
                for i in range(len(domain)):
                    rows.append(128); cols.append(i)
                matrix = coo_matrix((np.ones(len(rows)), (rows, cols)), shape=(129, 128)).tocsc()
                lower = np.full(129, -np.inf); lower[-1] = target
                upper = np.array([3 - (u in fixed) for u in other] + [target], dtype=float)
                ub = np.array([min(1, 3 - sum((v ^ (1 << b)) in fixed for b in range(8)))
                               for v in domain], dtype=float)
                assert min(ub) >= 0
                cost = (np.zeros(128) if improve else
                        np.array([1.0 if v in old_variable else 0.0 for v in domain])
                        + rng.uniform(-0.15, 0.15, 128))
                tick = time.monotonic()
                result = milp(c=cost, integrality=np.ones(128, dtype=np.uint8),
                              bounds=Bounds(0, ub), constraints=LinearConstraint(matrix, lower, upper),
                              options={'time_limit': min(args.step_seconds, remaining),
                                       'presolve': True, 'mip_rel_gap': 0.0, 'disp': False, 'threads': 1})
                record = {'cycle': cycle, 'parity': parity, 'kind': 'improve' if improve else 'diversify',
                          'target_total': target + len(fixed), 'fixed_count': len(fixed),
                          'status': int(result.status), 'message': result.message,
                          'elapsed_seconds': time.monotonic() - tick,
                          'max_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
                if result.x is not None:
                    candidate = fixed | {v for v, value in zip(domain, result.x) if value > 0.5}
                    check = exact_check(candidate)
                    record['exact_check'] = check
                    record['exchanged_out'] = len(current - candidate)
                    assert check['size'] == target + len(fixed) and check['max_ball'] <= 3
                    current = candidate
                    record['words'] = sorted(candidate)
                    record['verified_witness'] = len(candidate) >= 75
                else:
                    record['verified_witness'] = False
                records.append(record)
                args.output.write_text(json.dumps(records, indent=2) + '\n')
                print('RESULT', json.dumps(record, sort_keys=True), flush=True)
                if record['verified_witness']:
                    return
        if current == cycle_start:
            print('STOPPED_NO_CHANGE_IN_FULL_CYCLE', flush=True)
            return


if __name__ == '__main__':
    main()
