#!/usr/bin/env python3
"""Build a group-6 variant from the tracked exact 56-bit checker."""
import pathlib, subprocess, sys
src=pathlib.Path(sys.argv[1]).resolve(); out=pathlib.Path(sys.argv[2]).resolve()
subprocess.run([sys.executable,str(src/'rr_boundary_wide_build136.py'),str(src),str(out)],check=True)
def patch(name,old,new):
 p=out/name; s=p.read_text(); assert s.count(old)==1,old
 p.write_text(s.replace(old,new))
patch('rr_boundary136.cpp','if(group==5){','if(group==6){Qlo=808;Qhi=820;J=41;R=I::rat(1,2);Umax=I::rat(8);masslo=I::rat(458,1000);masshi=I::rat(462,1000);}else if(group==5){')
patch('driver.py','5:.5}','5:.5,6:.5}')
subprocess.run(['g++','-O3','-std=c++17',str(out/'rr_boundary136.cpp'),'-o',str(out/'check')],check=True)
