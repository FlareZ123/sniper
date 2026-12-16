#!/usr/bin/env python3
from math import gcd,lcm
from collections import Counter
from sys import argv
from fractions import Fraction as F
Q0=int(argv[1]) if len(argv)>1 else 5000
DEPTH=int(argv[2]) if len(argv)>2 else 14
M=int(argv[3]) if len(argv)>3 else 100
MS=[m for m in range(17,M+1) if m%4 and gcd(m,15015)==1]
D=lcm(2**DEPTH,Q0,34,100,2*M,3,*MS)
NUM=4*Q0-17;DEN=68*Q0
def cd(a,b): return -((-a)//b)
EPS=D//Q0;TAIL=cd(D,M+1);counts=Counter()
def bnd(A,B,C,E,mode):
    if B*DEN<=2*D*NUM or E<=A:return True
    W=E-A;U=D-C;base=cd(W+EPS,2)
    if base<=0:return True
    T=min(B,U)
    if mode=='nonparity':
        L=max(A,min(D,2*A-D//17))
        if L>0:T=min(T,cd(U*L+B*B,2*L))
        if DEN*base*T<C*D*NUM:return True
        cap=cd(W+TAIL+EPS,3)
        if DEN*min(base,cap)*T>=C*D*NUM:return False
        for m in MS:
            J=D//m;small=EPS
            for r in range(1,min(m,cd(base,J))+1):
                b0=(r-1)*J
                x=min(base,r*J,W+small-(2*r-1)*J)
                if x>=b0 and DEN*x*T>=C*D*NUM:return False
        return True
    elif mode=='same':
        H=D//2-A+D//17
        if H<=0:return True
        bmax=F(base);H=F(H);t=F(T)
        xs=[F(0),bmax,min(bmax,max(0,2*(H-t)/3)),min(bmax,max(0,H/3))]
        v=max(x*max(0,min(t,H-3*x/2)) for x in xs)
        return DEN*v<C*D*NUM
    elif mode=='opposite':
        base=min(base,cd(W+D//34+EPS,3))
        if base<=0:return True
        H=F(D//2+D//34);t=F(T);bmax=F(base)
        xs=[F(0),bmax,min(bmax,max(0,(H-t)/2)),min(bmax,max(0,H/4))]
        v=max(x*max(0,min(t,H-2*x)) for x in xs)
        return DEN*v<C*D*NUM
    raise AssertionError(mode)
def visit(A,B,C,E,h,mode):
    counts[mode,'nodes']+=1
    if bnd(A,B,C,E,mode):counts[mode,'leaves']+=1;return
    if h==DEPTH:
        counts[mode,'bad']+=1
        if counts[mode,'bad']<=3:print('BAD',mode,[float(x/D) for x in (A,B,C,E)],flush=True)
        return
    a=(A+B)//2;c=(C+E)//2
    for x,y in [(A,a),(a,B)]:
        for z,w in [(C,c),(c,E)]:visit(x,y,z,w,h+1,mode)
for mode in ('nonparity','same','opposite'):
    visit(0,D,0,D,0,mode)
    print(mode,[(k[1],v) for k,v in counts.items() if k[0]==mode],flush=True)
assert all(counts[mode,'bad']==0 for mode in ('nonparity','same','opposite'))
