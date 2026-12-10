#!/usr/bin/env python3
"""Run exact support-clique feedback with pinned A34 dependencies."""
from pathlib import Path
import hashlib, subprocess, tempfile, sys
here = Path(__file__).resolve().parent
pins = {
    'geodesic-bip-local-agent34.cpp': '31a1a75dc6d2bc58667aadae381cc1423bc11de2',
    'geodesic-twin-bisection-agent34.cpp': 'da6f3530da8c11b788de3285063a16db30fee627',
    'geodesic-bip-frontier-add-agent34.cpp': 'cc678b49263caa4690173db7520a469580cd69ec',
    'geodesic-bip-frontier-agent34-output.txt': 'bdf77483ee3db232015ae7e2527d09a0052d6731',
}
for name, pin in pins.items():
    data = (here / name).read_bytes()
    assert hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest() == pin, name
base = (here / 'geodesic-bip-local-agent34.cpp').read_text()
addon = (here / 'geodesic-bip-frontier-add-agent34.cpp').read_text()
ours = (here / 'geodesic-bip-support-clique-agent4.cpp').read_text()
seed = []
for line in (here / 'geodesic-bip-frontier-agent34-output.txt').read_text().splitlines():
    n, *rest = line.split()
    if 15 <= int(n) <= 42:
        seed.append(' '.join([n] + [x[2:] for x in rest if x.startswith('p=')]))
assert [int(x.split()[0]) for x in seed] == list(range(15, 43))
with tempfile.TemporaryDirectory() as td:
    cpp, exe = Path(td)/'clique.cpp', Path(td)/'check'
    (Path(td)/'seed.txt').write_text('\n'.join(seed)+'\n')
    cpp.write_text(base[:base.rindex('int main()')] + addon + ours)
    subprocess.run(['g++','-O3','-std=c++17','-I',str(here),str(cpp),'-o',str(exe)],check=True)
    subprocess.run([str(exe),*(sys.argv[1:] or ['15','42','1'])], cwd=td, check=True)
