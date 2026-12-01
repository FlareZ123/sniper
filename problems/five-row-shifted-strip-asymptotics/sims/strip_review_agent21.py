import sympy as s
from functools import lru_cache
from fractions import Fraction as F
from math import factorial
n=s.symbols('n')
Q=s.prod(5*n+i for i in range(1,5))
P=3152*n**5+6528*n**4+5193*n**3+1969*n**2+354*n+24
R=176576*n**6+405628*n**5+375873*n**4+179491*n**3+46568*n**2+6228*n+336
M=s.Matrix([[-n**2/(3*(3*n+1)*(3*n+2)),0,2*(7*n+2)/(3*(2*n+1)*(3*n+1)*(3*n+2))],[-2*n**2*P/(3*(2*n+1)*(3*n+1)*(3*n+2)*(4*n+1)*(4*n+3)*Q),n**4/(5*Q),2*R/(15*(2*n+1)**2*(3*n+1)*(3*n+2)*(4*n+1)*(4*n+3)*Q)],[0,0,1]])
b=s.Matrix([[-2*n**2*(12*n**2-2*n-1)/(3*(2*n-1)*(4*n-1)),16*n**4/5,(24*n**2+16*n+1)/(120*(2*n-1)**2)]])
T=25216*n**8+9888*n**7-14496*n**6+11208*n**5+23832*n**4+7383*n**3-1522*n**2-939*n-90
u=8*T/((2*n-1)*(4*n-1)*s.rf(3*n+1,3)*s.rf(4*n+1,4))
Q3=137855872*n**11+860969696*n**10+2047036856*n**9+2032587274*n**8-24192441*n**7-1894061166*n**6-1671661480*n**5-524330624*n**4+36004789*n**3+62751860*n**2+13865604*n+927360
v=(3*n+1)*(3*n+2)*(4*n+3)*Q3/((n+1)**2*(n+2)**2*(2*n-1)*(2*n+1)*(2*n+3)*T*T.subs(n,n+1))
d=(5*Q/(n+1)**4*b.subs(n,n+1)*M-b).applyfunc(s.factor)
h=(-s.Rational(4,27)*d/u).applyfunc(s.factor)
E=-3*(3*n+1)*(3*n+2)/(n+1)**2
assert (E*h.subs(n,n+1)*M-h-s.Matrix([[0,0,v]])).applyfunc(s.factor)==s.zeros(1,3)
assert h[0]==-8*n**2/81 and h[1]==0
assert all(c>0 for poly in (T,Q3) for c in s.Poly(poly.subs(n,n+1),n).all_coeffs())
print("direct nested-sum h-row identity exact")
# Independent polynomial-weight integral reduction.
x,y,w=s.symbols('x y w')
U,V=s.symbols('U V')
def simp(z):return s.cancel(z)
@lru_cache(None)
def B(k):return s.factorial(k)/s.rf(2*n,k+1)
@lru_cache(None)
def Um(k):return U if k==0 else simp(((k-1+2*n)*Um(k-1)-B(k-1))/(k-1+3*n))
@lru_cache(None)
def L(k):
    if k==0:return (s.Integer(1),s.Integer(0))
    a,b=L(k-1)
    return (simp((k-1+n)*y*a/(k-1+2*n)),simp((1+(k-1+n)*y*b)/(k-1+2*n)))
def inner(a,p):
    A=D=0
    for (k,),c in s.Poly((1-w)**a*(w-y)**p,w).terms():
        l,r=L(k);A+=c*l;D+=c*r
    return s.Poly(A,y),s.Poly(D,y)
@lru_cache(None)
def K(a,b,p,kind):
    A,D=inner(a,p)
    if kind==0:
        return simp(sum(c*2*Um(k+b)/(k+b+4*n-1) for (k,),c in A.terms())+
                    sum(c*(Um(k+b)-Um(k+b+1)) for (k,),c in D.terms()))
    return simp(sum(c*Um(k+b) for (k,),c in A.terms())+sum(c*B(k+b) for (k,),c in D.terms()))
