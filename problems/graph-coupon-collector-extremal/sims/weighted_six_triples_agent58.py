#!/usr/bin/env python3
"""Exact local residual diagnostics for six-item weighted triple laws."""
from fractions import Fraction as F
from itertools import product
from math import comb
from functools import lru_cache

H=36
C=(1,)*(H+1)
B=(0,)+C[1:]
A=(0,0)+C[2:]
D=(0,0,0)+C[3:]

def mul(x,y):
    return tuple(sum(comb(h,k)*x[k]*y[h-k] for k in range(h+1)) for h in range(H+1))
def sub(x,y): return tuple(a-b for a,b in zip(x,y))
B2,AC,AB,DC,A2,BD,BC,AD,D2,C2=(mul(x,y) for x,y in [(B,B),(A,C),(A,B),(D,C),(A,A),(B,D),(B,C),(A,D),(D,D),(C,C)])
L2,L3,L4=sub(B2,AC),sub(AB,DC),sub(A2,BD)
assert all(x>=0 for l in (L2,L3,L4) for x in l)

@lru_cache(None)
def Q2(p): return tuple(b-p*l for b,l in zip(B2,L2))
@lru_cache(None)
def Q3(z): return tuple(b-2*z/(1+z)*l for b,l in zip(AB,L3))
@lru_cache(None)
def Q4(p): return tuple(b-p*l for b,l in zip(A2,L4))

def check(Q,idle,children):
    for h in range(H):
        assert idle*Q[h]+sum(w*S[h] for w,S in children)>=Q[h+1],(h,idle,children)

def main():
    counts=[0]*3
    for N in (3,4,6,8,12):
        f=[F(i,N) for i in range(N+1)]
        for p in f:
            check(Q2(p),p,[(2-p,BC)]);counts[0]+=1
        for x,z in product(f,repeat=2):
            if 1+x<2*z or 1+z<2*x: continue
            for p1,p2 in product(f,repeat=2):
                p3=1+x+z-p1-p2
                if not all(max(x,z)<=p<=1 for p in (p1,p2,p3)): continue
                weights=[(1-z)/2-x/6+p/2 for p in (p1,p2,p3)]
                assert sum(a*p for a,p in zip(weights,(p1,p2,p3)))<=1+z*(1-z)/2
                check(Q3(z),z,[(a,Q2(p)) for a,p in zip(weights,(p1,p2,p3))]);counts[1]+=1
        # All compositions of t into four z_i; independent upper bound on a_i.
        for t in f:
            for z1,z2,z3 in product(f,repeat=3):
                z4=t-z1-z2-z3
                if z4<0: continue
                zs=(z1,z2,z3,z4)
                for h in range(H):
                    # exact lower bound on forcing for ANY admissible removal rates
                    rhs=2*AB[h]-sum(zs)*L3[h]
                    assert rhs==Q4(t)[h+1]
                counts[2]+=1
    print('PASS:',counts,'local rational states,',sum(counts)*H,'exact coefficient checks')
if __name__=='__main__':main()
