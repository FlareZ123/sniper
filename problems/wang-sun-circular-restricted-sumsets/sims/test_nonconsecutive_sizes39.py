"""Symbolic checks for the all-nonconsecutive two-size moment proof."""
import sympy as S
from itertools import product

a,k=S.symbols('a k',positive=True);b=a+k;s=a+b;t=s-k*k
Q=2*s-k*k-1;q=k*k*Q/4;g=k/q
M=lambda d:S.Matrix([[d,-1],[d*(d-1),-d]])
I=S.eye(2);U,V=M(a),M(b);J=U*V-t*I/2
c,x,y,h,w,W,m,X,Y,mu,alt=S.symbols('c x y h w W m X Y mu alt')
u=(b*x-t*y/2)/q;v=(a*y-t*x/2)/q
L=c*I+u*U+v*V+h*J

def eq(x,y=0):
    z=x-y
    if isinstance(z,S.MatrixBase):assert all(S.factor(e)==0 for e in z),(x,y)
    else:assert S.factor(z)==0,(x,y)

def coeff(T):return S.factor(S.trace(T*J)/(-2*q))
def rel(d,z):return M(d+z)*M(d)/d

eq(U*V+V*U,t*I);eq(J*J,-q*I);eq(q,a*b-t*t/4)
def add(*xs):return tuple(S.factor(sum(z)) for z in zip(*xs))
def scale(r,X):return tuple(S.factor(r*z) for z in X)
def sub(X,Y):return add(X,scale(-1,Y))
def mul(X,Y):
    c,u,v,h=X;C,U,V,H=Y
    return tuple(map(S.factor,(c*C+a*u*U+b*v*V+t*(u*V+v*U)/2-q*h*H,
        c*U+u*C-t*(u*H-h*U)/2-b*(v*H-h*V),
        c*V+v*C+a*(u*H-h*U)+t*(v*H-h*V)/2,
        c*H+h*C+u*V-v*U)))
def conj(d,X):
    c,u,v,h=X
    return (c,S.factor(u+t*v/a),-v,-h) if d==a else (c,-u,S.factor(v+t*u/b),-h)
def rrel(d,z):
    T=rel(d,z)
    xx=S.trace(T*U)/2;yy=S.trace(T*V)/2
    return tuple(map(S.factor,(S.trace(T)/2,(b*xx-t*yy/2)/q,(a*yy-t*xx/2)/q,coeff(T))))
def proj(X):
    c,u,v,h=X
    return (c,S.factor(a*u+t*v/2),S.factor(b*v+t*u/2),h)
Lq=tuple(map(S.factor,(c,u,v,h)))
CA=2*(a-1)/(k+1);DA0=(s-1)/(k+1);CB=2*(b-1)/(k-1);DB0=(s-1)/(k-1)
alpha=k*(k-1)/a;beta=k*(k+1)/b
for d,N,norm,inc,dec,C,mu0,rr1,rr2 in [
 (a,U,(0,-t/(2*a),1,0),-g*(k-1)/2,g*(k+1)/2,-g*(k-2),-x-CA*alt+DA0*c,alpha,2*k*(k-2)/a),
 (b,V,(0,1,-t/(2*b),0),-g*(k+1)/2,g*(k-1)/2,-g*(k+2),-y+CB*alt-DB0*c,beta,2*k*(k+2)/b)]:
    inc1=add((1,0,0,-g),scale(inc,norm))
    dec1=add((1-1/d,0,0,g*(s-1)/(2*d)),scale(dec,norm))
    inc2=add((1-1/d,0,0,-g*(4*d+(-k if d==a else k)+1)/(2*d)),scale(C,norm))
    for z,expected in [(1,inc1),(-1,dec1),(2,inc2)]:
        for A,B in zip(rrel(d,z),expected):eq(A,B)
    K=(c,Lq[1],Lq[2],-g*alt)
    eq(mul(dec1,sub(K,scale(mu,inc1)))[3].subs(mu,mu0))
    for delta,r,rr in [(1,mu,rr1),(2,w,rr2)]:
        D=conj(d,rrel(d,delta))
        rot=proj(add(conj(d,Lq),scale(r,(0,-2*D[1],-2*D[2],0))))
        nxt=(c,x,t*x/a-y-rr*r,-h) if d==a else (c,t*y/b-x-rr*r,y,-h)
        for A,B in zip(rot,nxt):eq(A,B)
Acount,Bcount=S.symbols('Acount Bcount')
P1,P2=alpha*CA,beta*CB;Q1,Q2=alpha*DA0,beta*DB0
P=P1*Acount+P2*Bcount;R=(P1-4*CA)*Acount+(4*CB-P2)*Bcount;D=Q1+Q2-4*(DA0+DB0)
eq(Q2-Q1,k*k*(s-1)*Q/(a*b*(k*k-1)))
eq((4-R)*(Q2-Q1)-D*P,4*(Q2-Q1)*((a-1)*Acount+(b-1)*Bcount+1))

