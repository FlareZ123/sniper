"""Exact endpoint replay for Agent 33's noncollinear three-mode theorem.
Requires Python 3 and SymPy. All algebra is rational or Gaussian-rational.
The analytic endpoint reduction and exclusion logic are in the manuscript.
"""
import itertools
import sympy as S
I=S.I
t=S.Symbol('t', real=True, positive=True)
L,U=S.symbols('L U',real=True)
E=1+t*t/2+L*t**4/8+U*t**6
D=[S.diff(E,t,2),S.diff(E,t)/t,E-t*S.diff(E,t)]
d,e,g,h,fP,fM,fQ=S.symbols('d e g h fP fM fQ',real=True)
r,G,x,y=S.symbols('r G x y',real=True)

def H(k,l,f):
    return S.Matrix([[S.diff(f,t,2),I*k*(S.diff(f,t)/t-f/t**2),I*l*S.diff(f,t)],
        [I*k*(S.diff(f,t)/t-f/t**2),S.diff(f,t)/t-k*k*f/t**2,-k*l*f/t],
        [I*l*S.diff(f,t),-k*l*f/t,(1-l*l)*f-t*S.diff(f,t)]])
def raw(P,Q,n):
    expr=sum(D[k]*(P[i,i]*Q[j,j]+P[j,j]*Q[i,i]-2*P[i,j]*Q[i,j])
             for i,j,k in [(0,1,2),(0,2,1),(1,2,0)])
    return S.factor(S.expand(expr).coeff(t,n))
def eq(a,b):
    assert S.cancel(S.expand(a-b)) == 0, (a,b)
def linear(a,v):
    slope=S.diff(a,v)
    assert not slope.has(v) and slope!=0
    return S.factor(-a.subs(v,0)/slope)
def low(d,j): return 40*d*d-24*j*j*d-j*j

def matrix(k,l,s,cs): return H(k,l,t**s*sum(c*t**(2*i) for i,c in enumerate(cs)))
def bar(k,l,s,cs): return matrix(-k,-l,s,cs) # conjugate symbols separately when necessary

def const_coeff(P,Pb,Q,Qb,M,Mb,gamma,amp,n):
    # Normalize constant raw Hermitian sum by det(A).
    v0=gamma*gamma*raw(P,Pb,0)+raw(Q,Qb,0)+amp*raw(M,Mb,0)
    return gamma*gamma*raw(P,Pb,n)+raw(Q,Qb,n)+amp*raw(M,Mb,n)-v0*S.expand(S.prod(D)).coeff(t,n)

base=[(3,1),(2,-2),(4,-2),(5,-3),(1,-1),(3,-1),(5,-1),(7,-1),(2,0),(4,0)]
pairs={(s*a,s*b) for p in base for a,b in (p,p[::-1]) for s in (-1,1)}
def canon(p,q):
    out=[]
    for sw,a,b in itertools.product((False,True),(-1,1),(-1,1)):
        def tr(v):
            v=v[::-1] if sw else v
            return a*v[0],b*v[1]
        out.append(tuple(sorted((tr(p),tr(q)))))
    return min(out)
