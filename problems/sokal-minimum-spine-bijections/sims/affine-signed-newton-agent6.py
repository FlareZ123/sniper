"""Symbolic replay for the signed formal Newton obstruction (Agent 6).
Requires SymPy; no numerical approximations or parameter sampling.
"""
import sympy as s

a,b,d,e,h,c,t=s.symbols('a b d e h c t')
P=[s.Poly(1,t)]
nodes=[s.S(1),b,d,e,h]
for u in nodes:
    P.append(P[-1]*s.Poly(t-u,t))
Q=[]
for i in range(len(nodes)):
    p=s.Poly(sum((k+c)*v*t**(k-1) for (k,),v in P[i].terms() if k),t)
    q=[s.S(0)]*6;q[i]=nodes[i];q[i+1]=s.S(1)
    for j in range(i-1,-1,-1):
        v=p.nth(j);p-=v*P[j]
        for k in range(j+2):
            q[k]=s.expand(q[k]+a*v*Q[j][k])
    assert p.is_zero
    Q.append(q)
Q=s.Matrix(Q)
def minor(I,J):return s.expand(Q.extract(I,J).det())
def coeff(f,k):return s.Poly(f,a).nth(k)
def eq(u,v):assert s.expand(u-v)==0,(u,v)
A=1-b-d+(c+1)*b*d;B=1+b+d
for u,v in [(coeff(Q[2,0],1),1-(c+1)*b),(coeff(Q[3,0],1),A),
            (minor([1,2],[0,1]),a*b*((c+1)*b-1)),
            (coeff(minor([1,2],[0,2]),1),(c+1)*(b+d)-1),
            (coeff(minor([2,3],[0,2]),1),-d*A),
            (coeff(minor([2,3],[0,3]),1),e*(1-(c+1)*b)-A)]:eq(u,v)
for u,v in [(coeff(Q[3,2],1),B),(coeff(Q[4,0],1),(1-e)*A-c*b*d),
            (coeff(Q[4,2],1),1+b*b+d*d-e*B)]:eq(u,v)
D=minor([3,4],[0,2]);K=A*(b*b-b+d*d-d)+c*b*d*B
for u,v in [(coeff(D,0),0),(coeff(D,1),0),(coeff(D,2),K),
            (D.subs({b:0,d:1}),-2*a**3*c*(c+1))]:eq(u,v)
beta,gamma,eta,theta=s.symbols('beta gamma eta theta')
sub={b:beta*a+eta*a*a,d:1+gamma*a+theta*a*a}
eq(coeff(minor([1,2],[0,1]).subs(sub).expand(),2),-beta)
eq(coeff(D.subs(sub).expand(),3),2*c*(beta-c-1))
print('PASS: 15 symbolic identities, including arbitrary signed first-order root coefficients')
