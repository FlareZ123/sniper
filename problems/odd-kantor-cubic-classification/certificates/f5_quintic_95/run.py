#!/usr/bin/env python3
"""Clean replay: Python 3, NumPy, C++17 compiler; exact integer arithmetic."""
import os, shutil, subprocess, sys, tempfile
from pathlib import Path
base=Path(__file__).resolve().parent
with tempfile.TemporaryDirectory(prefix='f5-quintic-95-') as tmp:
    dest=Path(tmp)
    for f in ('f5_local.py','f5_global.cpp','radical.py','f5_complete_local.py','f5_lower.py'):
        shutil.copyfile(base/f,dest/f)
    env=dict(os.environ,OPENBLAS_NUM_THREADS='1')
    def run(*cmd):subprocess.run(cmd,cwd=dest,env=env,check=True)
    run(sys.executable,'f5_local.py')
    run('g++','-O3','-std=c++17','f5_global.cpp','-o','f5_global')
    run('./f5_global')
    run(sys.executable,'radical.py')
    run(sys.executable,'f5_complete_local.py')
    run(sys.executable,'f5_lower.py')
print('PASS: no genuine degree-five admissible graph map over F5 in dimension three')
