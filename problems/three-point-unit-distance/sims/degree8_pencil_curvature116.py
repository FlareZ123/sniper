import sympy as S
R=S.Rational
r=R(1,3); a=R(3,5); c=R(4,5); d=S.sqrt(R(1,4)-r*r)
f,t=S.symbols('f t',real=True)
cf,sf=S.cos(f),S.sin(f); ct,st=S.cos(t),S.sin(t)
A=r+cf/2; X=S.Matrix([A*ct,A*st,sf/2])
gr=a*X[0]+c*X[2]; gi=X[1]+r*c
BRe=r*(cf*gr+sf*gi); BIm=r*(cf*gi-sf*gr+c/2)
C=gr**2+gi**2-R(1,4)
def ev(x):
    return S.simplify(x.subs({S.sin(t):-c,S.cos(t):a,f:S.pi/2}).expand(trig=True))
v=-ev(S.diff(BRe,f))/ev(S.diff(BRe,t))
acc=-ev(S.diff(BRe,f,2)+2*v*S.diff(BRe,f,t)+v*v*S.diff(BRe,t,2))/ev(S.diff(BRe,t))
Xp=ev(X.diff(f)+v*X.diff(t))
Xpp=ev(X.diff(f,2)+2*v*X.diff(f,t)+v*v*X.diff(t,2)+acc*X.diff(t))
assert v==R(3,5) and acc==R(12,25)
assert Xp==S.Matrix([-R(7,50),R(13,25),0])
assert Xpp==S.Matrix([-R(53,125),-R(21,125),-R(1,2)])
k2=S.simplify(Xp.cross(Xpp).dot(Xp.cross(Xpp))/Xp.dot(Xp)**3)
assert k2==R(132036,24389) and k2!=4
assert ev(BRe)==0 and ev(BIm)==-R(1,25) and ev(C)==R(51,2500)
Y=ev(-2*BIm/C); assert Y==R(200,51)
J=S.det(S.Matrix([[ev(S.diff(2*BRe/C,f)),ev(S.diff(2*BRe/C,t))],[ev(S.diff(-2*BIm/C,f)),ev(S.diff(-2*BIm/C,t))]]))
assert S.simplify(J)==-R(4060000,44217)
s,u=S.symbols('s u',real=True); avec=S.Matrix([a,0,c]); bvec=S.Matrix([0,1,0]); ez=S.Matrix([0,0,1])
m=-(s*avec-u*bvec)/2; vvec=r*ez+(u*avec+s*bvec)/2
q2=vvec.dot(vvec); alpha=S.sqrt((R(1,4)-q2)/q2)
zero={s:0,u:0}
def D(v,w):
    return S.simplify(w.dot(w)-1+v.dot(w)**2/(v.dot(v)*w.dot(w)))
for sign in [1,-1]:
    P=m+sign*alpha*vvec
    at=lambda Z: S.simplify(Z.subs(zero))
    p=at(P); ps=at(P.diff(s)); pu=at(P.diff(u)); pss=at(P.diff(s,2))-2/Y*pu
    assert ps==S.Matrix([-R(3,10),sign*S.sqrt(5)/4,-R(2,5)])
    assert pss==S.Matrix([-sign*153*S.sqrt(5)/2000,-R(51,200),-sign*2967*S.sqrt(5)/5000])
    assert S.simplify(ps.cross(pu).dot(ps.cross(pu)))==R(137781,800000)
    kk=S.simplify(ps.cross(pss).dot(ps.cross(pss))/ps.dot(ps)**3)
    assert kk==R(9330089,1953125) and kk!=4
    assert D(ps,-2*p)==-R(4,25)
    assert D(ps,ev(X)-p)==(51+sign*17*S.sqrt(5))/1250
    assert D(Xp,p-ev(X))==-R(2,29)-sign*2*S.sqrt(5)/87
    assert D(ps,ev(X)-p)!=0 and D(Xp,p-ev(X))!=0
print("Exact Jacobian, two curvature values, endpoint immersion, and all chord nondegeneracies: PASS")
