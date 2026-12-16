#!/usr/bin/env python3
"""Exploratory balanced boundary layers; numeric LP is candidate discovery only."""
from fractions import Fraction
from itertools import permutations
import json
import numpy as np
from scipy.optimize import linprog

ARCS=((0,1),(0,2),(1,0),(1,2),(2,0),(2,1))
A=(0,0,2,0,2,2)
B=(2,2,-1,2,-1,-1)


def tail_delta(base,q):
    w=tuple(x for x in base for _ in range(q))
    u=[1]*6;d=[0]*6
    for k,x in enumerate(reversed(w),1):
        for z,(i,j) in enumerate(ARCS):
            if x==i:
                d[z]-=k;u[z]=max(u[z]-1,0)
            elif x==j:
                d[z]+=k;u[z]+=1
            else:
                d[z]+=u[z]
    return tuple(d)


def main():
    results=[]
    count=0
    for multiplicity in (2,3):
        for base in sorted(set(permutations((0,)*multiplicity+(1,)*multiplicity+(2,)*multiplicity))):
            # Keep all labelings: their relation to the fixed macro blocks matters.
            d3,d4,d5=(tail_delta(base,q) for q in (3,4,5))
            quad=tuple(Fraction(c-2*b+a,2) for a,b,c in zip(d3,d4,d5))
            lin=tuple(Fraction(b-a)-7*v for a,b,v in zip(d3,d4,quad))
            con=tuple(Fraction(a)-9*v-3*l for a,v,l in zip(d3,quad,lin))
            assert tuple(36*v+6*l+c for v,l,c in zip(quad,lin,con))==tail_delta(base,6)
            mat=np.array([A,B,list(map(float,quad))]).T
            r=linprog([-3,-3,0],A_ub=mat,b_ub=np.ones(6),bounds=(0,None),method='highs')
            assert r.success,r.message
            count+=1
            if -r.fun>3.7500001:
                results.append({'ratio':-r.fun,'base':''.join(str(x+1) for x in base),
                                'quadratic':list(map(str,quad)),
                                'linear':list(map(str,lin)),'constant':list(map(str,con)),
                                'coefficients':list(map(lambda x:str(Fraction(float(x)).limit_denominator(10000)),r.x))})
    print(json.dumps({'patterns':count,'improvements':sorted(results,key=lambda r:-r['ratio'])[:20]},indent=2))


if __name__=='__main__':
    main()
