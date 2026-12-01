#!/usr/bin/env python3
"""Replay order-10 exact certificate (GMP and C++17 compiler required)."""
from fractions import Fraction
from pathlib import Path
from tempfile import TemporaryDirectory
import runpy
import subprocess

HERE=Path(__file__).resolve().parent
bernstein=runpy.run_path(str(HERE/"fixed-q-obstruction-agent45.py"))["bernstein"]
with TemporaryDirectory() as tmp:
    exe=Path(tmp)/"qcond"
    subprocess.run(["g++","-O3","-std=c++17",
                    str(HERE/"fixed-q-condensation-agent45.cpp"),
                    "-lgmpxx","-lgmp","-o",str(exe)],check=True)
    P=list(map(int,subprocess.check_output([str(exe),"10","28"],text=True).splitlines()))
    assert len(P)==431
    B=bernstein(P,Fraction(2,3),Fraction(7,10))
    assert len(B)==431 and all(b<0 for b in B)
    print("PASS order 10: 431 strictly negative integer Bernstein coefficients on [2/3,7/10]")
