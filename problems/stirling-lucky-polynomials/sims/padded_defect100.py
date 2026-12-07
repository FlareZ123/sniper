#!/usr/bin/env python3
"""Direct padded empty-state evaluation of the existing symbolic continuation."""
from general_defect100 import Solver
import sympy as s
import sys,time
j=int(sys.argv[1]) if len(sys.argv)>1 else 5
t=time.monotonic(); solver=Solver(j);K=solver.K()
f=solver.evaluate(K[-1],0,tuple(range(1,j+2)))
D,y=s.symbols('D y')
g=s.cancel(f.as_expr().subs(y,(1-D)/(1+D)))
from edge4_certificate100 import L,DIV
if j in DIV:
    assert s.cancel(g-sum(s.Rational(v,DIV[j])*D**k for k,v in L[j].items()))==0
print('GF',s.factor(f.as_expr()),'seconds',time.monotonic()-t)
print('D form',s.expand(g))
