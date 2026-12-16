#!/usr/bin/env python3
"""Replay the column-degree and twin-prefix certificates at orders 31 and 32."""
from pathlib import Path
import hashlib, subprocess, tempfile, sys
here = Path(__file__).resolve().parent
pins = {
    'geodesic-bip-local-agent34.cpp': '31a1a75dc6d2bc58667aadae381cc1423bc11de2',
    'geodesic-twin-bisection-agent34.cpp': 'da6f3530da8c11b788de3285063a16db30fee627',
    'geodesic-bip-frontier-add-agent34.cpp': 'cc678b49263caa4690173db7520a469580cd69ec',
    'geodesic-bip-metric-agent4-output.txt': '194e1c5cf8d50ed80738e0e5063ec588fed9a356',
}
for name, pin in pins.items():
    data = (here / name).read_bytes()
    assert hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest() == pin, name
base = (here / 'geodesic-bip-local-agent34.cpp').read_text()
addon = (here / 'geodesic-bip-frontier-add-agent34.cpp').read_text()
seed = []
for line in (here / 'geodesic-bip-metric-agent4-output.txt').read_text().splitlines():
    n, *rest = line.split()
    if 15 <= int(n) <= 33:
        seed.append(' '.join([n] + [x[2:] for x in rest if x.startswith('p=')]))
assert [int(x.split()[0]) for x in seed] == list(range(15, 34))
with tempfile.TemporaryDirectory() as td:
    cpp, exe = Path(td)/'clique.cpp', Path(td)/'check'
    (Path(td)/'seed.txt').write_text('\n'.join(seed)+'\n')
    for name, n in [('column',31),('twin-prefix',32)]:
        ours = (here / f'geodesic-bip-{name}-agent4.cpp').read_text()
        cpp.write_text(base[:base.rindex('int main()')] + addon + ours)
        subprocess.run(['g++','-O3','-std=c++17','-I',str(here),str(cpp),'-o',str(exe)],check=True)
        out = subprocess.check_output([str(exe),str(n),str(n),'0'], cwd=td, text=True)
        assert out == (here / f'geodesic-bip-{name}-agent4-output.txt').read_text()
        print(out, end='', flush=True)
