#!/usr/bin/env python3
"""Replay order ten, reusing the order-eleven two-cut and packing machinery."""
from pathlib import Path
import subprocess
import tempfile
from star_small_orders_agent128 import residual

if __name__ == "__main__":
    counts,rows=residual(9)
    assert counts==(85,334,1622,221),counts
    print(9,*counts,flush=True)
    with tempfile.TemporaryDirectory() as td:
        td=Path(td);data=td/'residual.txt';exe=td/'star_ten'
        data.write_text(''.join(' '.join(map(str,row))+'\n' for row in rows))
        cpp=Path(__file__).with_suffix('.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(cpp),'-o',str(exe)],check=True)
        subprocess.run([str(exe),str(data)],check=True)
