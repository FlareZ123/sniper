"""Exact replay of rational kernel identities, critical resultant, ODE and counts.
Python 3 + SymPy. All arithmetic is exact; no guessing or numerical premises."""
import sympy as s
from collections import Counter

t,x,y,z,U=s.symbols('t x y z U'); a=1-t; d=t*t-3*t+1
K=(y-x)*(a*(1-a*x)+t*t*x*y)-t*x*y*(1-x)
X=y/(x*(a+t*y)); r=(a+t*y)*(y-x)/(y*(1-x)); b=(y-x)/x
R=a*x*x-x/t+1/(a*(x-1)**2)-d/(t*a*(x-1))
L=a*x*x+1/(1-a*x)+1/(a*(x-1)**2)-x*(-t*t+t+1)/t-(t*t-3*t+2)/t-d/(t*a*(x-1))-(t*t-t+1)/(t*t*x)+a/(t*t*x*x)
J=-R+a/t+L
for v in [K.subs(x,X),((1-a*x)*r).subs(x,X)-(1-a*x)*r,((1-a*x)*b-R).subs(x,X)-((1-a*x)*b-R),L.subs(x,X)-L]:
    n=s.fraction(s.cancel(v))[0]; assert s.rem(n,K,x)==0
assert s.cancel(R.subs(x,0)-a/t)==0
assert s.cancel(s.diff(R,x).subs(x,0)-t/a)==0
assert s.cancel(R.subs(x,1/a)-a/t)==0
assert s.cancel(J).subs(x,1).cancel()==0
assert s.cancel(s.diff(J,x)).subs(x,1).cancel()==t
print('kernel and cancellation identities PASS',flush=True)
# exact Puiseux leading terms used for the two implicit critical series
u,w=s.symbols('u w'); xx=1/(1-u*u)+u**3*w
for f,expected in [(-R+a/t,w),(2*(-R+a/t)+L,(w*w-1)/w),(L,-(w*w+1)/w)]:
    n,q=s.fraction(s.cancel(f.subs({t:u*u,x:xx}))); pn=s.Poly(n,u).terms()[-1];pq=s.Poly(q,u).terms()[-1]
    assert pn[0][0]-pq[0][0]==-3 and s.cancel(pn[1]/pq[1]-expected)==0
print('critical Puiseux leading terms PASS',flush=True)
C=4*t**5*a*a*z**3+t**3*(11*t**5-49*t**4+83*t**3-63*t*t+17*t+1)*z*z+(10*t**9-50*t**8+64*t**7-38*t**6-2*t**5+16*t**4+16*t**3-16*t*t)*z+3*t**10-13*t**9+13*t**8+9*t**7+32*t**6+20*t**5-92*t**4-76*t**3+184*t*t-72*t-4
p,q=s.fraction(s.cancel(L)); dp=s.fraction(s.cancel(s.diff(L,x)))[0]
F=s.QQ.frac_field(t); cp=s.Poly(C,z,domain=F).monic()
fac=s.factor_list(dp,x)[1]; assert sum(s.degree(f,x)*m for f,m in fac)==9
for f,m in fac:
    assert s.degree(f,x)==3 and m==1
    assert s.Poly(s.resultant(f,p-z*q,x),z,domain=F).monic()==cp
print('critical resultant PASS',flush=True)
S=s.cancel(-s.Poly(C,z).nth(2)/s.Poly(C,z).nth(3))
P=s.cancel(-2*C.subs(z,S-2*t*(U-1))/(t*t)); assert s.Poly(P,t,U).coeff_monomial(U)==1
Y=12*t**3*U-(t**4+26*t**3-45*t*t+18*t+1)/(t-1)
Q=4*(t-1)**3*Y**3-3*(t-1)*(t*t-t+1)*(t**6-235*t**5+1430*t**4-1695*t**3+270*t*t+229*t+1)*Y+t**12+510*t**11-14631*t**10+80090*t**9-218058*t**8+316290*t**7-253239*t**6+131562*t**5-70998*t**4+37950*t**3-8955*t*t-522*t+1
assert s.cancel(Q-108*t**3*(t-1)*P)==0
n=s.symbols('n'); rr=[2*n*n+n,6*n*n+45*n+60,-34*n*n-263*n-480,44*n*n+421*n+984,-20*n*n-235*n-684,2*n*n+31*n+120]; init=[1,1,2,5,15]
coeff=[0,0,0];rhs=0
for j,rj in enumerate(rr):
    pol=s.Poly(rj.subs(n,n-j),n)
    for i in range(3): coeff[i]+=t**(5-j)*pol.nth(i)
    rhs+=t**(5-j)*sum(rj.subs(n,m-j)*init[m]*t**m for m in range(j))
pp=s.Poly(P,U,domain=F)
def mod(v):return s.rem(s.Poly(v,U,domain=F),pp)
D=mod(mod(-s.diff(P,t))*s.invert(mod(s.diff(P,U)),pp)).as_expr()
D2=mod(s.diff(D,t)+s.diff(D,U)*D).as_expr()
assert mod(coeff[2]*t*t*D2+(coeff[2]+coeff[1])*t*D+coeff[0]*U-rhs).is_zero
print('source cubic (sign correction) and exact recurrence PASS',flush=True)
# literal avoidance, independently compared to compressed generating tree
words=[(0,)]; states=Counter({(0,1,True):1}); seq=[1,1]
for length in range(1,41):
    nex=Counter()
    for (k,b,M),c in states.items():
        for j in range(1,k+1): nex[j,b,False]+=c
        nex[k,b+(not M),True]+=c
        for j in range(1,b+1): nex[k+j,b+1-j,True]+=c
    states=nex; seq.append(sum(states.values()))
    if length<9:
        words=[w+(v,) for w in words for v in range(2+sum(i<j for i,j in zip(w,w[1:]))) if not any(w[i]>v>w[j] for i in range(len(w)) for j in range(i+1,len(w)))]
        assert len(words)==seq[-1]
assert seq[:5]==init
for i in range(len(seq)-5):assert sum(p.subs(n,i)*seq[i+j] for j,p in enumerate(rr))==0
print('literal n<=9 and compressed n<=41 PASS:',seq[:17])
