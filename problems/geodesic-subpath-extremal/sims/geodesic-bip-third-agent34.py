#!/usr/bin/env python3
"""Generate and run third-layer exclusive-arm refinement, assertions enabled."""
from pathlib import Path
import hashlib, subprocess, tempfile

here = Path(__file__).resolve().parent
def read(name, sha):
    p = here / name
    data = p.read_bytes()
    assert hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest() == sha
    return data.decode()
base = read('geodesic-bip-local-agent34.cpp','31a1a75dc6d2bc58667aadae381cc1423bc11de2')
read('geodesic-twin-bisection-agent34.cpp','da6f3530da8c11b788de3285063a16db30fee627')
frontier = read('geodesic-bip-frontier-add-agent34.cpp','cc678b49263caa4690173db7520a469580cd69ec')
third = read('geodesic-bip-third-class-agent34.cpp','96e68e91143431dac63f2e4f1e47fb05249933da')
method = read('geodesic-bip-third-method-agent34.cpp','e22731c335b3d6673b9cb5f19b56b1d6121cdc78')
i=base.rindex('int main()')
s=base[:i].replace('#include <map>','#include <map>\n#include <set>').replace('(a==4&&b<=6)', '(a==4&&b<=6)||(a==5&&b<=4)||(a==6&&b<=3)')
s=s.replace('struct Split{',third+'\nstruct Split{').replace(' I localroot(',method+'\n I localroot(')
s=s.replace('if(r+v[4]>=gap)ans=max(ans,r);','if(r+v[4]>=gap&&r>ans)ans=max(ans,thirdcap(h,a,b,i,j,S,low,v[2],v[3],v[4],r,gap,d0,d1,feedback));')
main=base[i:].replace('Local LOC(PT);','Local LOC(PT);Third third(PT);THIRD=&third;ArmTable AT(47);').replace('testp(p,q,T,PT,M,SM,LOC,','testf(p,q,T,PT,M,SM,LOC,AT,').replace('n<=47','n<=42').replace('if(n>=45)assert(all);','if(n>=40)assert(all);')
with tempfile.TemporaryDirectory() as td:
    cpp=Path(td)/'third.cpp'; exe=Path(td)/'third'
    cpp.write_text(s+frontier+main)
    subprocess.run(['g++','-O3','-std=c++17','-I',str(here),str(cpp),'-o',str(exe)],check=True)
    subprocess.run([str(exe)],check=True)
