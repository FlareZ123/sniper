import sympy as s
t=s.symbols('t')
order=7
tr=lambda z:s.series(z,t,0,order).removeO().expand()
a=s.Integer(1)
R=tr((1+t)/(1-t))
for j in range(1,order):
 c=s.symbols('c')
 aj=a+c*t**j
 A=tr(s.sqrt(tr(aj*R)))
 L=tr(s.sqrt(tr((aj+1)*R/2)))
 Q=tr(s.sqrt((aj+1)/2))
 eq=tr((1-t)*(L+1)-(1-3*t)*A-(1+t)*Q)
 a+=s.solve(eq.coeff(t,j),c)[0]*t**j
 print(j,a,flush=True)
A=tr(s.sqrt(tr(a*R)));L=tr(s.sqrt(tr((a+1)*R/2)));Q=tr(s.sqrt((a+1)/2))
ratio=tr(2*tr((1-t)*(L+1)/((1-t)*A+1+t))**2)
print('a:',a,'A:',A,'L:',L,'Q:',Q,'ratio:',ratio,sep='\n')
