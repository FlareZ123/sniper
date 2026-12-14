#!/usr/bin/env python3
"""Replay exactly the 22 successful certificates for the all-order theorem.

The manifest deliberately uses the complete gap-cap checker for four pools
where the stronger ordered-minimal-gap assertion fails. No failed assertion
is treated as evidence for the theorem.
"""
import argparse
import concurrent.futures
import hashlib
import json
from pathlib import Path
import subprocess
import sys

BASE = Path(__file__).resolve().parent
sys.path.insert(0, str(BASE))
import run_distinct_pair_near as gap
import run_distinct_pair_ordered_near as ordered


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--jobs', type=int, default=3, choices=(1, 2, 3, 4))
    parser.add_argument('--cxx', default='g++')
    args = parser.parse_args()
    manifest = json.loads((BASE / 'distinct_pair_unbounded_manifest.json').read_text())
    for name, expected in manifest['source_sha256'].items():
        actual = hashlib.sha256((BASE / name).read_bytes()).hexdigest()
        if actual != expected:
            raise SystemExit(f'Source hash mismatch: {name}')
    for stem in ('distinct_pair_near', 'distinct_pair_ordered_near'):
        subprocess.run([args.cxx, '-O3', '-std=c++20', str(BASE / (stem + '.cpp')), '-o', str(BASE / stem)], check=True)

    def replay(expected):
        params = tuple(expected[k] for k in ('t', 'r', 's', 'forbidden_mode'))
        module = gap if expected['method'] == 'gap-cap' else ordered
        result = module.run(params)
        if result['status'] != 'PASS':
            raise AssertionError(result)
        actual = json.loads((BASE / result['file']).read_text())
        for key in ('pool', 'raw_vectors', 'compatible_vectors', 'nodes', 'max_nodes', 'max_gap',
                    'witness_stream_bytes', 'witness_stream_sha256'):
            if actual[key] != expected[key]:
                raise AssertionError((params, key, expected[key], actual[key]))
        return {'t': params[0], 'r': params[1], 's': params[2], 'method': expected['method'],
                'status': 'PASS', 'compatible_vectors': actual['compatible_vectors']}

    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as executor:
        results = list(executor.map(replay, manifest['cases']))
    for result in results:
        print(json.dumps(result, sort_keys=True))
    total = sum(result['compatible_vectors'] for result in results)
    assert len(results) == 22
    assert total == manifest['total_compatible_vectors'] == 26722012
    print(json.dumps({'status': 'PASS', 'cases': len(results), 'compatible_vectors': total}, sort_keys=True))


if __name__ == '__main__':
    main()
