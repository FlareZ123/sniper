"""Exact rational Farkas verification for the E=4, four-active-row frontier.

SciPy/HiGHS only discovers multipliers. Every accepted proof is checked with
Python integer arithmetic; a solver error/rounding failure aborts the run.
No inference uses a floating-point infeasibility status.
Run: OPENBLAS_NUM_THREADS=1 python FourRowE4Certificate6.py
"""
from fractions import Fraction
from math import lcm
from collections import Counter
import numpy as np
from scipy.optimize import linprog


def cases():
    # p,r: first gap; s,q: last gap. Reverse the order and swap columns
    # to arrange p<=q and, when equal, r<=s. E=4, m=2, Q>=15.
    for p in range(2, 7):
        for q in range(p, 9-p):
            for r in range(2, (p-1)*(q-1)//2+1):
                for s in range(2, (p-1)*(q-1)//r+1):
                    if r*s >= (p-1)*(q-1) or (p == q and r > s):
                        continue
                    for eta in range(9-p-q):
                        H = 1+eta+p+q
                        for C in range(15, (H*q*(p-1)-1)//r+1):
                            for D in range(15, (H*p*(q-1)-1)//s+1):
                                if r*C >= (p-1)*D or s*D >= (q-1)*C:
                                    continue
                                if C < p+s+2 or D < r+q+2:
                                    continue
                                yield p,q,r,s,eta,C,D


def inequalities(case):
    # 10 variables for each row: u,v,rho(L),A(L),A(M),A(N),A(W),
    # A(three adjacent meets); last variable tau>=0 relaxes strictness.
    # A=q_i+1-c_i, rho and column weights normalized by d.
    p,q,r,s,eta,C,D = case
    points = [(0,0),(p,-r),(C-s,-D+q),(C,-D)]
    coords = points + [(points[j][0],points[j+1][1]) for j in range(3)]
    dim, tau = 41,40
    rows, rhs = [],[]
    def add(d,L=None,H=None):
        a = [0]*dim
        for i,v in d.items(): a[i] += v
        if H is not None: rows.append(tuple(a)); rhs.append(H)
        if L is not None: rows.append(tuple(-v for v in a)); rhs.append(-L)
    def resid(z,j):
        x,y = coords[j]
        d = {z:-x,z+1:-y,z+2:1,z+3:1}
        d[z+3+j] = d.get(z+3+j,0)-1
        return d
    for i in range(4):
        z = 10*i
        for w in range(3): add({z+w:1},0,1)
        for j in range(7):
            add({z+3+j:1},0 if j==i else 1,0 if j==i else None)
        add({z:1,z+1:1,tau:-1},L=0)
        for j in range(7):
            d = resid(z,j); add(d,L=0)
            if j < 4:
                for w in [z,z+1]:
                    dd=d.copy();dd[w]=dd.get(w,0)+1;dd[tau]=1
                    add(dd,H=1)
            else:
                dd=d.copy();dd[tau]=1;add(dd,H=1)
        add({z:C,z+1:-D,z+3:-1,z+6:1},0,0)
        for j in range(3):
            for a in [j,j+1]: add({z+7+j:1,z+3+a:-1},L=0)
        if i==1:add({z+3:1},H=p-1)
        if i==2:add({z+6:1},H=q-1)
    add({tau:1},0,1)
    for w in [0,1]: add({10*i+w:1 for i in range(4)},1,1)
    for j,(x,y) in enumerate(points):
        v = C-3-eta-x-y
        add({10*i+3+j:1 for i in range(4)},v,v)
    for j in range(3):
        gapx=points[j+1][0]-points[j][0];gapy=points[j][1]-points[j+1][1]
        for a,g in [(j,gapy),(j+1,gapx)]:
            d={10*i+7+j:1 for i in range(4)}
            d.update({10*i+3+a:-1 for i in range(4)})
            add(d,H=g-1)
    return rows,rhs


def verify(rows,rhs,support,weights):
    # If Ax<=b and y>=0, y^T A=0, y^T b<0, then 0<=y^T b<0.
    return (len(support)==len(weights) and all(w>0 for w in weights)
        and sum(rhs[i]*w for i,w in zip(support,weights))<0
        and all(sum(rows[i][j]*w for i,w in zip(support,weights))==0
                for j in range(len(rows[0]))))


def prove(case):
    rows,rhs=inequalities(case)
    mat=np.vstack([np.asarray(rows,dtype=np.int64).T,rhs])
    target=np.zeros(len(rows[0])+1);target[-1]=-1
    res=linprog(np.ones(len(rows)),A_eq=mat,b_eq=target,bounds=(0,None),method='highs')
    if not res.success: raise RuntimeError(('multiplier search failed',case,res.message))
    supp=np.flatnonzero(res.x>1e-8).tolist()
    fs=[Fraction(float(res.x[i])).limit_denominator(10**8) for i in supp]
    den=lcm(*(x.denominator for x in fs))
    ws=[int(x*den) for x in fs]
    if not verify(rows,rhs,supp,ws):
        # Exact fallback on the discovered support; never trust a float status.
        import sympy as sp
        sub=sp.Matrix([[int(x) for x in row] for row in mat[:,supp]])
        sol,params=sub.gauss_jordan_solve(sp.Matrix([int(x) for x in target]))
        if params.rows: raise RuntimeError(('nonunique fallback support',case))
        den=lcm(*(int(x.q) for x in sol));ws=[int(x*den) for x in sol]
    if not verify(rows,rhs,supp,ws): raise RuntimeError(('exact certificate failed',case))


if __name__=='__main__':
    counts=Counter()
    for case in cases():
        prove(case)
        counts[case[:5]]+=1
    assert sum(counts.values())==2305
    for key,count in sorted(counts.items()):print(key,count)
    print('PASS: 2305 exact integer Farkas contradictions; no floating verdict used')
