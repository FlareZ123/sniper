import sympy as sp
z,u,v,x=sp.symbols('z u v x')
F=u*z/2+z**2/(4*(1-z*v)); G=1/(1-F)
Du=lambda a:u*sp.diff(a,u)
Dv=lambda a:v*sp.diff(a,v)
H=sp.factor((Du(Dv(Dv(G)))+5*Du(Dv(G))+2*Du(G)-Dv(Dv(G))-Dv(G)+2*G).subs({u:1,v:1}))
t=z/(1-z)**2
I=sp.factor(z**2/(1-z)**4*(1/(1-t)+2*z*t/(1-t)**2+z**2*t*(1+t)/(1-t)**3))
K=sp.factor(H.subs(z,x/2)-8*I.subs(z,x/4))
print('H=',H)
print('I=',I)
print('K=',K)
print('K apart=',sp.apart(K,x))
a=6-2*sp.sqrt(5)
# Taylor coefficients at pole after removing its order 4.
# Factor over quadratic field, cancel (1-x/a)^4 before evaluating.
R=sp.cancel(K*(1-x/a)**4,extension=sp.sqrt(5))
c=[]
for j in range(4):
 c.append(sp.simplify(sp.radsimp(((-a)**j/sp.factorial(j))*sp.diff(R,x,j).subs(x,a))))
print('pole coefficients order4..1',c)
n=sp.symbols('n'); P=sp.expand(sum(c[j]*sp.prod(n+i for i in range(1,4-j))/sp.factorial(3-j) for j in range(4)))
print('P(n)=',sp.collect(sp.simplify(P),n))
print('coeffs=',[sp.simplify(P.coeff(n,i)) for i in range(4)])
print('numerical=',[sp.N(P.coeff(n,i),15) for i in range(4)])
