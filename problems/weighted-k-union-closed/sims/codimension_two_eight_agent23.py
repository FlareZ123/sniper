#!/usr/bin/env python3
"""Exact rational dual replay for the seven n=8 residual preorders.
SciPy/HiGHS proposes multipliers; only an integer-arithmetic inequality is accepted.
Use --root to rerun Agent3's exhaustive preorder reduction before the dual replay.
"""
from fractions import Fraction
from itertools import combinations
from math import lcm
from pathlib import Path
import subprocess
import sys
import tempfile
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix

# K[i] is the principal closure of i, in bitmask notation; lambda is the
# fixed nonnegative directional vector (one coefficient per coordinate).
CASES = [
    ((1,2,4,8,16,32,192,192), (13,13,13,13,13,13,12,12), 127),
    ((1,2,4,8,16,32,64,192), (2,2,2,2,2,2,1,4), 191),
    ((1,2,4,8,16,32,96,160), (4,4,4,4,4,3,13,13), 159),
    ((1,2,4,8,16,32,80,160), (7,7,7,7,7,7,43,43), 143),
    ((1,2,4,8,16,48,80,144), (0,0,0,0,0,1,1,1), 143),
    ((1,2,4,8,24,40,72,136), (0,0,0,0,1,1,1,1), 135),
    ((1,3,5,9,17,33,65,129), (0,1,1,1,1,1,1,1), 128),
]

def root_replay():
    src = Path(__file__).with_name('codim2_small_agent3.cpp')
    with tempfile.TemporaryDirectory() as d:
        exe = str(Path(d)/'check')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        out = subprocess.check_output([exe,'8','0','1'],text=True)
    keys = [tuple(map(int,s.rstrip(',').split(','))) for s in out.splitlines()
            if s and s[0].isdigit() and s.endswith(',')]
    assert sorted(keys)==sorted(K for K,_,_ in CASES),out
    assert 'total=3590829' in out and 'unresolved=428 classes=7 skipped=1' in out,out
    print('PASS 3590829 preorder profiles; 428 residual presentations; seven classes')

def problem(K, lam, A):
    active = [i for i in range(8) if A>>i&1]
    allowed = [T for T in range(256) if T&A==T and
               all(not(T>>i&1) or T&K[i]==K[i] for i in active)]
    mandatory = {0}|{K[i] for i in active}
    ix = {T:i for i,T in enumerate(allowed)}
    assert mandatory<=set(allowed)
    bounds = [(int(T in mandatory),1) for T in allowed]
    total_lam = sum(lam[i] for i in active)
    c = [3**T.bit_count()*5**(8-T.bit_count())*
         (8*sum(lam[i] for i in active if T>>i&1)-3*total_lam) for T in allowed]
    ub, eq = [], []
    for i,j in combinations(active,2):
        T = (1<<i)|(1<<j)
        su = [R for R in allowed if R&T==T]
        ms = [R for R in su if R in mandatory]
        if not su: continue
        cap = A
        for R in ms: cap &= R
        poss = [U for U in su if U&cap==U]
        assert poss
        if len(poss)==1 and ms: continue  # safe omission of constraints
        z = {U:len(bounds)+k for k,U in enumerate(poss)}
        bounds.extend([(0,1)]*len(poss)); c.extend([0]*len(poss))
        (eq if ms else ub).append(({v:1 for v in z.values()},1))
        for U in poss: ub.append(({z[U]:1,ix[U]:-1},0))
        for R in su:
            row={ix[R]:1}
            row.update({z[U]:-1 for U in poss if U&R==U})
            ub.append((row,0))
    return c, bounds, ub, eq

def sparse(rows,n):
    rr=[];cc=[];dd=[];bb=[]
    for i,(row,b) in enumerate(rows):
        bb.append(b)
        for j,d in row.items(): rr.append(i);cc.append(j);dd.append(d)
    return csr_matrix((dd,(rr,cc)),shape=(len(rows),n),dtype=np.float64),np.array(bb,dtype=float)

def exact_upper(c,bounds,ub,eq,y,z):
    # All operations in this verifier are exact Python integer arithmetic.
    assert len(y)==len(ub) and len(z)==len(eq) and all(t>=0 for t in y)
    den=lcm(*(v.denominator for v in y+z)); res=[v*den for v in c]; bd=0
    for rows,vec in ((ub,y),(eq,z)):
        for (row,b),v in zip(rows,vec):
            if not v: continue
            w=int(v*den);bd+=w*b
            for j,d in row.items():res[j]-=w*d
    bd+=sum(max(a*v,b*v) for v,(a,b) in zip(res,bounds))
    return Fraction(bd,den)

def certify(c,bounds,ub,eq):
    if all(v==0 for v in c):return Fraction(0),1
    U,B=sparse(ub,len(c)); E,D=sparse(eq,len(c)); scale=10**6
    r=linprog(-np.array(c,dtype=float)/scale,A_ub=U,b_ub=B,A_eq=E,b_eq=D,
              bounds=bounds,method='highs')
    assert r.success,r.message
    for lim in (1,10,100,1000,10000):
        y=[max(Fraction(0),Fraction(float(-v*scale)).limit_denominator(lim))
           for v in r.ineqlin.marginals]
        z=[Fraction(float(-v*scale)).limit_denominator(lim) for v in r.eqlin.marginals]
        bound=exact_upper(c,bounds,ub,eq,y,z)
        if bound<=0:return bound,lim
    raise AssertionError(('no exact dual bound',-r.fun*scale,bound))

def main():
    if '--root' in sys.argv:root_replay()
    count=0
    for K,lam,expected in CASES:
        assert any(lam) and min(lam)>=0
        # All original 256 corners map to these viable masks. Coordinates with
        # inactive principal closures occur in no surviving set and only hurt
        # the directional score, so dropping them gives an upper bound.
        masks={sum(1<<i for i,k in enumerate(K) if k&A==k) for A in range(256)}-{0}
        assert len(masks)==expected
        worst=None;limit=1
        for A in sorted(masks):
            b,d=certify(*problem(K,lam,A));assert b<=0
            worst=b if worst is None else max(worst,b);limit=max(limit,d)
        count+=len(masks)
        print(K,lam,'corners',len(masks),'max bound',worst,'reconstruction cap',limit,flush=True)
    assert count==1026
    print('PASS: 1026 exact dual bounds; sharp n=8 threshold 5/3')

if __name__=='__main__':main()
