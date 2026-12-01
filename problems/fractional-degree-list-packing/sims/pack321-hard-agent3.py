"""Exact rational certificates for the 54 hard K_{3,2,1} instances."""
from itertools import product, combinations
from fractions import Fraction as F
from scipy.optimize import linprog
import numpy as np
a,b,c,d,z,w=range(6)
X=(a,b,z,w);Y=(c,d,z,w);U=tuple(range(6))
B={(a,z):F(1,8),(a,w):F(1,8),(b,c):F(1,8),(b,d):F(1,8),
   (z,c):F(1,16),(z,d):F(1,16),(w,c):F(1,16),(w,d):F(1,16),
   (z,z):F(1,8),(w,w):F(1,8)}
assert sum(B.values())==1
assert all(sum(p for (x,y),p in B.items() if x==i)==F(1,4) for i in X)
assert all(sum(p for (x,y),p in B.items() if y==i)==F(1,4) for i in Y)
maxden=1; total=0
for missing,x,y in product(U,(b,z,w),(b,z,w)):
    S=tuple(i for i in U if i!=missing)
    W=[{a,c,d},{a,c,x},{a,d,y}]
    states=[(u,v,k) for u,v in B for k in S if k not in (u,v) and set((u,v,k)) not in W]
    assert all(not any(L<=set(t) for L in W) for t in states)
    eq=[];rhs=[];ineq=[];upper=[]
    for (u,v),p in B.items():
        eq.append([int(t[:2]==(u,v)) for t in states]);rhs.append(p)
    for k in S:
        eq.append([int(t[2]==k) for t in states]);rhs.append(F(1,5))
    for k in U:
        ineq.append([int(k in t) for t in states]);upper.append(F(2,3))
    for j,k in combinations(U,2):
        ineq.append([int(j in t and k in t) for t in states]);upper.append(F(1,3))
    sol=linprog(np.zeros(len(states)),A_eq=eq,b_eq=list(map(float,rhs)),A_ub=ineq,b_ub=list(map(float,upper)),bounds=(0,None),method='highs')
    assert sol.success,(missing,x,y,sol.message)
    ps=[F(float(v)).limit_denominator(10000000) for v in sol.x]
    assert all(p>=0 for p in ps)
    assert all(sum(a*p for a,p in zip(row,ps))==b for row,b in zip(eq,rhs)),(missing,x,y,ps)
    assert all(sum(a*p for a,p in zip(row,ps))<=b for row,b in zip(ineq,upper))
    maxden=max(maxden,*(p.denominator for p in ps));total+=1
assert total==54
print(total,'exact rational witnesses, max denominator',maxden)
