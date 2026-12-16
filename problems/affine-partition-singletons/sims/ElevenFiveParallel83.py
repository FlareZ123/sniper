# Symbolic checks of the explicit identities, not a profile census.
import sympy as S
from math import comb
p=11
b,f,g,t,X,Y=S.symbols('b f g t X Y')
c=b-6*b*b; d=b*(1-c)
P=t**5+b*t**4+c*t**3+d*t*t+f*t+g
Q=(b-6)*(1-t**10)-b*(1-sum(t**j for j in range(11)))
def red(expr,variables=(b,f,g)):
    out=[0]*11
    for (j,),v in S.Poly(S.expand(expr),t).terms():
        out[0 if j==0 else (j-1)%10+1]+=v
    return [S.Poly(v,*variables,modulus=p).as_expr() for v in out]
def zero(expr):
    return S.Poly(S.expand(expr),b,f,g,modulus=p).is_zero
E=red(P**3-3*P*Q)
assert zero(E[8]-E[9]+3*b*b*(b-3)*(b+2)*(b+3)*(b+5)**2)
T={
0:((0,0,-4*g),{g:0},-5,None),
3:((-2*f-2*g-2,-2*f-2*g-2,-2*f-4*g+2),{f:8,g:2},0,0),
6:((-4*f-4*g+5,)*3,{g:4-f},-5,None),
8:((2*f+2*g+3,2*f+2*g+3,2*f-4*g-2),{f:3,g:1},0,-1),
9:((5*f+5*g-4,5*f+5*g-4,5*f-4*g),{f:5,g:9},0,1)}
R4=red(P**4-4*P*P*Q+2*Q*Q)
R5=red(P**5-5*P**3*Q+5*P*Q*Q)
for B,(row,sub,r4,r5) in T.items():
    assert all(zero(E[k].subs(b,B)-v) for k,v in zip(range(8,11),row))
    assert zero(R4[10].subs(b,B).subs(sub)-r4)
    if r5 is not None:assert zero(R5[10].subs(b,B).subs(sub)-r5)
    if B==3:assert zero(R4[9].subs(b,B).subs(sub))
P0=P.subs({b:3,f:8,g:2})
mu=[(i,int(P0.subs(t,i))%p,1) for i in range(2,11)]+[(0,3,1),(0,10,1),(0,0,-1),(1,1,1),(1,8,1),(1,0,-1)]
assert all(sum(w*pow(i,a,p)*pow(z,j,p) for i,z,w in mu)%p==0 for a in range(6) for j in range(6-a))
m=[sum(w*pow(i,6-j,p)*pow(z,j,p) for i,z,w in mu)%p for j in range(7)]
assert m==[0,10,6,2,1,10,0]
F=sum(comb(6,j)*m[j]*X**(6-j)*Y**j for j in range(7))
assert S.Poly(F-5*X*Y*(X-5*Y)*(X-3*Y)*(X+Y)*(X+3*Y),X,Y,modulus=p).is_zero
# Coincident equal-height obstruction.
Pc=t**5+f*t+g; Qc=5*(1-t**10); Uc=6*g*(1-t**10)
assert zero(red(Pc**3-3*Pc*Qc+3*Uc)[10])
assert zero(red(Pc**4-4*Pc**2*Qc+2*Qc**2+4*Pc*Uc)[10]-(6+2*g*g))
assert 8 not in {i*i%p for i in range(p)}
print("PASS: explicit coefficient identities, prototype moments, binary sextic")
