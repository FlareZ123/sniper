#!/usr/bin/env python3
"""Reproduce the exact spread-closure certificate from its primary dataset."""
from pathlib import Path
import argparse
import hashlib
import subprocess
import tempfile
import urllib.request
import zipfile

URL = 'https://www.moi.math.bas.bg/~svetlana/resPG52allLineSpreads.zip'
ZIP_SHA = '41913ec9ad4a7c1080f0132a5b2fe4a153609472a9cbc0f79e56b6184fa84585'
TEXT_SHA = '59294364fedd68b0a30eb2b9e271328ea07591054479c5b9114b4a7fbfe2c38d'
EXPECTED = '''records=131044 geometry_rows=63 geometry_rank=6 binary_lines=651
wedge_rank_histogram 9:2 10:3 11:14 12:29 13:192 14:6101 15:124703
closure_survivors=2 by_rank 9:2
'''

def checked(data, expected):
    actual = hashlib.sha256(data).hexdigest()
    if actual != expected:
        raise ValueError(f'SHA-256 mismatch: {actual}, expected {expected}')
    return data

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--zip', type=Path, help='Use an already downloaded primary ZIP')
    args = parser.parse_args()
    here = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory(prefix='rank6-spread-') as name:
        work = Path(name)
        if args.zip:
            data = args.zip.read_bytes()
        else:
            with urllib.request.urlopen(URL, timeout=60) as response:
                data = response.read()
        archive = work / 'source.zip'
        archive.write_bytes(checked(data, ZIP_SHA))
        with zipfile.ZipFile(archive) as source:
            matches = [p for p in source.namelist() if p.endswith('resPG52allLineSpreads.txt')]
            if len(matches) != 1:
                raise ValueError(f'Expected one exact source text, got {matches}')
            text = checked(source.read(matches[0]), TEXT_SHA)
        source_text = work / 'source.txt'
        source_text.write_bytes(text)
        exe = work / 'spread_wedge_filter'
        subprocess.run(['g++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-pedantic',
                        str(here / 'spread_wedge_filter.cpp'), '-o', str(exe)], check=True)
        output = work / 'survivors.txt'
        run = subprocess.run([str(exe), str(source_text), str(output)],
                             check=True, capture_output=True, text=True)
        if run.stdout != EXPECTED:
            raise AssertionError(f'Unexpected complete output:\n{run.stdout}')
        if output.read_bytes() != (here / 'wedge_survivors.txt').read_bytes():
            raise AssertionError('Surviving spread records differ from the committed certificate')
        print(run.stdout, end='')
        print('PASS: primary input hashes, exhaustive closure output, and survivor bytes agree.')

if __name__ == '__main__':
    main()
