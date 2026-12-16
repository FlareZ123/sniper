#!/usr/bin/env python3
"""Compile and replay the self-contained binary rank-six certificate."""
from pathlib import Path
import argparse
import hashlib
import subprocess
import tempfile

EXPECTED_CERTIFICATE = '347ca99f6634bf9fb462bd0c36b06cdbc3b098393451136817089fcc6be0c78e'
REQUIRED_LINES = [
    'nodes 3:1 4:23 5:488 6:9118 7:125962 8:1152572 9:4026400 10:1156268',
    'solutions 9:184',
    'core_witnesses=184',
    'PASS: exhaustive closure search completed and every leaf has a five-line core',
]

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--seconds', type=float, default=50.0,
                        help='Incomplete runs fail; increase for a slower machine')
    args = parser.parse_args()
    if not args.seconds > 0:
        parser.error('--seconds must be positive')
    here = Path(__file__).resolve().parent
    expected = (here / 'closed_spread_core_certificates.txt').read_bytes()
    if hashlib.sha256(expected).hexdigest() != EXPECTED_CERTIFICATE:
        raise AssertionError('The committed terminal-certificate bytes changed')
    with tempfile.TemporaryDirectory(prefix='rank6-closed-spread-') as name:
        work = Path(name)
        exe = work / 'closed_spread_search'
        subprocess.run(['g++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-pedantic',
                        str(here / 'closed_spread_search.cpp'), '-o', str(exe)], check=True)
        output = work / 'certificates.txt'
        run = subprocess.run([str(exe), str(output), str(args.seconds)],
                             check=True, capture_output=True, text=True)
        lines = run.stdout.splitlines()
        if (len(lines) != 5 or not lines[0].startswith('complete=1 seconds=') or
            not lines[0].endswith(' branches=46791267 conflicts=40320436') or
            lines[1:] != REQUIRED_LINES):
            raise AssertionError(f'Unexpected complete output:\n{run.stdout}')
        if output.read_bytes() != expected:
            raise AssertionError('Terminal configurations or core witnesses differ')
        print(run.stdout, end='')
        print('PASS: every generated configuration and witness matches the certificate.')

if __name__ == '__main__':
    main()
