#!/usr/bin/env python3
"""Exact scalar part of the local anisotropic Schatten-6 support proof."""
from fractions import Fraction as Q
from math import comb,lcm
from pathlib import Path
import json
import sympy as sp
import numpy as np
T,H,E=sp.symbols('t theta epsilon');VAR=(T,H,E)
LO=(Q(725,1000),Q(0),Q(0));HI=(Q(739,1000),Q(1),Q(3,1000));k=450
def controls(p):
 p=sp.Poly(p,*VAR,domain=sp.QQ);terms=p.terms();degs=[int(p.degree(v)) for v in VAR];D=lcm(*(int(c.q) for _,c in terms));net=np.zeros(tuple(d+1 for d in degs),dtype=object)
 for ix,c in terms:net[ix]=int(c*D)
 for ax,d in enumerate(degs):
  lo,hi=LO[ax],HI[ax];B=[[sum((Q(comb(k,j)*comb(i,j),comb(d,j))*lo**(k-j)*(hi-lo)**j for j in range(min(k,i)+1)),Q(0)) for k in range(d+1)] for i in range(d+1)]
  D=lcm(*(v.denominator for row in B for v in row));A=np.array([[int(v*D) for v in row] for row in B],dtype=object);v=np.moveaxis(net,ax,0);shape=v.shape;v=(A@v.reshape(d+1,-1)).reshape(shape);net=np.moveaxis(v,0,ax)
 return net
def positive(p,label):
 net=controls(p);assert min(net.flat)>0,label
 print('PASS',label,'degrees',tuple(d-1 for d in net.shape),'one exact Bernstein box',flush=True)
if __name__=='__main__':
 data=json.loads(Path(__file__).with_name('local-sextic-anisotropic-template-agent45.json').read_text());S=data['scale'];m=[sp.Matrix(a)/S for a in data['M']];M=2*(H-sp.Rational(1,2))*(H-1)*m[0]-4*H*(H-1)*m[1]+2*H*(H-sp.Rational(1,2))*m[2]
 z=[(1+H)/3,(1-2*H)/3,(H-2)/3];assert sp.expand(sum(z))==0
 h=(1-T)**6;B=64-h;C=64+2*h;D=B*C;DN=[-M[i,i]*C+h*sp.trace(M) for i in range(3)]
 assert sp.expand(sum(DN)+B*sp.trace(M))==0
 # beta_i=1+epsilon*Delta_i, Delta_i=DeltaN_i/D.
 delta=[-k*(T**6-1)*C*z[i]+k*k*E*DN[i] for i in range(3)]
 ct=sp.Rational(247,2000)
 assert (Q(247,2000)/Q(3,25))**5>Q(80,79)**11 # Taylor remainder bound
 for i in range(3):
  positive(D/80+E*delta[i],f'beta lower {i}');positive(D/80-E*delta[i],f'beta upper {i}')
 # mean beta^-1/5 <= 1+epsilon^2 U, U=UN/D^2.
 UN=-sp.Rational(k*k,15)*sum(DN)*D+ct/3*sum(v*v for v in delta)
 positive(UN,'nonnegative U');positive(D*D/10000-E*E*UN,'epsilon^2 U <= 1/10000')
 F=sp.Rational(50011,10000)
 assert Q(50011,10000)>sum(Q(comb(5,i),10000**(i-1)) for i in range(1,6))
 # F_actual=F0+epsilon^2 Q_actual; QN=(1+t^5)*Q_actual.
 AN=32-(1-T)**5;AD=1+T**5
 QN=AN*sum(comb(6,i)*sp.Rational(1,3)**(6-i)*E**(i-2)*sum(v**i for v in z) for i in range(2,7))-k*AD*sum(comb(6,i)*sp.Rational(1,3)**(6-i)*E**(i-1)*sum(v**(i+1) for v in z) for i in range(1,7))
 # F0=C/(243*(2+t^6)).  Verify Q_actual+F0*F*U<0 exactly.
 positive(-QN*D*D*243*(2+T**6)-AD*C*F*UN,'strict anisotropic scalar decrease')
 print('PASS local scalar objective for t in [.725,.739], imbalance in [0,.003]',flush=True)
