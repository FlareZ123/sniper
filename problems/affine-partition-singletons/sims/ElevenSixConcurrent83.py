# Symbolic checks of the reciprocal-wing coefficient identities.
import sympy as S
p=11
b,f,g,r=S.symbols('b f g r')
c=b-6*b*b;d=b*(1-c)
P=r**5+b*r**4+c*r**3+d*r*r+f*r+g
Q=b*sum(r**j for j in range(10))
def red(expr):
    out=[0]*10
    for (j,),v in S.Poly(S.expand(expr),r).terms():out[j%10]+=v
    return [S.Poly(v,b,f,g,modulus=p).as_expr() for v in out]
def zero(x):return S.Poly(S.expand(x),b,f,g,modulus=p).is_zero
R2=red(P*P-2*Q);R3=red(P**3-3*P*Q);R4=red(P**4-4*P*P*Q+2*Q*Q)
assert all(zero(R2[j]) for j in (7,8,9))
assert zero(R3[8]-R3[9]+3*b*b*(b-3)*(b+2)*(b+3)*(b+5)**2)
table={
    0:(0,{},0,f,0),
    3:(-2*f-2*g-2,{g:10-f},0,f,4),
    6:(-4*f-4*g+5,{g:4-f},-5,None,None),
    8:(2*f+2*g+3,{g:4-f},0,f-1,-4),
    9:(5*f+5*g-4,{g:3-f},0,f+8,-4)}
for B,(E9,sub,E4,k,C) in table.items():
    assert zero(R3[9].subs(b,B)-E9)
    assert zero(R4[9].subs(b,B).subs(sub)-E4)
    if k is not None:
        assert zero(R2[6].subs(b,B).subs(sub)-2*k)
        assert zero(R3[7].subs(b,B).subs(sub)-(3*k*k+C))
print("PASS: reciprocal-wing leading signature identities")
