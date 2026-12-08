#!/usr/bin/env python3
"""Exact replay of the closed cutoff interval. No LP is used."""
from fractions import Fraction as Q
from pathlib import Path
import json, sys, tempfile, subprocess
from verify_upper_plateau33 import build, selected
from plateau_cutoff_field33 import K, R, eliminate, reconstruct, verify

def export_system(path, rows, n):
    def coeff(v):
        z=K(v)
        return f"{z.a} {z.b} {z.c} {z.d}"
    with path.open("w") as f:
        print(n,len(rows),file=f)
        for row,b in rows:
            print(len(row),file=f)
            for i,v in row.items():
                print(i,coeff(v),file=f)
            print(coeff(b),file=f)

def main():
    here=Path(__file__).resolve().parent
    cert=json.loads((here/"cutoff-continuum-agent33-cert.json").read_text())
    A=K(Q(63,10));B=R
    n,E,b,U,d=build(A,B,Q(1,2),4,extra_Z=((A-1,B-1),))
    active=selected(cert,n,E,U)
    assert (n,len(E),len(U),len(active))==(2730,1050,5322,2309)
    rows=[(U[i],d[i]) for i in active]+list(zip(E,b))
    if "--cpp" in sys.argv:
        with tempfile.TemporaryDirectory() as td:
            td=Path(td)
            subprocess.run(["g++","-O3","-std=c++17",str(here/"cutoff_eliminate33.cpp"),"-lgmpxx","-lgmp","-o",str(td/"solve")],check=True)
            export_system(td/"system.txt",rows,n)
            subprocess.run([str(td/"solve"),str(td/"system.txt"),str(td/"x.txt")],check=True)
            x=[K.raw(*map(int,l.split())) for l in (td/"x.txt").read_text().splitlines()]
    else:
        piv=eliminate(rows,n)
        assert len(piv)==n
        x=reconstruct(piv,n,cert["free"])
    assert len(x)==n
    verify(list(zip(E,b)),list(zip(U,d)),x)
    print("PASS:",n,"coefficients;",len(E),"exact Bernstein equalities;",len(U),"exact Bernstein inequalities")
if __name__=="__main__":
    main()
