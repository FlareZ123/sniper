"""Global size75 construction attempt with a certified size74 MIP start."""
import argparse
import json
import os
import resource
import threading
import time
from pathlib import Path

import numpy as np
from scipy.optimize._highspy import _core as highsc
from scipy.sparse import coo_matrix
from search_simple75 import W74, exact_check


def canonical_source():
    words = set(W74)
    # W74 has39 even and35 odd words; use an odd edge endpoint as origin.
    a, bit = next((v, b) for v in W74 if v.bit_count() % 2 == 1
                  for b in range(8) if (v ^ (1 << b)) in words)
    shifted = {v ^ a for v in words}
    counts = [sum((v >> b) & 1 for v in shifted) for b in range(8)]
    order = [bit] + sorted((b for b in range(8) if b != bit), key=lambda b: (counts[b], b))
    transformed = {sum(((v >> b) & 1) << j for j, b in enumerate(order)) for v in shifted}
    assert 0 in transformed and 1 in transformed
    assert exact_check(transformed)['even_count'] == 35
    assert exact_check(transformed)['max_ball'] == 3
    return transformed, {'translation': a, 'old_coordinate_order': order}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--seconds', type=float, default=300)
    ap.add_argument('--max-rss-kib', type=int, default=250000)
    ap.add_argument('--radius2-cuts', action='store_true')
    ap.add_argument('--min-even', type=int, default=33)
    ap.add_argument('--pool-limit', type=int, default=2000)
    ap.add_argument('--heuristic-effort', type=float, default=0.05)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    def guard():
        while True:
            for line in Path('/proc/self/status').read_text().splitlines():
                if line.startswith('VmRSS:') and int(line.split()[1]) > args.max_rss_kib:
                    result = {'status': 'memory_guard', 'rss_kib': int(line.split()[1]),
                              'warning': 'No mathematical conclusion.'}
                    args.output.write_text(json.dumps(result, indent=2) + '\n')
                    print('FINAL_REPORT', json.dumps(result), flush=True)
                    os._exit(88)
            time.sleep(0.5)
    threading.Thread(target=guard, daemon=True).start()
    source, transformation = canonical_source()
    rows, cols, values, lower, upper = [], [], [], [], []
    def row(coeffs, lo=-np.inf, hi=np.inf):
        r = len(lower)
        for col, value in coeffs:
            if value:
                rows.append(r); cols.append(col); values.append(value)
        lower.append(lo); upper.append(hi)
    for u in range(256):
        row([(u, 1)] + [(u ^ (1 << b), 1) for b in range(8)], hi=3)
    row([(v, 1) for v in range(256)], lo=74, hi=75)
    row([(v, 1) for v in range(256) if v.bit_count() % 2 == 0], lo=args.min_even, hi=37)
    for b in range(1, 7):
        row([(v, ((v >> b) & 1) - ((v >> (b+1)) & 1)) for v in range(256)], hi=0)
    if args.radius2_cuts:
        for u in range(256):
            row([(u, 4)] + [(v, 1) for v in range(256) if 1 <= (u ^ v).bit_count() <= 2], hi=13)
    for u in [0, 1]:
        row([(v, 1) for v in range(256) if (u ^ v).bit_count() == 2], hi=7)
    matrix = coo_matrix((np.array(values, dtype=float), (rows, cols)),
                        shape=(len(lower), 256)).tocsc()
    x0 = np.array([float(v in source) for v in range(256)])
    assert np.all(matrix @ x0 >= np.array(lower))
    assert np.all(matrix @ x0 <= np.array(upper))
    lp = highsc.HighsLp()
    lp.num_col_ = 256
    lp.num_row_ = len(lower)
    lp.col_cost_ = -np.ones(256)
    lp.col_lower_ = np.array([1.0 if v in [0, 1] else 0.0 for v in range(256)])
    lp.col_upper_ = np.ones(256)
    lp.row_lower_ = np.array(lower)
    lp.row_upper_ = np.array(upper)
    lp.integrality_ = [highsc.HighsVarType.kInteger] * 256
    lp.a_matrix_.start_ = matrix.indptr.astype(np.int32)
    lp.a_matrix_.index_ = matrix.indices.astype(np.int32)
    lp.a_matrix_.value_ = matrix.data
    # HiGHS's default sparse-matrix format is column-wise.
    solver = highsc._Highs()
    for key, value in [('threads', 1), ('time_limit', args.seconds), ('mip_rel_gap', 0.0),
                       ('output_flag', True), ('mip_heuristic_effort', args.heuristic_effort),
                       ('mip_pool_soft_limit', args.pool_limit), ('mip_pool_age_limit', 10),
                       ('mip_lp_age_limit', 5)]:
        assert solver.setOptionValue(key, value) == highsc.HighsStatus.kOk
    assert solver.passModel(lp) == highsc.HighsStatus.kOk
    assert solver.setSolution(256, np.arange(256, dtype=np.int32), x0) == highsc.HighsStatus.kOk
    print('EXACT_MIP_START', json.dumps({'words': sorted(source), 'check': exact_check(source),
                                        'transformation': transformation}), flush=True)
    print('MODEL', json.dumps({'rows': len(lower), 'nonzeros': matrix.nnz,
                               'time_limit': args.seconds, 'max_rss_kib': args.max_rss_kib,
                               'min_even': args.min_even, 'pool_limit': args.pool_limit,
                               'heuristic_effort': args.heuristic_effort}), flush=True)
    start = time.monotonic()
    status = solver.run()
    info = solver.getInfo()
    solution = solver.getSolution()
    report = {'run_status': str(status), 'model_status': str(solver.getModelStatus()),
              'elapsed_seconds': time.monotonic() - start,
              'max_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
              'objective': info.objective_function_value,
              'mip_node_count': info.mip_node_count,
              'mip_dual_bound': info.mip_dual_bound, 'mip_gap': info.mip_gap,
              'transformation': transformation, 'verified_witness': False}
    report['min_even'] = args.min_even
    report['max_even'] = 37
    report['pool_limit'] = args.pool_limit
    report['heuristic_effort'] = args.heuristic_effort
    if solution.value_valid:
        words = [v for v, value in enumerate(solution.col_value) if value > 0.5]
        report['words'] = words
        report['exact_check'] = exact_check(words)
        report['verified_witness'] = len(words) == 75 and report['exact_check']['max_ball'] <= 3
    args.output.write_text(json.dumps(report, indent=2) + '\n')
    print('FINAL_REPORT', json.dumps(report, sort_keys=True), flush=True)


if __name__ == '__main__':
    main()
