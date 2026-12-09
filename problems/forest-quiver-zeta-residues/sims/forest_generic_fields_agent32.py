import sympy as sp
from fractions import Fraction
from math import isqrt
from functools import lru_cache

@lru_cache(None)
def divisors(n): return tuple(map(int,sp.divisors(n)))
@lru_cache(None)
def phi(n): return int(sp.totient(n))
@lru_cache(None)
def cycoeff(n):
    z=sp.Symbol('z');return tuple(map(int,sp.Poly(sp.cyclotomic_poly(n,z),z).all_coeffs()))
def cyc(n,q):
    ans=0
    for a in cycoeff(n): ans=ans*q+a
    return ans

def val(n,l):
    if n==0:raise ValueError('zero')
    v=0
    while n%l==0:n//=l;v+=1
    return v

def bounds(I):
    C=max(0,I-1)
    F=max(6,C//2)
    B=1
    for l in sp.primerange(2, (C+2)//2+1):
        l=int(l);b=((l-2)*(l-1)+C)//(l*(l-1)); B*=l**b
    return C,F,B

@lru_cache(None)
def possible(I):
    C,F,B=bounds(I);ans=[]
    for f in range(1,F//2+1):
      for n in range(2,F//f+1):
        for g in divisors(f):
          for p in sp.primerange(2,isqrt(4*F*B)+1):
            p=int(p)
            if p**(n*phi(f))>=4*n*g*B:break
            Q=p**(f//g); cs=[(k,cyc(g*k,Q)) for k in divisors(n)]
            L=1
            for k,c in cs:L*=c
            if n*g*B%L:continue
            ok=True
            for k,c in cs:
              for l in sp.factorint(c):
                l=int(l);v=val(k,l);h=val(g,l)
                V=Fraction(val(Q**(g*k)-1,l)) if not h+v else (Fraction(val(Q+1,2)) if l==2 and h+v==1 else Fraction(1,phi(l**(h+v))))
                if V*l**v > Fraction(l-2,l)+Fraction(C,l*(l-1)):
                    ok=False;break
              if not ok:break
            if ok:ans.append((p,f,n,g))
    return sorted(ans)

if __name__=='__main__':
  for I in range(1,19):
    z=possible(I);print(I,bounds(I),len(z),z,flush=True)
