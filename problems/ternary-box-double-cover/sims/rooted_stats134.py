"""Illustrative high-precision evaluation of exact analytic moment formulas.
Uses mpmath; numerical values are not premises of the joint CLT.
"""
import mpmath as mp
mp.mp.dps=60

def Phi(x,R,s=0,t=0,v=0):
 u=1+R
 return 3*x*u**2*mp.exp(s)+(36*x**3*u**5+648*x**4*u**7/(1-6*x*u**2))*mp.exp(t)+27*x**4*u**8*mp.exp(v)

def phiR(x,R,s=0,t=0,v=0):return mp.diff(lambda z:Phi(x,z,s,t,v),R)

def crit(s=0,t=0,v=0):
 return mp.findroot(lambda x,r:(Phi(x,r,s,t,v)-r,phiR(x,r,s,t,v)-1),(mp.mpf('.04875'),mp.mpf('.37209')))
rho,tau=crit(); print('rho',mp.nstr(rho,40),'tau',mp.nstr(tau,40)); U=1+tau
# Expanded terms; k conditional on seed has Bin(p-1,tau/U).
# weights sum to 1 after dividing Phi by tau.
terms=[(1,3,3,0),(3,6,36,1),(4,9,27,2)]+[(m,2*m,mp.mpf(6)**m/2,1) for m in range(4,401)]
w=[(a*rho**m*U**(p-1)/tau,m,p,j) for m,p,a,j in terms]
pchild=tau/U
M=mp.fsum(q*m for q,m,p,j in w)
mu=mp.matrix([mp.fsum(q for q,m,p,j in w if j==i)/M for i in range(3)])
D=mp.fsum(q*((p-1)*pchild*(1-pchild)+((p-1)*pchild-1)**2) for q,m,p,j in w)
# E[(K-1)(indicator_i-m*mu_i)]
C=mp.matrix([mp.fsum(q*((p-1)*pchild-1)*((j==i)-mu[i]*m) for q,m,p,j in w) for i in range(3)])
S=mp.matrix(3,3)
for i in range(3):
 for l in range(3):
  S[i,l]=(mp.fsum(q*((j==i)-mu[i]*m)*((j==l)-mu[l]*m) for q,m,p,j in w)-C[i]*C[l]/D)/M
print('total weight',mp.nstr(mp.fsum(q for q,*_ in w),30),'E k',mp.nstr(mp.fsum(q*(p-1)*pchild for q,m,p,j in w),30))
print('mu',*[mp.nstr(z,24) for z in mu]);print('covariance')
for i in range(3): print(*[mp.nstr(S[i,j],20) for j in range(3)])
print('cov eigs',mp.eigsy(S,eigvals_only=True))
c=mp.matrix([-1,-2,-1]); print('size mu',mp.nstr(2+(c.T*mu)[0],24));print('size var',mp.nstr((c.T*S*c)[0],24));print('size simplex covariance',mp.nstr((c.T*S)[2],24))
# mpmath repeated implicit differentiation numerical crosscheck
for i in range(3):
 a=[0]*3
 def f(z):
  arg=a.copy();arg[i]=z
  return -mp.log(crit(*arg)[0])
 eps=mp.mpf('1e-10');print('crosscheck',i,mp.nstr((f(eps)-f(-eps))/(2*eps),20),mp.nstr((f(eps)+f(-eps)-2*f(0))/eps**2,20))
