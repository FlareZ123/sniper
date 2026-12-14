#!/usr/bin/env python3
"""Literal checks of the new thin-factor construction, orders 15 through 35."""
import argparse
import json
from pathlib import Path
from excess_rectangle_replication44 import bridged_cliques, literal_check


def parameters(n):
    assert isinstance(n, int) and n >= 15
    q, t = divmod(n, 5)
    b, d = ((q, q), (q-1, q+1), (q+1, q), (q, q+1), (q+2, q))[t]
    assert b >= 2 and d >= 2 and max(b, d) >= 3
    assert 2*b + 3*d == n
    degree = min(b-1, d-1)
    assert degree == q-2 if t == 1 else degree == q-1
    return b, d, degree


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    records = []
    H, Hin = bridged_cliques(1, 1)
    for n in range(15, 36):
        b, d, degree = parameters(n)
        K, Kin = bridged_cliques(b, d)
        result = literal_check(H, K, Hin, Kin, 2, f'thin_all_order_{n}')
        assert result['n'] == n
        assert result['minimum_degree'] == degree
        assert result['connected']
        assert result['edges'] % 2 == 1
        assert result['sole_error_value'] == 2
        assert result['distance_one_from_parity']
        assert 5*degree < n
        result.update({'outside_clique': b, 'inside_clique': d})
        records.append(result)
    result = {'status': 'PASS', 'literal_cases': len(records),
              'ordered_entries': sum(x['ordered_entries'] for x in records),
              'orders': [15, 35], 'records': records}
    if args.output:
        args.output.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k != 'records'}, indent=2))


if __name__ == '__main__':
    main()
