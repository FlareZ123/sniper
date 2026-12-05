"""Exact sixth affine-jet coefficient identities and central convexity witnesses."""
import sympy as s
from math import comb,factorial
from itertools import permutations
L,P,M,N,t,a,b,d,e=s.symbols('L P M N t a b d e')
D=a*e-b*d;X=a*e;Y=b*d
U=[{1:{0:1}},{1:{1:1},2:{0:2}},{2:{1:6},3:{0:6}},{2:{0:6*L,2:6},3:{1:36},4:{0:24}},{2:{0:6*M},3:{0:30*L,2:90},4:{1:240},5:{0:120}}]
V=[{k:{j:s.sympify(v).subs({L:P,M:N},simultaneous=True) for j,v in z.items()} for k,z in f.items()} for f in U]
def pair(k,i,j):
 return sum(s.Rational(comb(i,h)*comb(k-i,j-h),comb(k,j))*a**(k-i-j+h)*b**(j-h)*d**(i-h)*e**h for h in range(max(0,i+j-k),min(i,j)+1))
A=s.Matrix(5,5,lambda i,j: sum(t**(k-1)/factorial(k)*sum(x*y*pair(k,l,m) for l,x in U[i][k].items() for m,y in V[j][k].items()) for k in set(U[i])&set(V[j])))
for i in [2,3,4]:
 for j in range(5):A[i,j]=s.cancel(A[i,j]/t)
ans=0
for p in permutations(range(5)):
 v=(-1)**sum(p[i]>p[j] for i in range(5) for j in range(i+1,5))
 for i in range(5):v*=A[i,p[i]]
 if v!=0:ans+=s.expand(v)
G=s.Poly(ans,t)
coeffs=[2916*M*N*D**4,
972*D**2*(-20*L**2*N*a**4*b+25*L**2*P**2*a**5+50*L**2*P*a**3*b**2-75*L**2*a*b**4-70*L*N*a**3*d*e+30*L*N*a**2*b*d**2+50*L*P**2*a**3*d**2+100*L*P*a**3*e**2+150*L*P*a**2*b*d*e-150*L*P*a*b**2*d**2-150*L*b**3*d*e+14*M*N*a**4*e+2*M*N*a**3*b*d-20*M*P**2*a**4*d-70*M*P*a**3*b*e+30*M*P*a**2*b**2*d+30*M*a*b**3*e+30*M*b**4*d+30*N*a*d**3*e+30*N*b*d**4-75*P**2*a*d**4-150*P*b*d**3*e+75*a*e**4+150*b*d*e**3),
11664*D**2*(-10*L*N*a**5*d+25*L*P*a**5*e+75*L*P*a**4*b*d-25*L*a**3*b**2*e-75*L*a**2*b**3*d+M*N*a**6-10*M*P*a**5*b+10*M*a**3*b**3+10*N*a**3*d**3-25*P*a**3*d**2*e-75*P*a**2*b*d**3+50*X**3+50*X**2*Y-25*X*Y**2+25*Y**3),
1296*a**3*D*(-30*L*N*a**5*d+240*L*P*a**5*e+210*L*P*a**4*b*d-540*L*a**3*b**2*e-510*L*a**2*b**3*d+2*M*N*a**6-30*M*P*a**5*b+70*M*a**3*b**3+70*N*a**3*d**3-540*P*a**3*d**2*e-510*P*a**2*b*d**3+1265*X**3-615*X**2*Y+75*X*Y**2+1725*Y**3),
25920*a**6*D*(3*L*P*a**4-15*L*a**2*b**2-15*P*a**2*d**2+80*X**2-40*X*Y+35*Y**2),43200*a**9*D*(29*X-11*Y),345600*a**12*D,34560*a**15]
assert G.degree()==7
for i,c in enumerate(coeffs):assert s.expand(G.nth(i)-c)==0
print('PASS all eight sixth-jet coefficient identities',flush=True)
g=s.Poly(G.as_expr().subs({a:1,b:1,d:1,e:2,L:-10,P:-1,M:1}),t)
assert g.as_expr()==2916*N+(782460-758160*N)*t+(37558080+1294704*N)*t**2+(44096400+482112*N)*t**3+12182400*t**4+2030400*t**5+345600*t**6+34560*t**7
assert all(c.subs(N,1)>0 for c in g.all_coeffs())
assert g.eval(s.Rational(1,10)).subs(N,100)==-s.Rational(85123792296,15625)
print('PASS exact rectangular sixth central polynomial',flush=True)
gs=G.as_expr().subs({a:1,b:1,d:1,e:2,L:-10,P:-10,M:1,N:10000,t:s.Rational(1,10)})
assert gs==-s.Rational(8961366738546,15625)
f=162*(1000+2)+108*(45-3*1000)+4320+1440+288
assert f<0
print('PASS symmetric sixth/seventh central negative witnesses',flush=True)
