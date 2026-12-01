#!/usr/bin/env python3
"""Exact coefficient and rational-root certificate for cubic auxiliary exclusion."""
import sympy as S
x,t,a,b,c,k,d,e,f,g,L,M=S.symbols('x t a b c k d e f g L M')
P=1+a*x+b*x*x+c*x**3
Q=1+d*x+e*x*x+f*x**3+g*x**4
expr=S.series(P**16*Q+k*x*x*P**14*Q**2,x,0,4).removeO().expand()
sol={}
for i,v in enumerate([d,e,f],1):
    sol[v]=S.factor(S.solve(expr.coeff(x,i).subs(sol),v)[0])
assert sol[d]==-16*a
assert S.expand(sol[e]-(136*a*a-16*b-k))==0
assert S.expand(sol[f]+2*(408*a**3-136*a*b-17*a*k+8*c))==0
E1=561*b*b+578*b*c-1632*b-15*c*c-1632*c
assert S.cancel((sol[f]-2*b*g/c).subs({a:1,g:-8*c*c/(c+b),k:(c+b)/4})-E1/(2*(b+c)))==0
Z=c+b*t+t*t+t**3
F=S.expand((Z*Z+M*t*t)*(t*t+2*t+L)).subs(L,-c/b).expand()
M0=3*b*b+b*c-2*c
assert S.cancel(F.coeff(t,2).subs(M,M0))==0
E2=4*b**3+2*b*b*c-b*c-c*c
assert S.cancel(F.coeff(t,3).subs(M,M0)-2*E2/b)==0
R=9825*b**3-213520*b*b+1001640*b-1318656
assert S.expand(S.resultant(E1,E2,c)-4*b**3*R)==0
assert [int(a)%7 for a in S.Poly(R,b).all_coeffs()]==[4,1,3,4]
assert all(int(R.subs(b,i))%7 for i in range(7))
print('PASS: cubic auxiliary local/infinity coefficients, exact resultant and no roots mod 7')
