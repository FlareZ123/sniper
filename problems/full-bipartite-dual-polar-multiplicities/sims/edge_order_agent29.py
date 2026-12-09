#!/usr/bin/env python3
"""Exact all-rank edge-crossing certificates for real PF5 and PF6.
Uses the sparse polynomial arithmetic in the pinned PF4 certificate.
"""
from edge4_certificate_agent29 import P,q,v,a,H as H4old
from functools import lru_cache
from collections import defaultdict
from fractions import Fraction
from math import comb

g=1+q*v
@lru_cache(None)
def br(j):return sum(q**i for i in range(j)) if j else P.c(0)
@lru_cache(None)
def fac(j):return fac(j-1)*br(j) if j else P.c(1)

def divide(p,d):
    """Exact polynomial division by a nonzero polynomial in q alone."""
    p=P(p);out=P();lead=max(d);c=d[lead];assert lead[1:]==(0,0)
    while p:
        k=max(p);z=p[k];assert k[0]>=lead[0] and z%c==0,(k,lead,z,c)
        mon=P({(k[0]-lead[0],k[1],k[2]):z//c});out=out+mon;p=p-mon*d
    return out
@lru_cache(None)
def L(j):return q**max(0,(j-1)*(j-2)//2)*fac(j) if j else P.c(1)
@lru_cache(None)
def F(j):
    if j==0:return P.c(1)
    if j==1:return a
    return a*q**(j-1)*F(j-1)+(a+1)*q**(j-2)*(q**(j-1)-1)*F(j-2)
@lru_cache(None)
def Gnum(j):
    if j==0:return P.c(1)
    if j==1:return g
    return Gnum(j-1)*(v-br(j-2))
@lru_cache(None)
def m(j):
    """L(j) times coefficient m_j of P_D."""
    z=P()
    for h in range(j//2+1):
        t=j-2*h;n=t+h
        den=q**max(0,(n-1)*(n-2)//2)*fac(t)*fac(h)
        z=z+F(t)*Gnum(n)*divide(L(j),den)
    return z
@lru_cache(None)
def H(j):
    """L(j) times the order-j edge solid d_j(1)."""
    if j==0:return P.c(1)
    return sum((1 if i%2 else -1)*m(i)*H(j-i)*divide(L(j),L(i)*L(j-i)) for i in range(1,j+1))

def vbase(p):
    """v -> q^2+q+1+w."""
    vmax=max(k[1] for k in p); z=[P.c(1)]
    for i in range(vmax):z.append(z[-1]*(q*q+q+1))
    out=defaultdict(int)
    for (i,j,k),c in p.items():
        for l in range(j+1):
            cc=c*comb(j,l)
            for (e,_,__),b in z[j-l].items():out[(i+e,l,k)]+=cc*b
    return P({k:c for k,c in out.items() if c})
def shift(p,index,lo):
    """x -> (b+u)/d, multiplied by d^degree_x (positive)."""
    lo=Fraction(lo);b,d=lo.numerator,lo.denominator;n=max(k[index] for k in p);out=defaultdict(int)
    powers=[[comb(i,j)*b**(i-j)*d**(n-i) for j in range(i+1)] for i in range(n+1)]
    for k,c in p.items():
        i=k[index];k=list(k)
        for j,f in enumerate(powers[i]):
            k[index]=j;out[tuple(k)]+=c*f
    return P({k:c for k,c in out.items() if c})
def eval_const(p,index,r):
    """x -> b/d, multiplied by d^degree_x."""
    r=Fraction(r);b,d=r.numerator,r.denominator;n=max(k[index] for k in p);out=defaultdict(int)
    powr=[b**i*d**(n-i) for i in range(n+1)]
    for k,c in p.items():
        i=k[index];k=list(k);k[index]=0;out[tuple(k)]+=c*powr[i]
    return P({k:c for k,c in out.items() if c})
def positive(name,p):
    assert p and min(p.values())>0 and p.get((0,0,0),0)>0,(name,min(p.values()),p.get((0,0,0),0))
    print(name,'terms',len(p),'min',min(p.values()),'constant',p[(0,0,0)])

def main():
    assert H(4)==q*q*g*H4old
    cases={5:([(2,Fraction(9,8)),(3,1)],[(3,Fraction(9,8))]),
           6:([(2,Fraction(13,8)),(3,Fraction(4,3)),(Fraction(9,2),1)],[(3,Fraction(13,8)),(Fraction(9,2),Fraction(4,3))])}
    for R,(quadrants,corners) in cases.items():
        h=H(R);C=h.coef(2,R)
        assert max(k[2] for k in h)==R
        positive(f'R{R} leading',shift(shift(C,0,2),1,1))
        Nq=h.diff(0)*C-h*C.diff(0);Nv=h.diff(1)*C-h*C.diff(1)
        polynomials=[vbase(Nq),vbase(q*q*(q+1)*Nq+2*v*v*Nv),vbase(a*h.diff(2)-R*h)]
        for q0,a0 in quadrants:
            for name,p in zip(['Nq','chain','Na'],polynomials):
                positive(f'R{R} {name} q>={q0} a>={a0}',shift(shift(p,0,q0),2,a0))
        for q0,a0 in corners:
            positive(f'R{R} excludes lower PF at corner {q0},{a0}',-eval_const(eval_const(vbase(H(R-1)),0,q0),2,a0))
    print('PASS: all PF5/PF6 crossing certificates')
if __name__=='__main__':main()
