#!/usr/bin/env python3
"""Exact symbolic branch constants for the seven eventual-extremizer families."""
import sympy as sp
from functools import lru_cache
z=sp.Symbol('z')
def root(*xs):return tuple(sorted(xs))
leaf=();p2=root(leaf);p3=root(p2);p4=root(p3);p5=root(p4);E3=root(leaf,leaf,leaf)
X5=root(root(leaf,p2));X8=root(root(p4,p2));X10=root(root(p4,E3))
G4=p4;G6=root(X5);G9=root(X8)
@lru_cache(None)
def states(t):
 c=[states(x) for x in t]
 A=z*sp.prod(a+b+c0 for a,b,c0 in c)
 C=sp.prod(b for a,b,c0 in c)
 B=sp.prod(a+b for a,b,c0 in c)-C
 return tuple(map(sp.expand,(A,B,C)))
@lru_cache(None)
def RS(t):
 a,b,c=states(t);return sp.cancel((a+b)/(a+b+c)),sp.cancel(b/(a+b+c))
@lru_cache(None)
def size(t):return 1+sum(map(size,t))
def core(j,*others):
 R,S=RS(j);A=sp.cancel(R*sp.prod(RS(i)[0] for i in others));B=sp.cancel(S*sp.prod(RS(i)[1] for i in others))
 A0=A.subs(z,0);B0=B.subs(z,0);D=A0-B0
 h=sp.cancel((3*A0+B0)/(2*D));b=sp.cancel(sp.diff(A-B,z).subs(z,0)/D)
 return 1+size(j)+sum(map(size,others)),D,h,b
def main():
 print('R3,S3',RS(p3));print('fixed cores N=3k+c, d=const*2^-k; H=h*k+b')
 Q=sp.Rational
 families=[('r0',p5,(),(6,Q(1,5),Q(11,2),Q(16,5))),
 ('r1',p5,(X10,),(16,Q(1,25),Q(11,2),Q(102,5))),
 ('r2-A',root(G4,p2),(),(8,Q(1,5),Q(15,2),Q(16,5))),
 ('r2-B',root(G6),(),(8,Q(1,5),Q(11,2),Q(16,5))),
 ('r2-C',root(G9),(),(11,Q(1,10),Q(19,2),Q(103,10))),
 ('r2-D',p5,(X5,),(11,Q(1,10),Q(11,2),Q(87,10))),
 ('r2-E',p5,(X8,),(14,Q(1,20),Q(11,2),Q(197,10)))]
 for name,j,others,expected in families:
  got=core(j,*others);assert got==expected,(name,got,expected);print(name,got)
 print('Exact seven-family constants PASS')
if __name__=='__main__':main()
