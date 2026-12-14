#!/usr/bin/env python3
"""Prepare/replay the nine-module source-graph length-six classification.

Uses the sibling six73-review exact-source preparer. --prepare-only checks
relocation, regenerates the original source, and copies a clean build bundle
without rerunning its already verified witnesses.
"""
from __future__ import annotations
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parent
BUILD = ROOT/'graph-build'
FLAGS = ['--trust=0', '--error=hasSorry', '-DwarningAsError=true', '-j1']
ALLOWED = {'propext', 'Classical.choice', 'Quot.sound'}
ORIGINAL_BLOB = '161477c554b2f7959e0eea312c98e00dcb665697'
MODULES = ['SpiderSix6', 'GraphModel73', 'ObjectColumnsSix73', 'GraphObjects73',
           'WeightMinimum73', 'GraphFidelity73', 'UpperLabelsSix73',
           'UpperThreeSix73', 'ExactChromaticSix73']


def pin(raw):
    return {'source_bytes': len(raw),
            'source_git_blob': hashlib.sha1(f'blob {len(raw)}\0'.encode()+raw).hexdigest(),
            'source_sha256': hashlib.sha256(raw).hexdigest()}


def prepare(lean):
    candidates = [ROOT.parent/'six73-review/replay_lean73.py', ROOT.parent/'replay_lean73.py']
    preparer = next((p for p in candidates if p.is_file()), None)
    if preparer is None:
        raise FileNotFoundError('Expected sibling six73-review/replay_lean73.py')
    subprocess.run([sys.executable, str(preparer), lean, '--prepare-only'], check=True)
    original = (preparer.parent/'replay-build/SpiderSix6.lean').read_bytes()
    if pin(original)['source_git_blob'] != ORIGINAL_BLOB:
        raise ValueError('Original source pin changed')
    BUILD.mkdir(exist_ok=True)
    (BUILD/'SpiderSix6.lean').write_bytes(original)
    prepared = []
    for name in MODULES:
        raw = original if name == 'SpiderSix6' else (ROOT/(name+'.lean')).read_bytes()
        (BUILD/(name+'.lean')).write_bytes(raw)
        prepared.append({'module': name, **pin(raw)})
    (BUILD/'prepared-sources.json').write_text(json.dumps(prepared, indent=2)+'\n')
    print('PREPARED: nine exact source modules; original blob '+ORIGINAL_BLOB, flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('lean', nargs='?', default='lean')
    parser.add_argument('--prepare-only', action='store_true')
    args = parser.parse_args()
    lean = str(Path(args.lean).resolve()) if '/' in args.lean else args.lean
    prepare(lean)
    if args.prepare_only:
        return
    records, bundle = [], []
    for name in MODULES:
        command = [lean, *FLAGS, '-o', name+'.olean', name+'.lean']
        start = time.monotonic()
        result = subprocess.run(command, cwd=BUILD, env=dict(os.environ, LEAN_PATH=str(BUILD)),
                                capture_output=True, text=True)
        elapsed = time.monotonic()-start
        output = result.stdout+result.stderr
        (BUILD/(name+'-build.log')).write_text(output)
        reports = re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]", output, re.S)
        axioms = {decl: [a.strip() for a in ax.split(',') if a.strip()] for decl, ax in reports}
        if result.returncode or 'sorryAx' in output or not reports:
            raise RuntimeError(f'{name} failed: {output}')
        if any(set(value)-ALLOWED for value in axioms.values()):
            raise RuntimeError(f'{name}: nonstandard transitive axiom')
        raw = (BUILD/(name+'.lean')).read_bytes()
        records.append({'module': name, 'command': command, 'exit_code': 0, 'seconds': elapsed,
                        **pin(raw), 'axiom_reports': axioms,
                        'log_sha256': hashlib.sha256(output.encode()).hexdigest()})
        bundle += [f'=== {name} ===\n', output, '\n']
        print(f'PASS {name}: {len(reports)} named axiom reports', flush=True)
    version = subprocess.run([lean, '--version'], check=True, capture_output=True, text=True).stdout.strip()
    report = {'verdict': 'PASS', 'lean_version': version, 'strict_flags': FLAGS,
              'module_count': len(records), 'named_axiom_reports': sum(len(r['axiom_reports']) for r in records),
              'original_source_git_blob': ORIGINAL_BLOB, 'modules': records}
    (BUILD/'full-graph-report.json').write_text(json.dumps(report, indent=2)+'\n')
    (BUILD/'full-graph-logs.txt').write_text(''.join(bundle))


if __name__ == '__main__':
    main()
