#!/usr/bin/env python3
"""Rebuild the exact original A6 proof and replay its closed-type audit.

Run from a repository checkout; canonical inputs are hash checked.  No download
or search is performed.  --prepare-only regenerates and checks the exact source
without compiling it, useful for checking relocation of this evidence packet.
"""
from __future__ import annotations

import argparse
import gzip
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
INPUTS = {
    'SpiderSix6Core.lean.gz': '2c593a8ae400d8786b9e8da8c0c5d986d78cec31',
    'SpiderSix6Edges.txt': '9a0c25cfacaec8fb66bd1e53d3286612445bf611',
    'build_spider_six6.py': '61d0ddcddb8a066cb6ea1cb03ef4116a97b81cab',
}
GENERATED = '161477c554b2f7959e0eea312c98e00dcb665697'


def blob(raw):
    return hashlib.sha1(f'blob {len(raw)}\0'.encode() + raw).hexdigest()


def find_input(name, expected):
    relative = Path('problems/lau-lat-even-spiders/sims') / name
    choices = [ROOT / 'lean' / name]
    choices += [p / relative for p in (ROOT, *ROOT.parents)]
    for path in choices:
        if path.is_file():
            raw = path.read_bytes()
            if blob(raw) != expected:
                raise ValueError(f'Exact input changed: {path}')
            return raw
    raise FileNotFoundError(relative)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('lean', nargs='?', default='lean')
    parser.add_argument('--prepare-only', action='store_true')
    args = parser.parse_args()
    build = ROOT / 'replay-build'
    build.mkdir(exist_ok=True)
    for name, expected in INPUTS.items():
        (build / name).write_bytes(find_input(name, expected))
    (build / 'SpiderSix6Core.lean').write_bytes(
        gzip.decompress((build / 'SpiderSix6Core.lean.gz').read_bytes()))
    subprocess.run([sys.executable, str(build / 'build_spider_six6.py'),
                    str(build / 'SpiderSix6.lean')], check=True, cwd=build)
    generated = (build / 'SpiderSix6.lean').read_bytes()
    if blob(generated) != GENERATED:
        raise ValueError('Expanded original proof differs from its frozen blob')
    shutil.copyfile(ROOT / 'lean/AuditSix73.lean', build / 'AuditSix73.lean')
    if args.prepare_only:
        print(json.dumps({'prepared': True, 'bytes': len(generated),
                          'git_blob': GENERATED}))
        return
    environment = dict(os.environ, LEAN_PATH=str(build))
    records = []
    for source in ['SpiderSix6', 'AuditSix73']:
        command = [args.lean, '--trust=0', '--error=hasSorry',
                   '-DwarningAsError=true', '-j1', '-o',
                   source + '.olean', source + '.lean']
        result = subprocess.run(command, cwd=build, env=environment,
                                stdout=subprocess.PIPE,
                                stderr=subprocess.STDOUT, text=True)
        (build / (source + '.log')).write_text(result.stdout)
        records.append({'source': source, 'exit_code': result.returncode})
        if result.returncode:
            print(result.stdout)
            raise SystemExit(result.returncode)
    print(json.dumps({'status': 'PASS', 'modules': records}, indent=2))


if __name__ == '__main__':
    main()
