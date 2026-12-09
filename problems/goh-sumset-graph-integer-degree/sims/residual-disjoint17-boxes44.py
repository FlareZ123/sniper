#!/usr/bin/env python3
"""Exact scalar certificate for disjoint component large-order Goh bound."""
from math import gcd,lcm
from collections import Counter
from sys import argv
Q0=int(argv[1]) if len(argv)>1 else 5000
DEPTH=int(argv[2]) if len(argv)>2 else 14
M=int(argv[3]) if len(argv)>3 else 100
MS=[m for m in range(17,M+1) if m%4 and gcd(m,15015)==1]
D=lcm(2**DEPTH,Q0,34,100,2*M,3,*MS)
# Units D/q. All maxima are rounded outward.
def cd(a,b): return -((-a)//b)
EPS=D//Q0
TAIL=cd(D,M+1)
counts=Counter()

def bnd(A,B,C,E,mode):
    # c/q in [A,B]/D, s/q in [C,E]/D
    # b/s<=1/2 and t<=c; also s>=c and b>0
    if B*17<=2*D or E<=A: return True
    W=E-A; U=D-C
    base=cd(W+EPS,2)
    if base<=0: return True
    T=min(B,U)
    if mode=='nonparity':
        L=max(A,min(D,2*A-D//17))
        if L>0:T=min(T,cd(U*L+B*B,2*L))
        if 17*base*T<C*D:return True
        # j,k both have index > M; otherwise one has a listed index m.
        cap=cd(W+2*TAIL,3)
        if 17*min(base,cap)*T>=C*D:return False
        for m in MS:
            J=D//m; small=m*EPS
            z=max(1,cd(A,J))
            for r in range(1,min(m,cd(base,J))+1):
                b0=(r-1)*J
                x=min(base,r*J,W+small-(2*r-1)*J)
                if x>=b0 and 17*x*T>=C*D:return False
                y=min(base,r*J,cd(E+small-(r+z-1)*J,2))
                if y>=b0 and 17*y*T>=C*D:return False
        return True
    elif mode=='same':
        # X_even+Y_even bound t/q <= 1/2 - c/q - 3b/(2q) + 1/17.
        # s>=2b+c-1. Let H=1/2-c_lo+1/17.
        # Upper bound max b*min(T,H-3b/2) for 0<=b<=base via concavity.
        H=D//2-A+D//17
        if H<=0:return True
        # Split into b boxes implicitly by optimizing piecewise quadratic.
        # scale product in D^2; b0 where linear cap changes; b1 quadratic vertex.
        # To avoid rounding errors, use rational Fraction for the few unresolved boxes.
        from fractions import Fraction as F
        bmax=F(base)
        H=F(H); t=F(T)
        xs=[F(0),bmax,min(bmax,max(0,2*(H-t)/3)),min(bmax,max(0,H/3))]
        v=max(x*max(0,min(t,H-3*x/2)) for x in xs)
        return 17*v<C*D
    elif mode=='opposite':
        # both period subgroups lie in H, j,k<=q/34, jk<=q;
        # j+k<=q/34+34 provided q>=34^2.
        base=min(base,cd(W+D//34+34*EPS,3))
        if base<=0:return True
        H=D//2+D//34
        from fractions import Fraction as F
        H=F(H); t=F(T); bmax=F(base)
        xs=[F(0),bmax,min(bmax,max(0,(H-t)/2)),min(bmax,H/4)]
        v=max(x*max(0,min(t,H-2*x)) for x in xs)
        return 17*v<C*D
    raise AssertionError(mode)

def visit(A,B,C,E,h,mode):
    counts[mode,'nodes']+=1
    if bnd(A,B,C,E,mode):counts[mode,'leaves']+=1;return
    if h==DEPTH:
        counts[mode,'bad']+=1
        if counts[mode,'bad']<=10:print('BAD',mode,[float(x/D) for x in (A,B,C,E)],flush=True)
        return
    a=(A+B)//2;c=(C+E)//2
    for x,y in [(A,a),(a,B)]:
        for z,w in [(C,c),(c,E)]:visit(x,y,z,w,h+1,mode)

for mode in ('nonparity','same','opposite'):
    visit(0,D,0,D,0,mode)
    print(mode,[(k[1],v) for k,v in counts.items() if k[0]==mode],flush=True)

assert all(counts[mode,"bad"]==0 for mode in ("nonparity","same","opposite"))
