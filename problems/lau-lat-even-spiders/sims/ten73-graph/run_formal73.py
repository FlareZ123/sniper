#!/usr/bin/env python3
"""Compile frozen witnesses and the new source-graph correspondence.

Each checked file has a source digest, complete compiler log, elapsed time,
and exit status. Exactly two lean processes may run concurrently.
"""
from __future__ import annotations
import concurrent.futures
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parent
DIR = ROOT / 'lean'
LOGS = ROOT / 'formal-logs'
LOGS.mkdir(exist_ok=True)
LEAN = Path(sys.argv[1]).resolve()
ALLOWED = {'propext', 'Classical.choice', 'Quot.sound'}
ENV = dict(os.environ, LEAN_PATH=str(DIR))
FLAGS = ['-j1', '--trust=0', '--error=hasSorry', '-DwarningAsError=true']


def run(name):
    source = DIR / (name + '.lean')
    started = time.monotonic()
    command = [str(LEAN), *FLAGS, '-o', name + '.olean', name + '.lean']
    result = subprocess.run(command, cwd=DIR, env=ENV, capture_output=True, text=True)
    seconds = time.monotonic() - started
    output = result.stdout + result.stderr
    (LOGS / (name + '.log')).write_text(output)
    reports = re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]", output, re.S)
    axiom_reports = {decl: [x.strip() for x in axioms.split(',') if x.strip()] for decl, axioms in reports}
    assert result.returncode == 0, f'{name} failed: {output[-8000:]}'
    assert 'sorryAx' not in output
    for declaration, axioms in axiom_reports.items():
        assert set(axioms) <= ALLOWED, (declaration, axioms)
    assert axiom_reports, f'No axiom report in {name}'
    raw = source.read_bytes()
    record = dict(module=name, exit_code=result.returncode, seconds=seconds,
                  source_sha256=hashlib.sha256(raw).hexdigest(),
                  source_git_blob=hashlib.sha1(f'blob {len(raw)}\0'.encode() + raw).hexdigest(),
                  bytes=len(raw), axiom_reports=axiom_reports,
                  log='formal-logs/' + name + '.log')
    (LOGS / (name + '.json')).write_text(json.dumps(record, indent=2) + '\n')
    print(f'PASS {name}: {seconds:.2f}s {len(reports)} named axiom reports', flush=True)
    return record


def write_report(results, version):
    report = dict(verdict='PASS', lean_version=version, flags=FLAGS, jobs=2,
                  tool_binary=str(LEAN), modules=len(results), reports=results,
                  compiler_log_bundle='formal-logs.txt')
    (ROOT / 'formal-report.json').write_text(json.dumps(report, indent=2) + '\n')
    bundle = []
    for result in results:
        bundle += [f"=== {result['module']} ===\n",
                   f"source_git_blob: {result['source_git_blob']}\n",
                   f"source_sha256: {result['source_sha256']}\n",
                   f"flags: {' '.join(FLAGS)}\n",
                   (ROOT / result['log']).read_text(), '\n']
    (ROOT / 'formal-logs.txt').write_text(''.join(bundle))
    print(f'PASS all {len(results)} modules', flush=True)


def main():
    version = subprocess.run([str(LEAN), '--version'], capture_output=True, text=True, check=True).stdout.strip()
    for name, expected in {
        'Core': '61f3d89938012838dfe017bc31b54480f406d14d',
        'Bound': 'cd24ec3d2c42674451bdf3e286eeb52592ad80d8',
    }.items():
        raw = (DIR / (name + '.lean')).read_bytes()
        got = hashlib.sha1(f'blob {len(raw)}\0'.encode() + raw).hexdigest()
        assert got == expected, (name, 'Original source pin changed', got)
    results = [run('Core'), run('Bound'), run('GraphModel73'), run('GraphObjects73')]
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
        results.extend(pool.map(run, [f'W{k}' for k in range(3, 70)]))
    results += [run('Aggregate'), run('GraphBridge73'), run('WeightMinimum73'),
                run('GraphFidelity73'), run('UpperThree73'), run('ExactChromatic73')]
    write_report(results, version)


if __name__ == '__main__':
    main()
