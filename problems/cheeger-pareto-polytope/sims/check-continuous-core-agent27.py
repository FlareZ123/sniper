#!/usr/bin/env python3
"""Exact all-real profile certificate for the all-h-at-most-one equality construction."""

from fractions import Fraction as F
from math import comb
import json


def profile(a,z,u):
    E=min(F(3*a),2*u,u+comb(a,2))
    d=3*a+3*u+6*z-2*E-2*z*u
    T=2*a+u+z
    return d,T


def main():
    expansion=[]
    feasibility=[]
    cases=0
    for a in range(5):
        ex=[];fe=[]
        for z in range(2):
            for step in range(13):
                u=F(step,2)
                d,T=profile(a,z,u)
                gap=d-min(T,15-T)
                assert gap>=0,(a,z,u,'expansion')
                cd,cT=profile(4-a,1-z,6-u)
                assert cd==d and cT==15-T
                if z==0:
                    ex.append(gap)
                else:
                    fg=d+max(T-F(15,2),F(0))-6
                    assert fg>=0,(a,z,u,'feasibility')
                    fe.append(fg)
                cases+=1
        expansion.append(min(ex));feasibility.append(min(fe))
    assert expansion==[0,1,0,0,5]
    assert feasibility==[0,0,F(3,2),F(5,2),F(3,2)]

    # Every possible branch change of the compared piecewise-affine
    # expressions is covered by the half-integer grid used above.
    breakpoints=[]
    for a in range(5):
        for z in range(2):
            points=[F(3*a,2),F(comb(a,2)),F(3*a-comb(a,2)),F(15,2)-2*a-z]
            for p in points:
                if 0<=p<=6:
                    assert (2*p).denominator==1
                    breakpoints.append(p)
    print('PASS',json.dumps({
        'profiles':cases,
        'expansion_minima_z0':[str(v) for v in expansion],
        'feasibility_minima_z1':[str(v) for v in feasibility],
        'breakpoint_instances':len(breakpoints),
        'scope':'all real u in [0,6] by affine interpolation; arbitrary positive real q and integer m'
    },sort_keys=True))


if __name__=='__main__':
    main()
