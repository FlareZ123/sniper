import sympy as S
x=S.symbols('x')
def poly(n,s,w):
    p=[S.Integer(1)]
    for i in range(1,n+1):
        q=(x+s*(1-w)+(1+w)*(i-1))*p[-1]
        if i>1:q-=w*(i-1)*(x+i-2)*p[-2]
        p.append(S.Poly(q,x).as_expr().expand())
    return p[-1]
for n in range(1,11):
  for s in [S.Rational(1,10),S.Rational(1,2),S.Rational(9,10)]:
    for w in [S.Rational(1,10),S.Rational(1,2),S.Rational(9,10)]:
      p=poly(n,s,w)
      for k in range(n):
        assert p.subs(x,-k)*(-1)**k>0
        assert p.subs(x,-k-s)*(-1)**(k+1)>0
print('90 rational parameter/degree cases, 990 exact endpoint signs passed')
