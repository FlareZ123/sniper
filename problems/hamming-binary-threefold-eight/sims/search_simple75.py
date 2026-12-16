"""Bounded constructive search for a simple three-fold radius-one Q8 packing.

Solver answers are search aids. Any found witness is separately checked using
integer arithmetic over all 256 balls. A timed-out search proves nothing.
"""

import argparse
import json
import os
import resource
import sys
import threading
import time
from pathlib import Path

import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import coo_matrix


W74 = [0, 5, 10, 11, 14, 17, 28, 29, 31, 37, 38, 43, 45, 46, 48, 50,
       51, 52, 64, 69, 71, 72, 73, 82, 86, 90, 91, 92, 98, 102, 119,
       121, 123, 124, 125, 130, 134, 135, 137, 146, 148, 152, 153,
       154, 159, 160, 167, 168, 171, 172, 179, 180, 183, 190, 195,
       196, 201, 204, 206, 209, 211, 212, 223, 224, 226, 229, 235,
       237, 239, 241, 245, 248, 250, 254]


def exact_check(words):
    words = sorted(words)
    assert len(set(words)) == len(words)
    assert all(0 <= v < 256 for v in words)
    chosen = set(words)
    counts = [sum(v in chosen for v in [u] + [u ^ (1 << b) for b in range(8)])
              for u in range(256)]
    return {"size": len(words), "max_ball": max(counts),
            "histogram": {str(i): counts.count(i) for i in sorted(set(counts))},
            "incidences": sum(counts),
            "even_count": sum(v.bit_count() % 2 == 0 for v in words),
            "selected_edges": sum((v ^ (1 << b)) in chosen for v in words for b in range(8)) // 2}


def memory_guard(output):
    while True:
        try:
            for line in Path('/proc/self/status').read_text().splitlines():
                if line.startswith('VmRSS:'):
                    rss_kib = int(line.split()[1])
                    if rss_kib > 950_000:
                        report = {"status": "memory_guard", "rss_kib": rss_kib,
                                  "warning": "Search terminated; no mathematical conclusion."}
                        output.write_text(json.dumps(report, indent=2) + '\n')
                        print(json.dumps(report), flush=True)
                        os._exit(88)
        except OSError:
            pass
        time.sleep(1)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--mode', choices=['local', 'global'], required=True)
    ap.add_argument('--seconds', type=float, required=True)
    ap.add_argument('--removals', type=int, default=6)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    threading.Thread(target=memory_guard, args=(args.output,), daemon=True).start()

    print('EXACT_SOURCE_WITNESS', json.dumps(exact_check(W74), sort_keys=True), flush=True)
    assert exact_check(W74)['max_ball'] == 3
    rows, cols, vals, lower, upper = [], [], [], [], []

    def row(coeffs, lo=-np.inf, hi=np.inf):
        r = len(lower)
        for col, val in coeffs:
            if val:
                rows.append(r); cols.append(col); vals.append(val)
        lower.append(lo); upper.append(hi)

    for u in range(256):
        row([(u, 1)] + [(u ^ (1 << b), 1) for b in range(8)], hi=3)
    row([(v, 1) for v in range(256)], lo=75, hi=75)
    lb, ub = np.zeros(256), np.ones(256)
    if args.mode == 'local':
        row([(v, 1) for v in W74], lo=74 - args.removals)
        scope = {'kind': 'local_trade', 'max_removals_from_W74': args.removals,
                 'max_Hamming_distance_from_W74': 2 * args.removals + 1}
    else:
        # Every size75 packing has an edge: 8M - 2E <= 3(256-M), so E>=29.
        # Translate an endpoint from the smaller parity part to0, map edge to{0,1}.
        lb[0] = lb[1] = 1
        row([(v, 1) for v in range(256) if v.bit_count() % 2 == 0], lo=31, hi=37)
        # Sort the coordinate counts on bits1..7; these permutations fix0 and1.
        for b in range(1, 7):
            row([(v, ((v >> b) & 1) - ((v >> (b + 1)) & 1)) for v in range(256)], hi=0)
        scope = {'kind': 'global_simple_75', 'fixed_selected': [0, 1],
                 'even_count_interval': [31, 37], 'sorted_coordinate_bits': list(range(1, 8))}
    matrix = coo_matrix((np.array(vals, dtype=np.float64),
                         (np.array(rows, dtype=np.int32), np.array(cols, dtype=np.int32))),
                        shape=(len(lower), 256)).tocsc()
    print('MODEL', json.dumps({'scope': scope, 'rows': len(lower), 'nonzeros': matrix.nnz,
                               'time_limit': args.seconds, 'pid': os.getpid()}, sort_keys=True), flush=True)
    start = time.monotonic()
    result = milp(c=np.zeros(256), integrality=np.ones(256, dtype=np.uint8),
                  bounds=Bounds(lb, ub),
                  constraints=LinearConstraint(matrix, np.array(lower), np.array(upper)),
                  options={'time_limit': args.seconds, 'presolve': True, 'mip_rel_gap': 0.0,
                           'disp': True, 'threads': 1})
    report = {'scope': scope, 'solver_status': int(result.status), 'success': bool(result.success),
              'message': result.message, 'elapsed_seconds': time.monotonic() - start,
              'max_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    for key in ['fun', 'mip_node_count', 'mip_dual_bound', 'mip_gap']:
        value = result.get(key)
        report[key] = None if value is None else float(value)
    if result.x is not None:
        words = [v for v, value in enumerate(result.x) if value > 0.5]
        report['maximum_integrality_error'] = float(np.max(np.abs(result.x - np.rint(result.x))))
        report['words'] = words
        report['exact_check'] = exact_check(words)
        report['verified_witness'] = (len(words) == 75 and report['exact_check']['max_ball'] <= 3)
        if args.mode == 'local':
            report['removed_from_W74'] = sorted(set(W74) - set(words))
            report['added_to_W74'] = sorted(set(words) - set(W74))
    else:
        report['verified_witness'] = False
    args.output.write_text(json.dumps(report, indent=2) + '\n')
    print('FINAL_REPORT', json.dumps(report, sort_keys=True), flush=True)


if __name__ == '__main__':
    main()
