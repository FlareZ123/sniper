import sympy as s
from itertools import combinations
x,y,t=s.symbols('x y t')
P=6*(x**3-x)*(y**3-y)+5*x**2*y**2-12*(x**2+y**2)+21*x*y-9
A=-x*(x*x-1)*(4*x*x+3)*(x*x-3*x+3)*(x*x+3*x+3)
B=(x*x+6)**2*(2*x*x-3)**2*(6*x*x+1)
assert s.degree(A)==9 and s.degree(B)==10 and s.gcd(A,B)==1
R,rem=s.div(s.expand(A*B.subs(x,y)-B*A.subs(x,y)),s.expand((x-y)*P),x,y)
assert rem==0
print('quotient independently computed:',R)
move=s.Poly(s.expand(x**3*y**3*P.subs({x:2+1/x,y:2+1/y},simultaneous=True)),x,y)
assert move.degree(x)==move.degree(y)==3
assert s.expand(move.as_expr().subs(x,0)-6*(y+1)*(2*y+1)*(3*y+1))==0
print('moved row x=0:',s.factor(move.as_expr().subs(x,0)))
# Avoid floating point. Evaluate homogenized P at finite algebraic points and infinity.
r=s.sqrt(3)*s.I
points=[(1,0),(0,1),(1,1),(-1,1),(r,2),(-r,2),(3+r,2),(3-r,2),(-3-r,2),(-3+r,2)]
pairs=[(1,2),(3,4),(3,5),(4,5),(1,5),(2,5),(2,4),(1,4),(1,3),(2,3)]
poly=s.Poly(P,x,y)
def hom_eval(p,q):
    a,b=p;c,d=q
    return s.expand(sum(v*a**i*b**(3-i)*c**j*d**(3-j) for (i,j),v in poly.terms()))
for i,j in combinations(range(10),2):
    a,b=points[i];c,d=points[j]
    assert s.expand(a*d-b*c)!=0
for p,g in zip(points,pairs):
    a,b=p
    assert s.expand(sum(v*a**i*b**(10-i) for (i,),v in s.Poly(A,x).terms()))==0
    assert s.expand(sum(v*a**i*b**(10-i) for (i,),v in s.Poly(B,x).terms()))!=0
    assert s.expand(a-2*b)!=0
    for q,h in zip(points,pairs):
        assert (hom_eval(p,q)==0)==(not set(g)&set(h))
print('All 100 projective row evaluations, distinct labels, moved finite, A/B fiber: PASS')
print('finite-value discriminant:',s.factor(s.discriminant(A-t*B,x)))