cases=set()
for (a,b),(A,B) in itertools.product(pairs,repeat=2):
    p,q=(a,A),(b,B);m=((a+b)//2,(A+B)//2)
    if a*B==b*A or any(sum(v)%2!=1 for v in (p,q,m)): continue
    if any(sum(map(abs,v))==1 for v in (p,q)): continue
    cases.add(canon(p,q))
assert sorted(cases)==[((-7,-2),(1,2)),((-7,0),(1,-4)),((-5,-4),(1,2)),((-5,-4),(3,0)),
    ((-5,-2),(1,4)),((-5,-2),(3,2)),((-5,0),(1,-2)),((-5,0),(3,-4)),
    ((-4,-3),(2,-1)),((-4,-1),(0,3)),((-4,-1),(2,-3)),((-4,-1),(2,1)),
    ((-3,-2),(1,2)),((-3,0),(-1,-2))]
assert [low(0,2),low(2,4),low(2,2)]==[-4,-624,-36]
print('14 orbit representatives and elementary exclusions OK')

# Same-sign axis (3,1), midpoint degree 2.
for A,B,C,target in [(4,-2,1,(S.Rational(43,20),S.Rational(22,15),S.Rational(23,3))),
                      (0,2,1,(S.Rational(15,92),S.Rational(2,69),-S.Rational(5,69))),
                      (-2,4,1,(S.Rational(33,56),S.Rational(5,14),-S.Rational(53,14)))]:
    P=matrix(3,A,3,[1,e,fP]);Pb=bar(3,A,3,[1,e,fP])
    Q=matrix(1,B,1,[1,d,g]);Qb=bar(1,B,1,[1,d,g])
    M=matrix(2,C,2,[1,h,fM]);Mb=bar(2,C,2,[1,h,fM])
    dv=-S.Rational(A*B,4);lv=16*dv**2/B**2-4*dv;gv=-S.Rational(B*B,12)
    sub={d:dv,L:lv}
    eq(raw(P,Qb,2).subs(sub),0);eq(raw(Q,Q,2).subs(sub),0)
    eq((gv*raw(P,Mb,1)+raw(M,Qb,1)).subs(sub),0)
    er,ei,hr,hi,gr,gi=S.symbols('er ei hr hi gr gi',real=True)
    ee=er+I*ei;hh=hr+I*hi;gg=gr+I*gi
    z1=raw(P,Qb,4).subs(sub).subs({e:ee,g:S.conjugate(gg)})
    z2=raw(Q,M,3).subs(sub).subs({h:hh,g:gg})
    z3=(gv*raw(P,Mb,3).subs(sub).subs({e:ee,h:S.conjugate(hh)})+
        raw(M,Qb,3).subs(sub).subs({h:hh,g:S.conjugate(gg)}))
    lin=[S.expand(fn(z)) for z in (z1,z2,z3) for fn in (S.re,S.im)]
    assert S.linsolve(lin,(er,ei,hr,hi,gr,gi))==S.FiniteSet((target[0],0,target[1],0,target[2],0))
    sub.update(dict(zip((e,h,g),target)))
    mc=S.factor((16*L-48*h-8*C*C).subs(sub))
    if A!=4:
        assert mc<0 and low(dv,B)<0
    else:
        rv=S.Rational(55,62)
        eq(low(dv,B)-72*gv**2+rv*mc,0)
        fp=linear(raw(P,P,6).subs(sub),fP)
        fm=linear((rv*raw(M,M,4)+2*gv*raw(P,Q,4)).subs(sub),fM)
        eq(fp,-S.Rational(1241,300));eq(fm,S.Rational(448,55))
        eq(raw(P,M,5).subs(sub).subs({fP:fp,fM:fm}),-S.Rational(221492,825))
print('same-sign finite jets OK')

# Opposite (5,-1) cases. C=1 after reflection, A=2-B.
for B in (2,-2):
    A=2-B;C=1
    P=matrix(5,A,5,[1,e,fP]);Q=matrix(-1,B,1,[1,d,g]);Qb=bar(-1,B,1,[1,d,g])
    M=matrix(2,C,2,[1,h,fM]);Mb=bar(2,C,2,[1,h,fM])
    dv=S.Rational(B,2);lv=4-2*B;sub={d:dv,L:lv}
    eq(raw(Q,M,1).subs(sub),0);eq(raw(Q,Q,2).subs(sub),0)
    if B==2:
        eq(raw(P,Qb,6).subs(sub),-32*(5*g+1))
        eq(raw(Q,M,3).subs(sub),-24*(2*g+h-1))
        assert low(dv,B)<0 and 16*lv-48*S.Rational(7,5)-8<0
        continue
    hh=x+I*y
    gg=linear(raw(Q,M,3).subs(sub),g).subs(h,hh)
    gamma=S.factor(raw(M,Qb,3).subs(sub).subs({h:hh,g:S.conjugate(gg)})/160)
    eq(raw(P,Mb,3),-160)
    ee=linear(raw(P,Qb,6).subs(sub),e).subs(g,S.conjugate(gg))
    fp=linear(raw(P,P,10).subs(sub).subs(e,ee),fP)
    fm=linear(raw(P,M,7).subs(sub).subs({e:ee,h:hh,fP:fp}),fM)
    R=(r*raw(M,M,4).subs(sub).subs({h:hh,fM:fm})+2*gamma*raw(P,Q,4).subs(sub))
    eq(S.re(S.expand(R)),-18*r*(13*y-7*x+1)*(13*y+7*x-1)/25)
    eq(S.im(S.expand(R)),468*y*r*(7*x-1)/25)
    eq(low(dv,B)+r*(16*lv-48*x-8),-12*(4*x*r-10*r-11))
print('opposite (5,-1) B=2,-2 jets OK')

# Hard opposite high-high axis (4,-2), other degrees (-1,5,2).
A,B,C=-1,5,2
P=matrix(4,A,4,[1,e,fP]);Pb=bar(4,A,4,[1,e,fP])
Q=matrix(-2,B,2,[1,h,fQ]);Qb=bar(-2,B,2,[1,h,fQ])
M=matrix(1,C,1,[1,d,g]);Mb=bar(1,C,1,[1,d,g])
sub={d:5}
gg=linear(raw(Q,M,3).subs(sub),g)
hr,hi=S.symbols('hr hi',real=True)
cr=(G*raw(P,Mb,3).subs(sub)+raw(M,Qb,3).subs(sub).subs(h,hr-I*hi).subs(g,gg.subs(h,hr+I*hi)))
eq(S.im(S.expand(cr)),-176*hi)
cr=G*raw(P,Mb,3).subs(sub)+raw(M,Qb,3).subs(sub).subs(g,gg)
R2=(r*raw(M,M,2)+2*G*raw(P,Q,2)).subs(sub)
C2=const_coeff(P,Pb,Q,Qb,M,Mb,G,r,2).subs(sub)
sol=S.solve([cr,R2,C2],(G,L,h),dict=True)[0]
sol[g]=S.factor(gg.subs(sol))
sol[e]=linear(raw(P,M,5).subs(sub).subs(sol),e)
sol[fQ]=linear(raw(Q,Q,4).subs(sub).subs(sol),fQ)
sol[fP]=linear(raw(P,P,8).subs(sub).subs(sol),fP)
poly1=235653201*r**4+788999862*r**3-252781523*r**2-2528364724*r-1734548540
eq(raw(P,Qb,6).subs(sub).subs(sol),-2*poly1/(507*(15*r+23)**2))
R4=(r*raw(M,M,4)+2*G*raw(P,Q,4)).subs(sub).subs(sol)
u=linear(R4,U)
poly2=24654093*r**4+39416356*r**3-152571051*r**2-382299820*r-215091060
eq(const_coeff(P,Pb,Q,Qb,M,Mb,G,r,4).subs(sub).subs(sol).subs(U,u),-3*poly2/(26*(15*r+23)**2))
p1,p2=(S.Poly(v,r,modulus=101) for v in (poly1,poly2))
assert p1.degree()==p2.degree()==4
assert S.gcd(p1,p2)==S.Poly(1,r,modulus=101)
print('hard (4,-2) quartic coprimality OK')

# Zero-coordinate endpoint (4,0), midpoint degree 2.
A,B,C=-1,3,1
P=matrix(4,A,4,[1,e,fP]);Q=matrix(0,B,0,[1,d,g]);Qb=bar(0,B,0,[1,d,g])
M=matrix(2,C,2,[1,h,fM]);Mb=bar(2,C,2,[1,h,fM])
eq(raw(Q,Q,0),8*d*(d-8));eq(raw(Q,Q,2).subs(d,0),-256*g)
eq((raw(M,Qb,2)-raw(Q,M,2)).subs({d:0,g:0}),0)
sub={d:8};gg=linear(raw(Q,Q,2).subs(sub),g);sub[g]=gg
hh=linear(raw(Q,M,2).subs(sub),h);sub[h]=hh
ee=linear(raw(P,Qb,4).subs(sub),e);sub[e]=ee
eq(raw(P,Mb,2),-96);eq(raw(M,Qb,2).subs(sub),-384)
eq(raw(P,Q,4).subs(sub),-768)
fp=linear(raw(P,P,8).subs(sub),fP);fm=linear(raw(P,M,6).subs(sub).subs(fP,fp),fM)
R=(r*raw(M,M,4)-8*raw(P,Q,4)).subs(sub).subs(fM,fm)
eq(R.subs(r,576/(L+4)),6144*(L+52)/(5*(L+4)))
print('zero-coordinate endpoint OK')

# Translation-frequency midpoint remainder, (3,2),(-1,-2),(1,0).
P=matrix(3,2,3,[1,e]);Pb=bar(3,2,3,[1,e]);Q=matrix(-1,-2,1,[1,d,g]);Qb=bar(-1,-2,1,[1,d,g])
M=matrix(1,0,3,[1,h]);Mb=bar(1,0,3,[1,h])
eq(raw(Q,M,2),16*(d-2));eq(raw(M,M,2),32);eq(raw(P,Q,2),-48*(d+1))
eq(raw(P,Mb,2),-48);eq(raw(M,Qb,2),32*(d-1))
eq(-72*S.Rational(2,3)**2+low(2,2)+8*6,-20)
sub={d:-1,L:8}
eq(raw(P,Q,4).subs(sub),-24*(4*e+6*g+3));eq(raw(P,Qb,4).subs(sub),-16*(7*e+3*g))
sub.update({e:S.Rational(3,10),g:-S.Rational(7,10)})
u=linear(raw(Q,Q,4).subs(sub),U);eq(u,S.Rational(14,5))
res=S.Rational(11,6)*raw(P,Pb,4)+raw(Q,Qb,4)-raw(Q,Qb,0)*S.expand(S.prod(D)).coeff(t,4)
eq(res.subs(sub).subs(U,u),S.Rational(9012,5))
print('translation remainder and flat-jet alternative OK')
print('All exact midpoint replays passed.')
