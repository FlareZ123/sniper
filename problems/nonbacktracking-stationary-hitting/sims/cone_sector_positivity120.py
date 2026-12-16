#!/usr/bin/env python3
from sympy.polys.fields import field
from sympy import QQ
from math import comb
from collections import defaultdict
from fractions import Fraction as F
import sys
K,k,b,n=field('k,b,n',QQ)
alpha=k*b; h=1/(1+k); p=1+alpha; t=n*h; w=n/(p-3*n); u=1-4*n
v=n*u/((b+n)*(p-3*n)); eta=w*u/(h*u+(1-h)*(b+n))
Gi=1/(1-t-w); Go=1/(1-t-v); ci=1/(1-2*w); co=1/(1-2*v); c=1/(1-w-v)
L=n*Gi+ci+alpha*c; v0=(alpha+n)*(b+n)/u; Om=n*Go+b*c+2*v0*co
A=w-n/(p-3*n)**2-(1-h)*w*w/(1-t)+h*(1-2*t)*eta/(1+eta)
D=(1-t-w)*(w+t-2*t*eta/(1+eta)); U=(1-2*t)*t/(1+eta)+(w-t)**2
Dstar=n/L-A; s0=D-U-A-3*ci*n*n/L**2
K_H=n*n*c*c*alpha*(1-2*b)/(Om*L*L)
Bc=s0-(1-2*n)*Dstar-K_H
q=K(9)/100
R=K.ring
vals=[('gap1',(Dstar-q*s0)/n**2),('gap2',(Dstar-2*q*Bc)/n**2)]
print('constructed',[(name,len(v.numer),len(v.denom),v.numer.degrees(),v.denom.degrees()) for name,v in vals],flush=True)

def transform(P, axis, lo, hi):
    lo,hi=F(lo),F(hi); D0=lo.denominator*hi.denominator
    l=lo.numerator*(D0//lo.denominator); h=hi.numerator*(D0//hi.denominator)
    d=int(P.degrees()[axis]); pol=[]
    for i in range(d+1):
        a=[0]*(d+1)
        for j in range(i+1):
            v=comb(i,j)*l**(i-j)*h**j*D0**(d-i)
            if v:
                for z in range(d-i+1): a[j+z]+=v*comb(d-i,z)
        pol.append(a)
    out=defaultdict(int)
    for ex,c in P.items():
        for j,v in enumerate(pol[ex[axis]]):
            if v:
                e=list(ex); e[axis]=j; out[tuple(e)]+=c*v
    return R.from_dict({e:v for e,v in out.items() if v})

def test(P,lo,hi,blo,bhi,N):
    P=transform(P,0,lo,hi); P=transform(P,1,blo,bhi); P=transform(P,2,F(1,N),0)
    neg=sum(v<0 for v in P.values()); pos=sum(v>0 for v in P.values())
    total=1
    for d in P.degrees(): total*=int(d)+1
    return neg,pos,total,P.get((0,0,0),0)>0

def run(lo,hi,blo,bhi,N):
    print('RECT',lo,hi,blo,bhi,N,flush=True)
    for name,v in vals:
        for tag,P in [('num',v.numer),('den',v.denom)]:
            print(name,tag,test(P,lo,hi,blo,bhi,N),flush=True)

if __name__=='__main__':
    boxes=[(6,10,F(1,21),F(1,3)),(10,20,F(1,21),F(1,4)),(20,30,F(1,21),F(1,5)),(30,50,F(1,21),F(1,7)),(50,90,F(1,21),F(1,12)),(90,120,F(1,21),F(1,16)),(120,150,F(1,21),F(1,20)),(150,160,F(1,21),F(1021,21000)),(F(1,2),4,F(2,5),F(11,25)),(F(2,3),3,F(11,25),F(9,20))]
    for i,(l,h,a,b) in enumerate(boxes,1):
        got=[test(P,l,h,a,b,1000) for name,v in vals for P in [v.numer,v.denom]]
        assert got==[(0,x,x,True) for x in [1521,2310,4522,5776]],(i,got)
        print(i,got,flush=True)
