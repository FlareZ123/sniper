"""Exact finite checks for the unrestricted Hoggatt transversal theorem."""
from math import factorial, prod
from fractions import Fraction as Q
import sympy as S
X=S.symbols("x")

def coeff(N,r,s,d):
    return [prod(factorial(s+r*N+j)//factorial(s+r*i+j)
                 for j in range(d)) for i in range(N+1)]

def rr(N,r,s,d):
    f=S.Poly.from_list(coeff(N,r,s,d)[::-1], X)
    return sum(e*g.count_roots(-S.oo,0)
               for g,e in f.sqf_list()[1])==N

def threshold(N,r,s):
    lo,hi=0,3*(s+r*N)
    assert rr(N,r,s,hi)
    while hi-lo>1:
        m=(lo+hi)//2
        if rr(N,r,s,m): hi=m
        else: lo=m
    assert rr(N,r,s,hi) and (hi==1 or not rr(N,r,s,hi-1))
    return hi

expected={
 (1,0):[3,6,8,10,13,15,17,19,21,24,26,28,30,33,35],
 (2,0):[1,2,3,3,4,5,6,6,7],
 (2,1):[2,2,3,4,4,5,6,7,7],
 (3,0):[1,1,2,2,3,3,4,4,4],
 (3,2):[1,2,2,3,3,3,4,4,5],
}
if __name__=="__main__":
    for (r,s),want in expected.items():
        got=[threshold(N,r,s) for N in range(2,len(want)+2)]
        assert got==want
        print(r,s,got)
    checks=0
    for r in range(1,6):
      for s in range(r):
       for d in range(1,7):
        N=6
        a=coeff(N,r,s,d)
        for i in range(1,N):
         m=s+r*i
         q=Q(a[i]**2,a[i-1]*a[i+1])
         assert q==prod(1+Q(d,m-r+h+v)
                        for h in range(1,r+1) for v in range(r))
         checks+=1
        for p in (1,2,3):
         for k in (0,3,17):
          l=r*N+s
          for i in range(N+1):
           h=prod(Q(factorial(j)*factorial(k+l+p*i+j),
                     factorial(k+(p+r)*i+j)*factorial(l-r*i+j))
                  for j in range(d))
           g=Q(1,prod(factorial(l-r*i+j) for j in range(d)))
           ratio=prod(factorial(j)*prod(range(k+(p+r)*i+j+1,k+l+p*i+j+1))
                      for j in range(d))
           assert h==g*ratio
           checks+=1
    print("Exact quotient/reduction identities:",checks)
