"""Exact symbolic checks for the disjoint-peak projection theorem."""
import sympy as s
p,q=s.symbols('p q')
U=(1-p*q)/(p+q)
sb=2*U/(1+U**2); cb=(U**2-1)/(1+U**2)
st=2*p/(1+p**2); ct=(1-p**2)/(1+p**2)
x,y,z=p*q,U*q,U*p
h=z*st; l=z*ct-x; A=z*sb; Y=y+z*cb
D=(1+p**2)**2*(1+q**2)-4*(p+q)**2
P=3*p**2*q**4-6*p**2*q**2-p**2-4*p*q**3+4*p*q+3*q**4+2*q**2-1
def check(a,b):
    assert s.cancel(a-b)==0
check(x+y+z,1)
check(l,p*(1-(p+q)**2-p**2*q**2)/((p+q)*(1+p**2)))
check(l*sb-h*cb,2*U*p*q*(1/(1+q**2)-1/(1+U**2)))
check((1+U**2)*(1+p**2)-4,D/(p+q)**2)
check(2*l*A*Y-h*(Y**2-A**2),2*p**2*(p*q-1)**3*P/((p+q)*(1+p**2)**2*(1+q**2)**2))
check(P+(1+q**2)*D,p*(p**3*(1+q**2)**2+p*(5*q**4-6*q**2-3)-12*q**3-4*q))
check((1+q**2)**2+5*q**4-6*q**2-3,2*(q**2-1)*(3*q**2+1))
check(y*st-x*sb,A-h)
print('8 exact rational-function identities verified')
