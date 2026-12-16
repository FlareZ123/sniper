#!/usr/bin/env python3
"""Build reproducible source variants of the exact boundary verifier.
The Python driver's floating proposals are never accepted without exact checks.
"""
import argparse
import pathlib
import shutil
import subprocess

ap = argparse.ArgumentParser()
ap.add_argument('source', type=pathlib.Path, help='directory containing the four tracked source files')
ap.add_argument('output', type=pathlib.Path)
ap.add_argument('--bits', type=int, choices=[44,48], default=48)
ap.add_argument('--degree', type=int, choices=[5,7], default=7)
ap.add_argument('--group5', action='store_true')
a = ap.parse_args()
a.output.mkdir(parents=True, exist_ok=True)
def read(name):
    return (a.source / name).read_text()
def replace_once(text, old, new):
    assert text.count(old) == 1, old
    return text.replace(old, new)
jet = replace_once(read('rr_jet_geometry136.cpp'), 'constexpr int K=3,M=', f'constexpr int K={a.degree},M=')
local = read('rr_local_collision136.cpp').splitlines(keepends=True)
assert local[-1].startswith('int main(')
boundary = read('rr_boundary136.cpp')
driver = read('rr_boundary_driver136.py')
if a.bits == 48:
    jet = replace_once(jet, 'constexpr N S=N(1)<<44;', 'constexpr N S=N(1)<<48;')
    jet = replace_once(jet, 'I operator/(I a,I b){if(b.zero())throw Wide{};if(b.h<0)return -a/-b;return a*I(fl(Z(S)*S,b.h),ce(Z(S)*S,b.l));}', 'I operator/(I a,I b){if(b.zero())throw Wide{};if(b.h<0)return -a/-b;return I(min(fl(Z(a.l)*S,b.l),fl(Z(a.l)*S,b.h)),max(ce(Z(a.h)*S,b.l),ce(Z(a.h)*S,b.h)));}')
    boundary = replace_once(boundary, 'configure(group);lipmin=', 'if(group==4){Qlo=750;Qhi=790;J=38;R=I::rat(1,2);Umax=I::rat(13,2);masslo=I::rat(452,1000);masshi=I::rat(457,1000);}else configure(group);lipmin=')
    boundary = replace_once(boundary, 'Jet y=(I::rat(1)/exact(r.Q))*(q-Jet(p.q0)),yy=y*y;', 'Jet y=q-Jet(p.q0);for(auto&c:y.a){c.x=I(fl(Z(c.x.l)*S,r.Q),ce(Z(c.x.h)*S,r.Q));c.y=I(fl(Z(c.y.l)*S,r.Q),ce(Z(c.y.h)*S,r.Q));}y.rem=ce(Z(y.rem)*S,r.Q);Jet yy=y*y;')
    driver = replace_once(driver, 'S=1<<44', 'S=1<<int(os.environ.get("RR_BOUNDARY_BITS","44"))')
    driver = replace_once(driver, '3:.49}', '3:.49,4:.5}')
if a.group5:
    assert a.bits == 48
    boundary = replace_once(boundary, 'if(group==4)', 'if(group==5){Qlo=790;Qhi=805;J=38;R=I::rat(495,1000);Umax=I::rat(7);masslo=I::rat(456,1000);masshi=I::rat(460,1000);}else if(group==4)')
    driver = replace_once(driver, '4:.5}', '4:.5,5:.495}')
    driver = replace_once(driver, 'lim=min(.005,max(1e-7,.12*abs(z0-a)))', 'lim=min(.001,max(1e-7,.06*abs(z0-a)))')
for name, text in [('rr_jet_geometry136.cpp',jet),('rr_local_boundary_dep.cpp',''.join(local[:-1])),('rr_boundary136.cpp',boundary),('driver.py',driver)]:
    (a.output/name).write_text(text)
subprocess.run(['g++','-O3','-std=c++17',str(a.output/'rr_boundary136.cpp'),'-o',str(a.output/'check')],check=True)
