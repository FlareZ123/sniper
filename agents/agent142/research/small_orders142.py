#!/usr/bin/env python3
"""Exhaustive all-shift inactive real-phase supplement at q=4,5."""
from fractions import Fraction as F
from math import gcd
from exact_erosion142_v9 import cells, Geometry

def run():
    geometries=checks=0
    for q in (4,5):
        for m in range(q+2,2*q+2):
            cs=cells(F(0),F(m))
            for k in range(1,m//2+1):
                if gcd(k,m)!=1:
                    continue
                G=Geometry(q,m,k,m+1)
                for cell in cs:
                    prep=G.prepare(cell)
                    for z in range(m if prep[3] else 1):
                        assert G.verify(prep,z),(q,m,k,z,cell[0])
                        checks+=1
                geometries+=1
    assert geometries==24 and checks==13536
    print("PASS small orders 4,5",geometries,"geometries",checks,"polynomial-region checks")

if __name__=="__main__":
    run()
