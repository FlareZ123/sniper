import sympy as s
x,y,z,a,b,c=s.symbols('x y z a b c')
h=(a+b+c)/3
k=(b*b+c*c-a*a)/(2*b*c)
assert s.factor(h*((2*h-c)*k-(c-h)) - h*(a+b-c)*(a+b+c)*(c+2*b-2*a)/(6*b*c))==0
st=h-a
A1=c*(1-st/a); A2=b*st/a; B2=2*h-c-st; C1=c-h+st
D=A1*C1-(A2-B2)*B2+k*((A2-B2)*C1-A1*B2)
p=s.cancel(18*a*b*c/(a+b+c)*D).subs({a:2*x+y+z,b:3*x+y+z,c:3*x+2*y+z}, simultaneous=True).expand()
q=32*x**3*y+4*x**3*z+64*x*x*y*y+2*x*x*y*z+24*x*x*z*z+40*x*y**3+12*x*y*y*z+3*x*y*z*z+17*x*z**3+8*y**4+6*y**3*z-3*y*y*z*z+4*y*z**3+3*z**4
assert s.expand(p-q)==0
assert s.expand(2*(8*y**4-3*y*y*z*z+3*z**4)-(3*(y*y-z*z)**2+13*y**4+3*z**4))==0
print('A119 exact symbolic endpoint and short-perimeter identities PASS')
