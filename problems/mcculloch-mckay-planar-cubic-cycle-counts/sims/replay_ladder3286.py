#!/usr/bin/env python3
"""Replay all declarations of the compressed Lean certificate with bounded memory.

Usage: python3 replay_ladder3286.py Ladder3286.lean.gz [lean-executable]
Gadget checks have no mutual dependencies; check each in an isolated file,
then check all the arithmetic declarations against the exact same gadget data.
"""
import gzip
import pathlib
import re
import subprocess
import sys
import tempfile

src = gzip.open(sys.argv[1], 'rt').read()
lean = sys.argv[2] if len(sys.argv) > 2 else 'lean'
first = src.index('def g0 : Witness')
header = src[:first]
with tempfile.TemporaryDirectory() as td:
    td = pathlib.Path(td)
    def run(name, text):
        p = td / (name + '.lean')
        p.write_text(text)
        print('BEGIN', name, flush=True)
        subprocess.run([lean, '-j1', '--error=hasSorry', '-DwarningAsError=true', str(p)], check=True)
        print('PASS', name, flush=True)
    for i in range(20):
        m = re.search(rf'^def g{i} : Witness.*\n^theorem gadget{i} :.*\n', src, re.M)
        assert m is not None, i
        run(f'Gadget{i}', header + m.group() + f'\n#print axioms gadget{i}\nend Ladder3286\n')
    arith = re.sub(r'^theorem gadget\d+ :.*\n|^#print axioms gadget\d+\n', '', src, flags=re.M)
    run('Arithmetic', arith)
