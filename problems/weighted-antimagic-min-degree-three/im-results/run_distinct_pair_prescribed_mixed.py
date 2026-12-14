#!/usr/bin/env python3
"""Compile, replay, and hash complete prescribed-maximal-mixed certificates."""
import argparse
import concurrent.futures
import hashlib
import json
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
SOURCE = HERE / 'distinct_pair_prescribed_mixed.cpp'
EXE = HERE / 'distinct_pair_prescribed_mixed'

def run(t):
    process = subprocess.Popen([str(EXE), str(t)], stdout=subprocess.PIPE,
                               stderr=subprocess.PIPE)
    digest = hashlib.sha256()
    count = 0
    while chunk := process.stdout.read(1024 * 1024):
        digest.update(chunk)
        count += len(chunk)
    error_output = process.stderr.read().decode()
    if process.wait():
        raise RuntimeError(error_output)
    result = json.loads(error_output)
    assert result['status'] == 'PASS'
    assert count == result['record_bytes'] * result['prescribed_mask_instances']
    result['witness_stream_bytes'] = count
    result['witness_stream_sha256'] = digest.hexdigest()
    result['source_sha256'] = hashlib.sha256(SOURCE.read_bytes()).hexdigest()
    (HERE / f'distinct_pair_prescribed_mixed_t{t}.json').write_text(
        json.dumps(result, indent=2, sort_keys=True) + '\n')
    print(json.dumps(result, sort_keys=True), flush=True)
    return result

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--t', type=int, nargs='+', default=[5, 6], choices=[5, 6])
    args = parser.parse_args()
    subprocess.run(['g++', '-std=c++20', '-O3', str(SOURCE), '-o', str(EXE)], check=True)
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as executor:
        list(executor.map(run, args.t))

if __name__ == '__main__':
    main()
