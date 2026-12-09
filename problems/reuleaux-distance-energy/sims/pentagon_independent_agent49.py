#!/usr/bin/env python3
"""Independent exact parabolic-barrier replay of A59's 106-orbit dual witness.
Uses a different pi identity, direct Taylor terms and error balls, and a barrier
for D^2+1/4 rather than termwise bounds for the second derivative.
All certification decisions are integer/rational. Run without python -O.
"""
from fractions import Fraction as F
from math import factorial, isqrt
from pathlib import Path
from functools import lru_cache
import sys
P=2**160
V=10**10
W=10**18
DELTA_DEN=2*10**10

def up(a,b):
    assert b>0
    return -((-a)//b)

def atan_bounds(q):
    # Even partial sum, next term positive, q=2 or 3.
    s=sum((F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(100)),F(0))
    return s,s+F(1,201*q**201)

a,b=atan_bounds(2);c,d=atan_bounds(3)
# atan(1/2)+atan(1/3)=pi/4, since tan sum=1 and sum in (0,pi/2).
L=4*(a+c);U=4*(b+d)
PI=L.numerator*P//L.denominator
assert F(PI,P)<=L<U<F(PI+2,P)
assert 3*P<PI<PI+2<4*P
# For |x|<=7, Taylor through degree 100 has error at most 7^101/101!.
assert P*7**101<factorial(101)
FACT=[factorial(k) for k in range(101)]
POW=[P**k for k in range(101)]

@lru_cache(maxsize=None)
def trig(n,d):
    # True angle = n*pi/d. Use integer grid angle A/P. All calls |n/d|<=2.
    assert d>0 and abs(n)<=2*d
    A=n*PI//d
    assert abs(A)<=7*P
    power=1;sn=0;cs=0
    for k in range(101):
        if k:
            power*=A
        sg=(-1)**(k//2)
        # k=0 term is P, k=1 term is A, etc.
        t=sg*power*P//(POW[k]*FACT[k])
        if k%2: sn+=t
        else: cs+=t
    # 51 individually floored terms, remainder < 1/P and angle error <5/P.
    # Both sine and cosine true values are within 57/P of the result.
    return cs,sn

C,_=trig(1,10)
assert C-57>9*P//10
R=P*P//(2*C)
# Radius error <=1/P+57/(2*.9^2*P)<37/P.
assert R>0 and R<P
E=300 # each coordinate error in P units, see proof

@lru_cache(maxsize=None)
def pt(v,j=0,refl=1):
    # z=exp(i(2j/5+refl*(v/V-1)/10)pi)-R exp(2ij*pi/5)
    x,y=trig(4*j*V+refl*(v-V),10*V)
    c,s=trig(2*j,5)
    return x-R*c//P,y-R*s//P

# Each input can have arbitrary rational coordinate v, same direct formula.
@lru_cache(maxsize=None)
def midpoint(a,b):
    x,y=trig(a+b-2*V,20*V)
    return x-R,y

def dist(p,q):
    # Coordinate errors <=E/P each => error of norm <=2sqrt(2)E/P <3E/P.
    x=p[0]-q[0];y=p[1]-q[1];r=isqrt(x*x+y*y)
    return max(0,r-3*E),r+1+3*E

def numerator(p,own):
    # (1-|p+(R,0)|^2)^2, in units P^(-2) after squaring r2.
    # p coordinate error E, radius error 37. Use |X|,|Y| bounds directly.
    x,y=abs(p[0]+R),abs(p[1]);e=E+37
    low=(max(0,x-e)**2+max(0,y-e)**2)//P
    high=up((x+e)**2+(y+e)**2,P)
    if own:
        assert low<=P<=high
        return 0,0
    assert high<P or low>P
    return min(abs(P-low),abs(P-high))**2,max(abs(P-low),abs(P-high))**2

def main(path):
    rows=[tuple(map(int,l.split())) for l in Path(path).read_text().splitlines() if l.strip() and not l.startswith('#')]
    assert len(rows)==106 and all(0<=v<=V and w for v,w in rows)
    assert all(rows[i][0]<rows[i+1][0] for i in range(len(rows)-1))
    assert sum(w for _,w in rows)==0 and sum(abs(w) for _,w in rows)<W
    orbit=[]
    for v,w in rows:
        for refl in (1,-1):
            for j in range(5):
                p=pt(v,j,refl)
                own=j==0 or (v==0 and ((refl==1 and j==1) or (refl==-1 and j==4)))
                nlo,nhi=numerator(p,own)
                orbit.append((p,w,nlo,nhi))
    D=10*W*P
    @lru_cache(maxsize=None)
    def pot(v):
        p=pt(v);l=u=0
        for q,w,_,_ in orbit:
            a,b=dist(p,q)
            if w>0:l+=w*a;u+=w*b
            else:l+=w*b;u+=w*a
        return l,u
    def kbound(a,b,H):
        p=midpoint(a,b);C=0;half=up(H,2)
        for q,w,nlo,nhi in orbit:
            if not nhi:continue
            dl,du=dist(p,q);dl=max(0,dl-half);du+=half
            if dl==0:return None
            if w>0:C+=w*up(P*P*nhi,4*dl**3)
            else:C+=w*(P*P*nlo//(4*du**3))
        return C
    nodes=sorted(set([0,V]+[v for v,w in rows]));stack=list(zip(nodes,nodes[1:]))
    accept=split=0;minimum=None
    while stack:
        a,b=stack.pop();assert a<b
        M=min(pot(a)[0],pot(b)[0]);assert M*DELTA_DEN>D
        H=up((PI+2)*(b-a),10*V)
        assert 0<H<P
        C=kbound(a,b,H)
        Q=32*P*P-H*H
        N=None if C is None else M*Q-max(0,4*C-M)*H*H
        if N is not None and N*DELTA_DEN>D*Q:
            val=N*10**15//(D*Q)
            minimum=val if minimum is None else min(minimum,val)
            accept+=1
        else:
            m=(a+b)//2;assert a<m<b,(a,b,N)
            stack.extend(((a,m),(m,b)));split+=1
    # Energy by D5 invariance. I(sigma) = sum_v (w/W) U_sigma(z(v)).
    EL=EU=0
    for v,w in rows:
        l,u=pot(v)
        EL+=w*(l if w>0 else u)
        EU+=w*(u if w>0 else l)
    den=W*D
    assert EL<=EU<0
    print('PASS 106 nodes, 1060 orbit terms, mass',sum(w for _,w in rows),'TV numerator',sum(abs(w) for _,w in rows))
    print('Independent barriers:',accept,'intervals,',split,'splits;',pot.cache_info().currsize,'endpoint evaluations; minimum 1e-15 units',minimum)
    print('I(sigma) enclosed in',EL*10**15//den,up(EU*10**15,den),'times 10^-15')
    print('Improved lower bound on gap from delta^2/(-I):',float(F(den,DELTA_DEN**2*(-EL))))
    # Report conservative exact lower bound in 1e-20 units.
    print('Improved gap lower in 1e-20 units:',den*10**20//(DELTA_DEN**2*(-EL)))

if __name__=='__main__':
    main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('pentagon_dual_agent59.txt'))
