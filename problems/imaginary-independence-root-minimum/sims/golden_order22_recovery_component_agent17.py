#!/usr/bin/env python3
"""Use coupled recovery-component envelopes in Agent51's global solver.
Requires AGENT17_RECOVERY_EXE and AGENT17_COMPONENT_EXE. N=11,c=2,b0=0.
The existing canonical flag and solver-free journal verification are unchanged.
"""
import os
from pathlib import Path
from subprocess import check_output

def _coupled(r,q,w):
    from check_golden_switch_cover_agent51 import parse
    raw=check_output([os.environ['AGENT17_RECOVERY_EXE'],str(r),str(q),'11','2',str(w),'0'],text=True)
    lines=[];bounds={}
    for line in raw.splitlines():
        p=line.split()
        g=tuple(map(int,p[:q+1]));assert g not in bounds
        lo,hi=map(int,p[q+1:q+3]);assert q<=lo<=hi<=r*q
        bounds[g]=(lo,hi)
        lines.append(' '.join(p[:q+1]+p[q+3:]))
    tab=parse(q,w,'\n'.join(lines))
    assert set(tab)==set(bounds)
    return tab,bounds

src=Path(__file__).with_name('golden_order22_switch_cover_agent51.py').read_text()
def replace(a,b):
    global src
    assert src.count(a)==1,a
    src=src.replace(a,b)
replace("table=parse(q,w,subprocess.check_output([os.environ['AGENT51_SWITCH_EXE'],str(q),str(w)],text=True))",
        "table,edge_bounds=_coupled(r,q,w)")
replace("lattice=parse_table(r,q,subprocess.check_output([os.environ['AGENT12_LATTICE_EXE'],str(r),str(q)],text=True))",
        "lattice=parse_table(r,q,subprocess.check_output([os.environ['AGENT17_COMPONENT_EXE'],str(r),str(q),'11','2','0',str(w),'lattice'],text=True))")
replace("assert len(table)==[45,529,1412,1833][w] and q==7",
        "assert len(table)==[10,410,1192,1643][w] and q==7")
replace("S.add(lin((1,F(1,1)),*[(-b[0],x)for g,a,b,x in lam if b[0]]))",
        """S.add(lin((1,F(1,1)),*[(-b[0],x)for g,a,b,x in lam if b[0]]))
    S.add(lin((1,F(1,1)),*[(-(r*q-edge_bounds[g][0]),x)for g,a,b,x in lam]))
    S.add(lin((-1,F(1,1)),*[(r*q-edge_bounds[g][1],x)for g,a,b,x in lam]))""")
exec(compile(src,'golden_order22_recovery_component_agent17.py','exec'),globals())
