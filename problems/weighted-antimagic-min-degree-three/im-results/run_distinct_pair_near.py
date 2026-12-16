#!/usr/bin/env python3
import argparse
import concurrent.futures
import hashlib
import json
from pathlib import Path
import subprocess
import sys

BASE = Path(__file__).resolve().parent

def run(case):
    t, r, s, mode = case
    proc = subprocess.Popen([str(BASE / 'distinct_pair_near'), *(str(v) for v in case)], stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    sha = hashlib.sha256()
    count = 0
    while chunk := proc.stdout.read(1024 * 1024):
        sha.update(chunk)
        count += len(chunk)
    err = proc.stderr.read().decode()
    exitcode = proc.wait()
    summary = json.loads(err)
    summary['exit_code'] = exitcode
    summary['witness_stream_bytes'] = count
    summary['witness_stream_sha256'] = sha.hexdigest()
    if summary['status'] == 'PASS':
        assert exitcode == 0
        assert count == summary['compatible_vectors'] * summary['record_bytes']
        assert summary['raw_vectors'] == 3 * (summary['pair_sum_span'] + 4) ** (t - 1)
    name = f'distinct_pair_near_t{t}_r{r}_s{s}_m{mode}.json'
    (BASE / name).write_text(json.dumps(summary, indent=2, sort_keys=True) + '\n')
    return {'case': case, 'status': summary['status'], 'file': name, 'cases': summary.get('compatible_vectors', summary.get('cases')), 'offsets': summary.get('offsets')}

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument('case', nargs='*', type=int)
    args = parser.parse_args()
    if args.case:
        if len(args.case) != 4:
            parser.error('specify t r s mode, or no arguments for the standard batch')
        print(json.dumps(run(tuple(args.case))))
    else:
        cases = [(6, r, s, 1) for r in range(3) for s in range(3)]
        cases += [(5, r, 0, 1) for r in range(3)]
        cases += [(5, 0, s, 1) for s in (1, 2)]
        with concurrent.futures.ThreadPoolExecutor(max_workers=3) as executor:
            for item in executor.map(run, cases):
                print(json.dumps(item), flush=True)
