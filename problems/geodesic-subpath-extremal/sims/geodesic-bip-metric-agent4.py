#!/usr/bin/env python3
"""Replay the exact metric-prefix certificate with pinned dependencies."""
from pathlib import Path
import hashlib, subprocess, tempfile, sys
here = Path(__file__).resolve().parent
pins = {
    'geodesic-bip-local-agent34.cpp': '31a1a75dc6d2bc58667aadae381cc1423bc11de2',
    'geodesic-twin-bisection-agent34.cpp': 'da6f3530da8c11b788de3285063a16db30fee627',
    'geodesic-bip-frontier-add-agent34.cpp': 'cc678b49263caa4690173db7520a469580cd69ec',
    'geodesic-bip-support-fourth-agent4-output.txt': '8c085cad0d5650be5f911e284897de9687f3a903',
}
for name, pin in pins.items():
    data = (here / name).read_bytes()
    assert hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest() == pin, name
base = (here / 'geodesic-bip-local-agent34.cpp').read_text()
addon = (here / 'geodesic-bip-frontier-add-agent34.cpp').read_text()
ours = (here / 'geodesic-bip-metric-agent4.cpp').read_text()
seed = []
for line in (here / 'geodesic-bip-support-fourth-agent4-output.txt').read_text().splitlines():
    n, *rest = line.split()
    if 15 <= int(n) <= 36:
        seed.append(' '.join([n] + [x[2:] for x in rest if x.startswith('p=')]))
assert [int(x.split()[0]) for x in seed] == list(range(15, 37))
with tempfile.TemporaryDirectory() as td:
    cpp, exe = Path(td)/'clique.cpp', Path(td)/'check'
    (Path(td)/'seed.txt').write_text('\n'.join(seed)+'\n')
    cpp.write_text(base[:base.rindex('int main()')] + addon + ours)
    subprocess.run(['g++','-O3','-std=c++17','-I',str(here),str(cpp),'-o',str(exe)],check=True)
    out = subprocess.check_output([str(exe),'15','33','1'], cwd=td, text=True)
    assert out == (here / 'geodesic-bip-metric-agent4-output.txt').read_text()
    print(out, end='')
