#!/usr/bin/env python3
"""Exact degree-five scalar-census obstruction, via g_m for m <= 14.
Uses central_census_agent26.py (blob 1951255dc74f4fe141e96e6c34a0a0efa49cc5d2).
No fitting to shape samples; builds exact central class polynomials.
"""
from math import comb
from functools import lru_cache
import sympy as s
from central_census_agent26 import build, parts

n,C,K,G=build(14)
p,q=C[:2]
d,A,B,L,E=s.symbols('d A B L E')
# P-Q=-d(z+A), midpoint z^5+A z^4+B z^3+(AB-16p) z^2+Lz+E.
# R=(1+A t)/(1+A t+B t^2+(AB-16p)t^3+L t^4+E t^5).
r=[s.Integer(1),s.Integer(0)]
for i in range(2,11):
    r.append(s.expand(-sum([1,A,B,A*B-16*p,L,E][j]*r[i-j]
                          for j in range(1,min(5,i)+1))))
# log(P/Q)=-d t^4 R-d^3 t^12 R^3/12+O(t^15).
D={0:s.Integer(0)}
for i in range(1,len(C)+1):
    h=i+1
    cubic=sum(r[a]*r[b]*r[h-12-a-b]
              for a in range(h-11) for b in range(h-11-a)) if h>=12 else 0
    D[i]=s.expand((d*r[h-4] if h>=4 else 0)+d**3*cubic/12
                  -sum(s.Rational(comb(h,k),2**(k-1)*h)*D[h-k]
                       for k in range(3,h+1,2)))
assert D[3]==d and D[4]==0 and D[6]==16*p*d
assert s.expand(D[5]+(B+s.Rational(5,6))*d)==0
assert s.expand(D[8]/d-(16*A*A*p+A*L-32*B*p-s.Rational(112,3)*p-E))==0
base={C[2]:(2*n+41)*p}
plus={x:x+D[i+1]/2 for i,x in enumerate(C)}
minus={x:x-D[i+1]/2 for i,x in enumerate(C)}
def diff(m):return s.expand((G[m].xreplace(plus)-G[m].xreplace(minus)).subs(base))
assert diff(7)==diff(8)==0
r9=diff(9);r10=s.expand(diff(10)-(n-45)*r9)
assert s.expand(r9-(D[8]-24*p*D[5]+(-32*n+s.Rational(7720,3))*p*d))==0
assert s.expand(r10-4*p*((-6*q+3*n*n+265*n+15666)*d-90*D[5]))==0
Q=3*n*n+265*n+15741+90*B
base[q]=Q/6
base[E]=16*A*A*p+A*L-8*B*p-32*p*n+2556*p
assert diff(9)==diff(10)==0

def residual(m):return s.factor(diff(m)/d)
r11=residual(11);r12=residual(12)
assert s.diff(r11,C[4])==-48 and s.diff(r12,C[3])==-40*p
c5=s.solve(r11,C[4])[0]
c4=s.solve(r12.subs(C[4],c5),C[3])[0]
R4=(-48*A*A*B*B-384*A*A*B*n+4208*A*A*B-768*A*A*n*n+16832*A*A*n
    +3555396*A*A+466944*A*p+96*B*B*n+22140*B*B+816*B*n*n+230288*B*n
    +9623060*B+4352*p*p+29184*L+3008*n**3+422712*n*n+48389872*n+159778571)
assert s.expand(1920*c4-R4)==0
base2={C[4]:c5,C[3]:c4}
r13=s.factor(residual(13).subs(base2));r14=s.factor(residual(14).subs(base2))
assert s.diff(r13,C[6])==-64 and s.diff(r14,C[5])==56*p
c7=s.solve(r13,C[6])[0]
c6=s.solve(r14.subs(C[6],c7),C[5])[0]
R6=(61440*A**4*B+245760*A**4*n-19630080*A**4+288*A*A*B**3+1920*A*A*B*B*n
    -41904*A*A*B*B+1536*A*A*B*n*n-387968*A*A*B*n-15974344*A*A*B
    -6144*A*A*n**3-881408*A*A*n*n+109747040*A*A*n-11642580*A*A
    +1929216*A*B*p+18530304*A*p*n+1037531136*A*p-576*B**3*n-309480*B**3
    -4128*B*B*n*n-1807968*B*B*n-169134948*B*B-3072*B*p*p+178176*B*L
    -3840*B*n**3-262976*B*n*n-715592784*B*n-27454352998*B
    +114688*p*p*n-375808*p*p+1388544*L*n+46442496*L+27264*n**4
    +5302784*n**3-233611736*n*n-89625065432*n-1067789540791)
assert s.expand(10752*c6-R6)==0

def zero_mod(poly,mod,*vs):
    return all(int(x)%mod==0 for x in s.Poly(s.expand(poly),*vs).coeffs())
N=s.Symbol('N')
assert zero_mod((R4-2*((A*A+1)*B+p*p+1)).subs(n,3*N),3,A,B,L,p,N)
F=(A**4*B+2*A*A*B*B+2*A*A*B*N+2*A*A*B+2*B**3+2*B*L+2*B*N+B+L+2*N+2)
assert zero_mod((5*R6-140*R4+35840*Q).subs({n:3*N,p:0})-3*F,9,A,B,L,N)
# Case A=0,B=2,L=0: F=2 mod 3; A=+-1,B=L=1: F=1 mod 3.
for a,b,l,expected in [(0,2,0,2),(1,1,1,1),(2,1,1,1)]:
    assert all(int(F.subs({A:a,B:b,L:l,N:j}))%3==expected for j in range(3))
print('Exact g9--g14 residuals and mod-3/mod-9 obstruction: PASS')

@lru_cache(None)
def down(shape):
    if not shape:return (1,)
    a=[1]+[0]*sum(shape)
    for i,x in enumerate(shape):
        if i+1==len(shape) or shape[i+1]<x:
            child=shape[:i]+((x-1,) if x>1 else ())+shape[i+1:]
            for j,v in enumerate(down(child),1):a[j]+=v
    return tuple(a)

def transpose(shape):
    return tuple(sum(x>=i for x in shape) for i in range(1,shape[0]+1)) if shape else ()
count=0
for rank in range(14):
    seen={}
    for shape in parts(rank):
        ds=down(shape);count+=1
        assert ds not in seen or seen[ds] in (shape,transpose(shape))
        seen[ds]=shape
assert count==373
print('All 373 partitions of ranks 0--13: no nonconjugate full census collision')
