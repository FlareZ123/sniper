"""Symbolic certificate and independent exact probability checks; Python 3 + SymPy."""
from fractions import Fraction as Q
from itertools import combinations
import sympy as z

a,b,s,p=z.symbols('a b s p')
D=(a+b)**2-s*(a+b)+p
E=a+2*b-s
B=(a-b)/(a*b)
C=(s*(a+b)-2*p)/(a*b*D)
K=-p*(2*a+2*b-s)/(a*b**2*D*E)
disc=B**2*C**2-4*C**3-4*B**3*K-27*K**2+18*B*C*K
N=z.Poly(z.cancel(disc*a**4*b**5*D**3*E**2),a)
assert N.degree()==9
expected=[4*(s*s-4*p),12*s*s-40*p,16*p+5*s*s,112*p-18*s*s,48*p-21*s*s,-96*p,11*s*s-80*p,16*p+6*s*s,32*p+s*s,8*p]
for i in range(10):
    c=z.Poly(N.nth(i),b)
    assert c.degree()==9-i and z.expand(c.LC()-expected[i])==0
assert z.factor(N.nth(0)+b**5*(2*b-s)**2*(4*p-s*s)*(b*b-b*s+p))==0
assert z.Poly(N.as_expr().subs(a,b),b).LC()==-288*s**3
# Exact independent first-winner recurrence for all antichain triples.
# Roots 0,1,2 have ideal sizes a,b,b; overlap c,d only on 01 and 02.
count=0
for c in range(1,7):
  for d in range(c,7):
    for bb in range(d+1,d+15):
      for aa in range(c+d+1,c+d+16):
        sizes=[aa,bb,bb]; ov={(0,1):c,(0,2):d,(1,2):0}; J={():Q(1)}
        for k in range(1,4):
          for T in combinations(range(3),k):
            U=sum(sizes[i] for i in T)-sum(ov[i,j] for i,j in combinations(T,2))
            J[T]=sum(J[tuple(j for j in T if j!=i)] for i in T)/U
        e1=sum(J[(i,)] for i in range(3)); e2=sum(J[T] for T in combinations(range(3),2)); e3=J[(0,1,2)]
        q=Q(1,bb)
        shifted=(3*q-e1,3*q*q-2*q*e1+e2,q**3-e1*q*q+e2*q-e3)
        den=(aa+bb-c)*(aa+bb-d)
        exact=(Q(aa-bb,aa*bb),Q((c+d)*(aa+bb)-2*c*d,aa*bb*den),-Q(c*d*(2*aa+2*bb-c-d),aa*bb**2*den*(aa+2*bb-c-d)))
        assert shifted==exact
        count+=1
# Critical scaling and constant correction: epsilon=b^(-1/2), a=b+t/epsilon+k.
e,t,k=z.symbols('e t k'); R=1+t*e+k*e**2
scaledB=(t+k*e)/R
# s=c+d and p=cd
scaledC=(s*(R+1)-2*p*e**2)/(R*((R+1)**2-s*(R+1)*e**2+p*e**4))
scaledK=-p*e*(2*R+2-s*e**2)/(R*((R+1)**2-s*(R+1)*e**2+p*e**4)*(R+2-s*e**2))
assert z.simplify(scaledB.diff(e).subs(e,0)-(k-t*t))==0
assert z.simplify(scaledC.diff(e).subs(e,0)+3*t*s/4)==0
assert z.simplify(scaledK.diff(e).subs(e,0)+p/3)==0
w=-t/2
F1=z.expand((k-t*t)*w*w-3*t*s*w/4-p/3)
assert z.simplify(F1.subs(t**4,4*s*s).subs(t*t,2*s)-(s*k/2-s*s/4-p/3))==0
print(f'PASS degree-nine symbolic discriminant, ten leading coefficients, critical correction; {count} independent exact triple identities')
