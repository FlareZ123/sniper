"""Exact replay of degree-five saturation classifications on 10 and 11 vertices.
The order-nine lift checker is a separate dependency; run its replay too.
Requires Python 3 and g++ with C++17 and __int128; no other packages.
"""
import pathlib
import re
import subprocess
import tempfile

HERE = pathlib.Path(__file__).resolve().parent
COUNTS = {4: [1,2,4,11,34,122,510,2590,15471,108376],
          5: [1,2,4,11,34,156,888,7459,84245,1249973]}

def main():
    with tempfile.TemporaryDirectory() as d:
        wd = pathlib.Path(d)
        for name in ('canon', 'order10', 'splits11', 'critical11'):
            src = HERE / f'check_k5_{name}_agent93.cpp'
            subprocess.run(['g++', '-O3', '-std=c++17', str(src), '-o', str(wd/name)], check=True)
        for cap in (4, 5):
            out = subprocess.check_output([str(wd/'canon'), '10', str(cap)], cwd=wd, text=True)
            print(out, end='', flush=True)
            assert [int(x) for x in re.findall(r'count=(\d+)', out)] == COUNTS[cap]
        for name in ('order10', 'splits11', 'critical11'):
            subprocess.run([str(wd/name)], cwd=wd, check=True)
        print('PASS degree-five orders 10 and 11 classification certificates', flush=True)

if __name__ == '__main__':
    main()
