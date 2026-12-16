#!/usr/bin/env python3
"""Generate and run the fixed-color frontier extension; assertions enabled."""
from pathlib import Path
import hashlib, subprocess, tempfile

here = Path(__file__).resolve().parent
base = here / 'geodesic-bip-local-agent34.cpp'
addon = here / 'geodesic-bip-frontier-add-agent34.cpp'
def git_blob(p):
    data = p.read_bytes()
    return hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest()
assert git_blob(base) == '31a1a75dc6d2bc58667aadae381cc1423bc11de2'
assert git_blob(here / 'geodesic-twin-bisection-agent34.cpp') == 'da6f3530da8c11b788de3285063a16db30fee627'
assert git_blob(addon) == 'cc678b49263caa4690173db7520a469580cd69ec'
s = base.read_text()
i = s.rindex('int main()')
main = s[i:].replace('Local LOC(PT);', 'Local LOC(PT);ArmTable AT(47);').replace('testp(p,q,T,PT,M,SM,LOC,', 'testf(p,q,T,PT,M,SM,LOC,AT,').replace('n<=47','n<=44').replace('if(n>=45)assert(all);','if(n>=43)assert(all);')
with tempfile.TemporaryDirectory() as td:
    cpp = Path(td)/'frontier.cpp'
    exe = Path(td)/'frontier'
    cpp.write_text(s[:i] + addon.read_text() + main)
    subprocess.run(['g++','-O3','-std=c++17','-I',str(here),str(cpp),'-o',str(exe)],check=True)
    subprocess.run([str(exe)],check=True)
