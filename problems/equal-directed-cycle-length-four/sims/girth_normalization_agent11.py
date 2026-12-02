from itertools import permutations
from fractions import Fraction
from math import lcm
from random import Random
import numpy as np
from scipy.optimize import linprog
from positive_subdivision_agent11 import cycles,strong,exact

def normalize(n,E,C):
    m=len(E);A=np.zeros((len(C),m),dtype=int)
    for i,c in enumerate(C):A[i,list(c)]=1
    z=A.sum(axis=0)
    parent=list(range(n));T=[]
    def root(v):
        while v!=parent[v]:v=parent[v]
        return v
    for i,(u,v) in enumerate(E):
        u,v=root(u),root(v)
        if u!=v:parent[u]=v;T.append(i)
    assert len(T)==n-1
    R=linprog(z,A_ub=-A,b_ub=-np.ones(len(C)),bounds=[(0,0) if i in T else (None,None) for i in range(m)],method='highs')
    assert R.success,(E,R.message)
    c=[Fraction(float(x)).limit_denominator(100000) for x in R.x]
    costs=[sum(c[i] for i in cyc) for cyc in C]
    assert min(costs)==1
    tight={i for j,cyc in enumerate(C) if costs[j]==1 for i in cyc}
    assert tight==set(range(m))
    d=lcm(*(x.denominator for x in c));q=[int(x*d*n) for x in c]
    p=[0]*n
    for _ in range(n):
        changed=False
        for i,(u,v) in enumerate(E):
            vnew=p[u]+1-q[i]
            if vnew>p[v]:p[v]=vnew;changed=True
        if not changed:break
    else:raise AssertionError('positive constraint cycle')
    L=[q[i]+p[v]-p[u] for i,(u,v) in enumerate(E)]
    assert min(L)>=1
    g=min(sum(L[i] for i in cyc) for cyc in C)
    assert g==d*n
    assert {i for cyc in C if sum(L[j] for j in cyc)==g for i in cyc}==set(range(m))
    wt=exact(m,C,[0]*m,1) is not None
    assert wt==(max(sum(L[j] for j in cyc) for cyc in C)==g)
    if wt:
        rng=Random(n*100+m)
        for _ in range(3):
            cost=[rng.randint(-5,5) for e in E]
            vals=[sum(cost[i] for i in cyc) for cyc in C]
            for ext in (min(vals),max(vals)):
                union={i for j,cyc in enumerate(C) if vals[j]==ext for i in cyc}
                assert all(vals[j]==ext for j,cyc in enumerate(C) if set(cyc)<=union)
    return d,g,wt

def run():
    s=0;wt=0;maxd=0;maxg=0;graphs=[]
    for n in range(2,5):
        A=list(permutations(range(n),2))
        for mask in range(1<<len(A)):
            E=[e for i,e in enumerate(A) if mask>>i&1]
            if strong(n,E):graphs.append((n,E))
    graphs.extend([(1,[(0,0)]),(1,[(0,0),(0,0)]),(2,[(0,1),(0,1),(1,0)]),(3,[(0,1),(1,2),(2,0),(2,0)]),(2,[(0,0),(0,1),(1,0)])])
    for n,E in graphs:
        d,g,w=normalize(n,E,cycles(n,E));s+=1;wt+=w;maxd=max(maxd,d);maxg=max(maxg,g)
    print(f'PASS {s} exact normalized length vectors; {wt} weightable; max reconstructed denominator {maxd}, max constructed girth {maxg}')
if __name__=='__main__':run()
