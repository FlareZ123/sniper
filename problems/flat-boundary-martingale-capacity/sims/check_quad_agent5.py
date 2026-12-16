"""Exact coefficient certificate for the truncated-triangle centroid obstruction.
Requires SymPy. All arithmetic is in ZZ[A,C,W,R]. No numeric sampling.
Run: python check_quad_agent5.py [max_n] (default 7; ambient dimension n+2).
"""
import sys
from functools import lru_cache
from math import comb
import sympy as sp

symbols = sp.symbols('A C W R')
P = lambda x: sp.Poly(x, *symbols, domain='ZZ')
A,C,W,R = map(P,symbols)
one,zero=P(1),P(0)

@lru_cache(None)
def h(n, xs):
    if n==0: return one
    if not xs: return zero
    if len(xs)==1: return xs[0]**n
    return sum((xs[-1]**j*h(n-j,xs[:-1]) for j in range(n+1)),zero)

def cleared(n, branch):
    b=one; a=one+A; c=a+C
    S,T=(W,a*W+R) if branch else (W+R,a*W)
    d,e=one+S,one+T
    As,Bt=c+a*S,c+T
    HA,HB=h(n,(As,a*d)),h(n,(Bt,e))
    KA,KB=h(n,(As,a*d,a*d)),h(n,(Bt,e,e))
    DA,DB=(n+2)*S*HA+KA,(n+2)*T*HB+KB
    H0,U0,V0=h(n,(c,a,b)),h(n,(c,a,a,b)),h(n,(c,a,b,b))
    p,q,r=c*d*e,As*e,Bt*d
    H1,U1,V1=h(n,(p,q,r)),h(n,(p,q,q,r)),h(n,(p,q,r,r))
    M=H0*d**(n+1)*e**(n+1)-S*T*H1
    U=U0*d**(n+2)*e**(n+1)-S*S*T*U1
    V=V0*d**(n+1)*e**(n+2)-S*T*T*V1
    return (n+2)*(HA*DB*U+HB*DA*V)-(n+3)*DA*DB*M

def main(max_n):
    for n in range(1,max_n+1):
        for branch in (False,True):
            g=cleared(n,branch)
            terms=g.terms()
            assert all(c>0 for _,c in terms), (n,branch)
            expected=(n+3)*comb(n+2,2)**3//3
            assert g.nth(0,0,0,0)==expected>0, (n,branch)
            print(n,int(branch),len(terms),expected,flush=True)
            h.cache_clear()
    print('PASS: all coefficients positive (zero terms omitted); strict constant terms.')

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 7)
