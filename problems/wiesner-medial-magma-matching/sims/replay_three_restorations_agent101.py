#!/usr/bin/env python3
"""Exact replay of the complete M309,C>=2 three-restoration exclusion."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
CENSUS_HASH = '96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81'
PATTERN_HASH = 'a1d8468cc29dc7341669b5260f08254615c6dbffbbbbfde57362931e98f1bf30'


def run(argv, **kwargs):
    return subprocess.run(argv, check=True, timeout=600, stderr=subprocess.PIPE, **kwargs)


def main():
    with tempfile.TemporaryDirectory(prefix='wiesner-three-restorations-') as name:
        tmp = Path(name)
        census, patterns, meta = (tmp / x for x in ('census.txt', 'patterns.txt', 'metadata.json'))
        with census.open('wb') as out:
            run([sys.executable, '-B', str(HERE / 'census309_agent9.py')], stdout=out)
        assert hashlib.sha256(census.read_bytes()).hexdigest() == CENSUS_HASH
        assert len(census.read_text().splitlines()) == 1479
        with patterns.open('wb') as out:
            run([sys.executable, '-B', str(HERE / 'f3_patterns_agent101.py'),
                 str(census), '--metadata', str(meta)], stdout=out)
        assert hashlib.sha256(patterns.read_bytes()).hexdigest() == PATTERN_HASH
        assert len(patterns.read_text().splitlines()) == 398
        info = json.loads(meta.read_text())
        assert (info['patterns'], info['supports'], info['patterns_with_inactive_big_colour']) == (398, 106, 115)
        executable = tmp / 'default-bound'
        run(['g++', '-O3', '-std=c++17', str(HERE / 'c2_default_bound_agent101.cpp'),
             '-o', str(executable)], stdout=subprocess.PIPE)
        with patterns.open('rb') as inp:
            result = run([str(executable)], stdin=inp, stdout=subprocess.PIPE)
        assert result.stdout == b'', result.stdout.decode()
        assert result.stderr.decode().splitlines()[-1].startswith('DONE 398 '), result.stderr.decode()
        print(json.dumps({'status': 'PASS', 'patterns': 398, 'supports': 106,
                          'inactive_big_colour_patterns': 115,
                          'excluded': 398, 'survivors': 0,
                          'input_sha256': PATTERN_HASH}, sort_keys=True))


if __name__ == '__main__':
    main()
