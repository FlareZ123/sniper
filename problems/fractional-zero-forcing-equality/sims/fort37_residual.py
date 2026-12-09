import sys
import numpy as np
from scipy.optimize import linprog
from fractions import Fraction as Q
from collections import Counter

def edges(g,n):return [(i,j) for j in range(1,n) for i in range(j) if g>>(j*(j-1)//2+i)&1]
def solve(n):
 c=Counter();examples=[]
 for row in open(f'/tmp/fort37_remaining_{n}.txt'):
    g,z,required,k,*good=map(int,row.split());assert len(good)==k
    A=np.array([[(f>>i)&1 for i in range(n)] for f in good]);lp=linprog(np.ones(n),A_ub=-A,b_ub=-np.ones(k),bounds=(0,None),method='highs');assert lp.success
    w=[Q(float(x)).limit_denominator(100000) for x in lp.x]
    assert all(x>=0 for x in w) and all(sum(w[i] for i in range(n) if f>>i&1)>=1 for f in good)
    t=sum(w)
    if t<z:
        c['excluded']+=1
    else:
        assert t==z,(n,g,z,t)
        q=[Q(float(-x)).limit_denominator(100000) for x in lp.ineqlin.marginals]
        assert all(x>=0 for x in q) and sum(q)==z and all(sum(q[j] for j,f in enumerate(good) if f>>i&1)<=1 for i in range(n))
        c['counterexample']+=1
        examples.append((g,z,edges(g,n),[(f,str(x)) for f,x in zip(good,q) if x]))
 print(n,c,flush=True)
 for e in examples[:30]:print(e,flush=True)
 return examples
if __name__=='__main__':
 for n in range(7,10): solve(n)
