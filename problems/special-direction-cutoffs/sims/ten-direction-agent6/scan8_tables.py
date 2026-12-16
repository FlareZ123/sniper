"""Exact scale-120 trigonometric tables for the degree-eight Fourier gate."""
from fractions import Fraction as F
from math import factorial,gcd
from pathlib import Path
import sys

def atan_bounds(q,N=12):
    z=sum((F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(N)),F(0));e=F(1,(2*N+1)*q**(2*N+1));return (z,z+e) if N%2==0 else (z-e,z)
lo5,hi5=atan_bounds(5);lo239,hi239=atan_bounds(239)
lo,hi=16*lo5-4*hi239,16*hi5-4*lo239
assert F(314159,100000)<lo<hi<F(314160,100000)
PI=F(314159,100000);ERR=F(1,100000)
# theta=pi/sqrt(10), theta^2<987/1000; decreasing cos and lower Taylor at sqrt bound.
z=F(987,1000);assert F(314160,100000)**2/10<z
assert 120*(1-z/2+z*z/24-z**3/720)>65

def table(p):
 C=[];S=[]
 for r in range(p):
  rr=r if 2*r<p else r-p;x=2*PI*rr/p;angleerr=2*ERR*abs(rr)/p
  for L,odd in [(C,0),(S,1)]:
   v=sum(((-1)**j*x**(2*j+odd)/factorial(2*j+odd) for j in range(15)),F(0));err=abs(x)**(30+odd)/factorial(30+odd)+angleerr
   t=round(120*v);assert abs(120*v-t)+120*err<1;L.append(t+120)
 return C,S
if __name__=='__main__':
 p=int(sys.argv[1]);C,S=table(p)
 with open(f'table{p}.txt','w') as f:f.write(' '.join(map(str,C))+'\n'+' '.join(map(str,S))+'\n')
