from math import comb
import sympy as S
a,b,c,d,y=S.symbols("a b c d y")
weights=[a,b,c,d]
dp={0:S.Integer(1)}
s=[dp[0]]
for length in range(1,9):
    q={}
    for h,v in dp.items():
        if h<4: q[h+1]=q.get(h+1,0)+v
        if h: q[h-1]=q.get(h-1,0)+v*weights[h-1]
    dp=q
    if length%2==0: s.append(S.expand(dp[0]))
m=[S.Integer(1)]
for n in range(1,6):
    m.append(S.expand(y*sum(comb(n-1,k)*s[k]*m[n-1-k] for k in range(n))))
det=S.expand(S.det(S.Matrix(3,3,lambda i,j:m[i+j+1])))
rhs=a**2*y**3*(4*a*a*b*y+4*a*b*b*y-4*a*b*c*y+6*a*b*y*y+2*a*y**3+b*b*c*d+b*b*c*y+b*c*c*y+b*c*d*y+b*c*y*y)
assert S.expand(det-rhs)==0
assert S.Poly(det,a,b,c,d,y).coeff_monomial(a**3*b*c*y**4)==-4
print(S.factor(det))
print("Verified negative coefficient: -4")
