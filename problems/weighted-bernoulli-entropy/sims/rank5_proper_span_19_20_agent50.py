#!/usr/bin/env python3
"""Check proper short-span cases at rank five n=19 and n=20."""
from pathlib import Path
import runpy
v=runpy.run_path(str(Path(__file__).with_name('rank6_cutoff41_agent50.py')))
C,E4,cross,F,A,M,scaled=(v[k] for k in ('C','E4','cross','F','A','M','scaled'))
for n,expected in [(19,[16324357,18443441,17927497,18125337]),(20,[16423450,18509996,17055310,18162121])]:
    h=9
    low=3+67*C(n,h)
    miss=max(E4(m)+cross(n,m,5,h,45) for m in range(5,n))
    cover1=max(min(E4(n),F(A[n-14],M),3+(d-3)*C(n,(n+3)//4))+(70-d)*C(n,h) for d in range(4,41))
    cover2=max(min(E4(n),3+(d-3)*C(n,8))+(70-d)*C(n,h) for d in range(4,41))
    z=[scaled(x) for x in (low,miss,cover1,cover2)]
    print(n,z)
    assert z==expected and max(z)<n*M
