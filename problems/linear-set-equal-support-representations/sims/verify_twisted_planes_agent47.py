#!/usr/bin/env python3
"""Run the exact Lean certificate in five bounded slices, avoiding a large
single-file kernel reduction. Pass an optional Lean executable as argv[1].
"""
from pathlib import Path
import tempfile
import subprocess
import sys

source=Path(__file__).with_name('TwistedConePlanes_agent47.lean').read_text()
pre=source[:source.index('\ndef s3')]
blocks=[('3',source[:source.index('\ndef s4')]+'\nend TwistedConePlanes\n'),
        ('4',pre+source[source.index('\ndef s4'):source.index('\ndef s5')]+'\nend TwistedConePlanes\n')]
start=source.index('\ndef s5')
header=pre+source[start:source.index('\ndef ts5_1')]
for k in range(1,4):
    a=source.index(f'\ndef ts5_{k}')
    b=source.index(f'\ndef ts5_{k+1}') if k<3 else source.index('\nend TwistedConePlanes')
    blocks.append((f'5_{k}',header+source[a:b]+'\nend TwistedConePlanes\n'))
lean=sys.argv[1] if len(sys.argv)>1 else 'lean'
with tempfile.TemporaryDirectory() as tmp:
    for label,block in blocks:
        path=Path(tmp)/f'Twisted{label}.lean'
        path.write_text(block)
        print(f'--- slice {label} ---',flush=True)
        subprocess.run([lean,str(path)],check=True)
print('PASS: all five kernel-checked slices',flush=True)
