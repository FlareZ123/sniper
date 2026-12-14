#!/usr/bin/env python3
"""Reproduce the complete M=309,C=2 cyclic receiver exclusion.

Exact integer computation. Requires Python3 and a C++17 g++ compiler.
All subprocess failures/timeouts are failures, never mathematical exclusions.
"""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
LEDGER = json.loads((HERE / 'c2_cyclic_certificate_agent101.json').read_text())


def run(argv, *, stdin=None, stdout=None, timeout=1800):
    result = subprocess.run(argv, stdin=stdin, stdout=stdout,
                            stderr=subprocess.PIPE, timeout=timeout, check=True)
    # One bounded completion line, without flooding CI with the input census.
    lines = result.stderr.decode().splitlines()
    if lines:
        print(lines[-1], flush=True)
    return result


def check(path):
    raw = path.read_bytes()
    actual = {'lines': len(raw.splitlines()), 'sha256': hashlib.sha256(raw).hexdigest()}
    assert actual == LEDGER[path.name], (path.name, actual, LEDGER[path.name])
    return actual


def main():
    with tempfile.TemporaryDirectory(prefix='wiesner-c2-cycle-') as name:
        tmp = Path(name)
        census = tmp / 'census309.txt'
        patterns = tmp / 'cyclic2.txt'
        first = tmp / 'cyclic2_survivors.txt'
        second_input = tmp / 'cyclic2_stage2_input.txt'
        second = tmp / 'cyclic2_stage2_results.txt'
        with census.open('wb') as out:
            run([sys.executable, '-B', str(HERE / 'census309_agent9.py')], stdout=out)
        check(census)
        with patterns.open('wb') as out:
            run([sys.executable, '-B', str(HERE / 'c2_cyclic_agent101.py'), str(census)], stdout=out)
        check(patterns)
        for stem in ('c2_default_bound_agent101', 'c2_joint_bound_agent101'):
            run(['g++', '-O3', '-std=c++17', str(HERE / (stem + '.cpp')),
                 '-o', str(tmp / stem)], timeout=120)
        with patterns.open('rb') as inp, first.open('wb') as out:
            run([str(tmp / 'c2_default_bound_agent101')], stdin=inp, stdout=out)
        check(first)
        supports = [line.split() for line in census.read_text().splitlines()]
        with second_input.open('w') as out:
            for line in first.read_text().splitlines():
                fields = line.split()
                assert len(fields) == 90 and int(fields[1]) <= 12
                index = int(fields[0])
                out.write(' '.join([fields[0], *supports[index], *fields[2:]]) + '\n')
        check(second_input)
        with second_input.open('rb') as inp, second.open('wb') as out:
            run([str(tmp / 'c2_joint_bound_agent101')], stdin=inp, stdout=out)
        check(second)
        cases = [list(map(int, line.split())) for line in second.read_text().splitlines()]
        assert cases == LEDGER['stage2_survivors']
        assert all(len(case) == 90 and case[1] > 12 for case in cases)
        print(json.dumps({'status': 'PASS', 'supports': 1479, 'cyclic_patterns': 11969,
                          'stage1_excluded': 11956, 'stage2_excluded': len(cases),
                          'surviving_cyclic_patterns': 0}, sort_keys=True))


if __name__ == '__main__':
    main()