@lru_cache(None)
def Im(a,b):
    if a==0 and b==0:return V
    if a==0:return Im(b,0)
    aa=a-1;bb=b;I=Im(aa,bb)
    r=(aa+2*n)*I-K(aa,bb,1,0)
    t=(bb+2*n)*I-K(bb,aa,1,0)
    return simp(((bb+3*n)*r-(aa+2*n)*t)/(n*(aa+bb+5*n)))
up=simp((2/(2*n+1)-1/((2*n+1)*(2*n+2))-n*(Um(2)-Um(3)))/(4*n+2))
vp=simp((n*n*(Im(2,2)-Im(3,2)-Im(2,3))-
         2*n*sum(c*K(a,b,1,0) for (a,b),c in s.Poly(y*y*(2-x)*(1-x),x,y).terms())+
         sum(c*K(a,b,1,1) for (a,b),c in s.Poly((2-x)*(1-x)*(2-y)*(1-y),x,y).terms()))/(4*n+2)**2)
for i,e in enumerate((up,vp,1)):
    assert simp(e-(M*s.Matrix([U,V,1]))[i])==0
print("independent exact rational integration reduction matches all M entries")
# OEIS source coefficients (descending order in P2 and P1).
p2=[717088749346816,14962008250398720,139665528127686656,760770273998231808,2616700630350746208,5556799141672247640,5462710847171622988,-6080171043591548610,-31771892184486994333,-54791308745183340309,-46634308960957698567,-1215620047630796049,48833460779191449763,65692918122110754573,47097079083848116511,19628106098287909191,3499276436019940446,-850259283025327524,-685802053101717288,-180089041888657440,-22603977271411200,-1104708217536000]
p1=[9113927409664,166164038596608,1357324488921088,6541981632511232,20586994844739808,44061606220301336,64302800289940820,61042725728660150,30740208891967721,-3351043407516635,-17410620603191989,-12634296322883951,-4487751704725767,-793918042456325,-54713722756179,42448206362469,50327965592874,21777752002716,4014999151560,257403484800]
poly=lambda z:s.Poly.from_list(z,n).as_expr()
P0=25*(2*n-1)**2*(2*n+1)*(4*n-1)*(4*n+1)*Q*s.prod(5*n+i for i in range(6,10))*Q3.subs(n,n+1)
P1=-15*(2*n+1)*s.prod(5*n+i for i in range(6,10))*poly(p1)
P2=-(n+2)**2*(2*n+3)*poly(p2)
P3=3*(n+2)**2*(2*n+3)*(2*n+5)**2*(3*n+7)*(3*n+8)*(4*n+9)*(4*n+11)*Q3*(n+3)**4
r=-s.prod(5*n+i for i in range(1,6))/((n+1)**2*s.prod(3*n+i for i in range(1,4)))*u.subs(n,n+1)/u
ss=E*v.subs(n,n+1)/v
r2=r.subs(n,n+1)
assert s.expand(P0+P1+P2+P3)==0
assert s.cancel(P1+(1+r)*P2+(1+r+r*r2)*P3)==0
assert s.cancel(r*P2+(r+r*r2*(1+ss))*P3)==0
print("three source recurrence coefficient identities exact")
@lru_cache(None)
def words(m,N,c):
    if sum(c)==m*N:return 1
    z=0
    for i in range(m):
        if c[i]==N:continue
        k=c[i]+1
        if i and c[i-1]<min(k+1,N):continue
        d=list(c);d[i]+=1;z+=words(m,N,tuple(d))
    return z
def evalF(e,k):return F(e.subs(n,k))
def Us(k):return (-1)**k*evalF(u,k)*F(factorial(5*k),factorial(3*k)*factorial(k)**2)
def Vs(k):return (-1)**k*evalF(v,k)*F(factorial(3*k),factorial(k)**3)
a=F(1); D=F(0)
for k in range(1,10):
    assert a==words(5,k,(0,)*5), (k,a)
    a-=F(27,4)*Us(k)*D;D+=Vs(k)
assert -F(4,27)*F(15,1)/Us(2)==Vs(1)
print("source formula exact row-word counts n=1,...,9; n=1,2 boundary verified")