DA=2*(4*a+3*k-3)/(a*k*Q)*c-4*(k+2)/(a*k*Q)*x+(a-3)/a*h-4*(2*a*k+2*a-3*k+3)/(a*a*k*Q)*w
DB=2*(4*a+k-3)/(b*k*Q)*c+4*(k-2)/(b*k*Q)*y+(b-3)/b*h+4*(2*a*k-2*a+2*k*k-5*k-3)/(b*b*k*Q)*w
PA=2*(2*a*k+8*a+k-5)/(a*a*k*Q);PB=2*(2*a*k-8*a+2*k*k-7*k+5)/(b*b*k*Q)
AA=(a-1)/a*h-PA*w+PA*W;BB=(b-1)/b*h+PB*w-PB*W
AB=c/(a*b)-2*(3*a*k+a-k**3+k*k)/(a*k*b*Q)*x+2*(k+1)/(k*b*Q)*y+(2*a*a+2*a*k-2*a+k*k-k)/(2*a*b)*h-2*(2*a*k+8*a-2*k**3+2*k*k+5*k-5)/(a*k*b*Q)*w-2*(2*a*k-8*a+2*k*k-7*k+5)/(a*k*b*Q)*W
BA=-c/(a*b)-2*(k-1)/(a*k*Q)*x+2*(3*a*k-a-k**3+2*k*k-k)/(a*k*b*Q)*y+(2*a*a+2*a*k-2*a+k*k-k)/(2*a*b)*h+2*(2*a*k-8*a-2*k**3-3*k+5)/(a*k*b*Q)*w+2*(2*a*k+8*a+k-5)/(a*k*b*Q)*W
for d,target in [(a,DA),(b,DB)]:eq(mul(rrel(d,-2),sub(Lq,scale(w,rrel(d,2))))[3],target)
for d,e,target in [(a,a,AA),(a,b,AB),(b,a,BA),(b,b,BB)]:
    r=lambda z:conj(d,rrel(e,z))
    D,F=rrel(d,-1),r(-1)
    E=mul(mul(D,F),sub(sub(Lq,scale(w,rrel(d,2))),scale(W,r(2))))
    E=add(E,scale((d+2)/d*w,mul(rrel(d,1),F)),scale((e+2)/e*W,mul(D,r(1))))
    eq(E[3],target)
DA2=DA.subs({w:W,h:-h,x:t/b*y-x-2*k*(k+2)/b*w},simultaneous=True)
DB2=DB.subs({w:W,h:-h,y:t/a*x-y-2*k*(k-2)/a*w},simultaneous=True)
Fc=(6*a+k*k+3*k-10)/(a*b*(k*k-4))
NA=3*(2*k+3)*Q**2/8+(k-2)*(4*k*k+9*k-1)*Q/4+(k-1)**3*(k+1)*(2*k+5)/8
NB=3*(2*k-3)*Q**2/8+(k+2)*(4*k*k-9*k-1)*Q/4+(k-1)*(k+1)**3*(2*k-5)/8
Fa=2*NA/(a*a*k*b*(k+2)*Q);Fb=2*NB/(a*k*b*b*(k-2)*Q)
eq(AB.subs(S.solve([DA,DB2],[x,y])),Fc*(c-t*h/2)-Fa*w+Fb*W)
eq(BA.subs(S.solve([DB,DA2],[x,y])),-Fc*(c+t*h/2)-Fb*w+Fa*W)
eq(2*(a-3)/a*(-PA)-S.diff(DA,w)*(a-1)/a,-24*(a*a-5*a-k+3)/(a**3*k*Q))
eq(2*(b-3)/b*PB-S.diff(DB,w)*(b-1)/b,-24*(b*b-5*b+k+3)/(b**3*k*Q))
fixed=S.solve([2*a*y-t*x+2*k*(k-2)*X,2*b*x-t*y+2*k*(k+2)*Y],[x,y])
hh=-m*g*((4*a-k+1)*X/(2*a)-(4*b+k+1)*Y/(2*b))
rows=S.Matrix([DA.subs(w,X),DB.subs({w:Y,h:-h},simultaneous=True),AB.subs({w:X,W:Y},simultaneous=True)]).subs(fixed).subs(h,hh)
scale=2*a*a*b*b*k*Q*Q
mat=rows.jacobian([c,X,Y]).applyfunc(lambda z:S.factor(z*scale))
N0=3*Q**3+(6*k*k-15)*Q**2+3*(k*k-1)*(k*k-2)*Q
N1=(3*Q**4+(10*k*k-37)*Q**3+(12*k**4-57*k*k+153)*Q**2+(k*k-1)**2*(6*k*k-11)*Q+(k*k-4)*(k*k-1)**2*(k*k+3))/8
eq(mat.det(method='domain-ge'),-24*(N0+m*N1)*scale**3/(a**3*b**3*k*k*Q**3))

# Literal cyclic words, independent of the recurrence calculation.
def trace(word):
    a,b,c,d=1,0,0,1
    for z in word:a,b,c,d=a*z+b*z*(z-1),-a-b*z,c*z+d*z*(z-1),-c-d*z
    return a+d

def changed(word,*updates):
    q=list(word)
    for i,delta in updates:q[i]+=delta
    return trace(q)

first=second=0
for aa,bb in [(5,10),(40,45),(39,52),(624,637),(232,261),(1421,1450)]:
    for n in (4,6,8,10):
        for word in product((aa,bb),repeat=n):
            if word!=min(word[i:]+word[:i] for i in range(n)) or trace(word)!=0:continue
            R=S.Matrix(n,n,lambda i,j:changed(word,(i,-1),(j,1)))
            assert R.det()!=0,(aa,bb,word)
            first+=1;rows=[]
            for i,j in [(i,i) for i in range(n)]+[(i,(i+1)%n) for i in range(n)]:
                d=list(word);d[i]-=1;d[j]-=1
                rows.append([S.Rational((word[p]+1)*(word[p]+2),(d[p]+1)*(d[p]+2))*changed(d,(p,2)) if d[p]+2>word[p] else 0 for p in range(n)]+[-trace(d)])
            assert S.Matrix(rows).rank()==n+1,(aa,bb,word)
            second+=1
print(f'PASS: exact nonconsecutive M1/M2 recurrences, eliminations and determinants; {first} literal M1 and {second} local M2 ranks')
