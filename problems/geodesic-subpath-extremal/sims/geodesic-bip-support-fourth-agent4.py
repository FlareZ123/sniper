#!/usr/bin/env python3
"""Replay expanded first-transition and fourth-layer certificates, with pinned inputs."""
from pathlib import Path
import hashlib, subprocess, tempfile
here = Path(__file__).resolve().parent
pins = {
    'geodesic-bip-local-agent34.cpp': '31a1a75dc6d2bc58667aadae381cc1423bc11de2',
    'geodesic-twin-bisection-agent34.cpp': 'da6f3530da8c11b788de3285063a16db30fee627',
    'geodesic-bip-frontier-add-agent34.cpp': 'cc678b49263caa4690173db7520a469580cd69ec',
    'geodesic-bip-support-clique-agent4-output.txt': '452284b4859bd9d52d8b57f51f5c41cd6825911a',
}
for name, pin in pins.items():
    data = (here / name).read_bytes()
    assert hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest() == pin, name
base = (here / 'geodesic-bip-local-agent34.cpp').read_text()
addon = (here / 'geodesic-bip-frontier-add-agent34.cpp').read_text()
initial = (here / 'geodesic-bip-support-clique-agent4-output.txt').read_text()
def seed(text, last):
    rows = []
    for line in text.splitlines():
        n, *rest = line.split()
        if 15 <= int(n) <= last:
            rows.append(' '.join([n] + [x[2:] for x in rest if x.startswith('p=')]))
    assert [int(x.split()[0]) for x in rows] == list(range(15,last+1))
    return '\n'.join(rows)+'\n'
with tempfile.TemporaryDirectory() as td:
    cpp, exe = Path(td)/'support.cpp', Path(td)/'check'
    for name, last, expected in [('expanded',37,'geodesic-bip-support-expanded-agent4-output.txt'),('fourth',36,'geodesic-bip-support-fourth-agent4-output.txt')]:
        (Path(td)/'seed.txt').write_text(seed(initial,37 if name=='fourth' else 42))
        ours = (here / f'geodesic-bip-support-{name}-agent4.cpp').read_text()
        cpp.write_text(base[:base.rindex('int main()')] + addon + ours)
        subprocess.run(['g++','-O3','-std=c++17','-I',str(here),str(cpp),'-o',str(exe)],check=True)
        initial = subprocess.check_output([str(exe),'15',str(last),'1'],cwd=td,text=True)
        assert initial == (here / expected).read_text(), name
        print(initial, end='', flush=True)
