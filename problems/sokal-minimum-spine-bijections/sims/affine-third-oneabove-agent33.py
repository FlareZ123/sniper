import sympy as S
s,k,t,c,a,z,u,v,h=S.symbols('s k t c a z u v h');L=a+z
C=(6*a**4+16*a**3*z+15*a**2*z**2+8*a*z**3+2*z**4)/12
R1=s*a*((2*s-4)*a+(s-3)*z)/(2*L)+s*(s-1)*(s-2)*C/L**3+s*c*a+L*s*c*(s/2-1)+L*s*c**2/2+s*(s-1)*c*a**2/(2*L)
N=k*(t+k-1);M=2*k+t-2;U=(2*N+k+M+1)*a+(N+k)*z
P=S.cancel(L**3*(R1+k*z-(2*s-1)*U))
count=0
for d in (-2,-1,0,1,2,3,4):
 cc=2*k+t if d<=3 else s-3
 ss=2*k+t+d if d<=3 else 2*k+t+4+h
 subcases=[(2+u,v),(1,2+v)] if d==-2 else [(2+u,v),(1,1+v)] if d==-1 else [(1+u,v)]
 for kk,tt in subcases:
  q=S.Poly(S.expand(P.subs(c,cc).subs(s,ss).subs({k:kk,t:tt})),a,z,u,v,h)
  assert all(co>=0 for co in q.coeffs()),(d,kk,tt)
  count+=len(q.terms());print(d,kk,tt,len(q.terms()))
print('Total coefficients:',count)
