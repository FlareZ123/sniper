"""Exact symbolic/local regressions for the two-size anticommuting proof.
No finite search is used as the universal argument; the proof is in the manuscript.
"""
import itertools
import sympy as S

k = S.symbols('k', integer=True, positive=True)
a, b = k*(k-1)/2, k*(k+1)/2
ab = a*b
g = k/ab
I = S.eye(2)
M = lambda d: S.Matrix([[d, -1], [d*(d-1), -d]])
U, V = M(a), M(b)
H = U*V
c, u, v, h, w, W, A, B, m, mu, alt = S.symbols('c u v h w W A B m mu alt')
L = c*I+u*U+v*V+h*H

def eq(x, y=0):
    z = x-y
    if isinstance(z, S.MatrixBase):
        assert all(S.cancel(t)==0 for t in z), (x,y)
    else:
        assert S.cancel(z)==0, (x,y)

def coeff(X):
    return S.cancel(S.trace(X*H)/(-2*ab))

def rel(d, delta):
    return M(d+delta)*M(d)/d

eq(U*V+V*U,S.zeros(2)); eq(U*U,a*I); eq(V*V,b*I); eq(H*H,-ab*I)
for d,N,P,Q,inc,dec,C,D,mu_formula in [
 (a,U,V,u,I-V/b-g*H,(1-1/a)*I+V/a+2*H/(k*a),
  (1-1/a)*I-(k-2)*g*V-(2*k-1)*H/ab,
  (1-3/a)*I+(k+2)*g*V+(2*k+3)*H/ab,
  -a*u-(k-2)*alt+(k-1)*c),
 (b,V,U,v,I-U/a-g*H,(1-1/b)*I+U/b+2*H/(k*b),
  (1-1/b)*I-(k+2)*g*U-(2*k+1)*H/ab,
  (1-3/b)*I+(k-2)*g*U+(2*k-3)*H/ab,
  -b*v+(k+2)*alt-(k+1)*c)]:
    for delta,expected in [(1,inc),(-1,dec),(2,C),(-2,D)]:
        eq(rel(d,delta),expected)
    K=L.subs(h,-g*alt)
    eq(coeff(dec*(K-mu*inc)).subs(mu,mu_formula))
    for delta,Z in [(1,K),(2,L)]:
        J=N*rel(d,delta)*N/d
        r=mu if delta==1 else w
        rot=N*Z*N/d+r*(H*J*H/(-ab)-J)
        if d==a:
            new={v:-v-2*r/b if delta==1 else -v-2*(k-2)*g*r,h:-h}
        else:
            new={u:-u-2*r/a if delta==1 else -u-2*(k+2)*g*r,h:-h}
        expected=L.subs(new,simultaneous=True)
        if delta==1: expected=expected.subs(h,-g*alt)
        eq(rot,expected)

DA=(1-3/a)*h+(2*k+3)*c/ab-(k+2)*g*u-2*(2*b-3)*w/(a*ab)
DB=(1-3/b)*h+(2*k-3)*c/ab+(k-2)*g*v+2*(2*a-3)*w/(b*ab)
eq(coeff(rel(a,-2)*(L-w*rel(a,2))),DA)
eq(coeff(rel(b,-2)*(L-w*rel(b,2))),DB)
PA=8*(k*k+2*k-5)/(k**3*(k-1)**3)
PB=8*(k*k-2*k-5)/(k**3*(k+1)**3)
AA=(1-1/a)*h-PA*w+PA*W
BB=(1-1/b)*h+PB*w-PB*W
AB=c/ab-u/b+v/a+h+8*(k-5)*w/(k**3*(k-1)*(k+1))-8*(k*k-2*k-5)*W/(k**3*(k-1)*(k+1)**2)
BA=-c/ab-u/b+v/a+h-8*(k+5)*w/(k**3*(k-1)*(k+1))+8*(k*k+2*k-5)*W/(k**3*(k-1)**2*(k+1))
for x,y,target in [(a,a,AA),(a,b,AB),(b,a,BA),(b,b,BB)]:
    N=M(x)
    R=lambda j:N*rel(y,j)*N/x
    E=rel(x,-1)*R(-1)*(L-w*rel(x,2)-W*R(2))
    E+=(x+2)/x*w*rel(x,1)*R(-1)+(y+2)/y*W*rel(x,-1)*R(1)
    eq(coeff(E),target)
DA2=DA.subs({w:W,h:-h,u:-u-2*(k+2)*g*w},simultaneous=True)
DB2=DB.subs({w:W,h:-h,v:-v-2*(k-2)*g*w},simultaneous=True)
Fc=8*(2*k*k-5)/(k*k*(k-2)*(k-1)*(k+1)*(k+2))
Fa=8*(4*k*k+3*k-13)/(k**3*(k-1)**2*(k+1)*(k+2))
Fb=8*(4*k*k-3*k-13)/(k**3*(k-2)*(k-1)*(k+1)**2)
eq(AB.subs(S.solve([DA,DB2],[u,v])),Fc*c-Fa*w+Fb*W)
eq(BA.subs(S.solve([DB,DA2],[u,v])),-Fc*c-Fb*w+Fa*W)
eq(2*(1-3/a)*(-PA)+2*(2*b-3)/(a*ab)*(1-1/a),-48*(k**3-3*k*k-6*k+12)/(k**4*(k-1)**4))
eq(2*(1-3/b)*PB-2*(2*a-3)/(b*ab)*(1-1/b),-48*(k**3+3*k*k-6*k-12)/(k**4*(k+1)**4))
sub={u:-(k+2)*g*B,v:-(k-2)*g*A,w:A,W:B}
rows=S.Matrix([DA.subs(sub,simultaneous=True),DB.subs({**sub,w:B,h:-h},simultaneous=True),AB.subs(sub,simultaneous=True)])
scale=k**4*(k-1)**2*(k+1)**2
mat=rows.subs(h,-m*((2*k-1)*A-(2*k+1)*B)/ab).jacobian([c,A,B]).applyfunc(lambda t:S.cancel(scale*t))
eq(mat.det(method='domain-ge'),-6144*k**4*(k-1)**2*(k+1)**2*(m*(k**4-4*k*k+6)+3*k*k-6))

# k=2, with constant weights A for degree 3, 5A/3 for degree 1.
U2,V2=M(1),M(3);H2=U2*V2
L2=S.Rational(2,3)*A*I-S.Rational(8,3)*A*U2
expected={(1,1,1):0,(1,1,3):0,(1,3,1):0,(3,1,1):0,
          (1,3,3):S.Rational(8,9)*A,(3,3,1):S.Rational(8,9)*A,
          (3,1,3):S.Rational(8,27)*A,(3,3,3):S.Rational(8,27)*A}
for ds,target in expected.items():
    pref=I; R=[]; weights=[]
    for d in ds:
        R.append({j:pref*M(d+j)*M(d)*pref.inv()/d for j in [-1,1,2]})
        weights.append(A if d==3 else 5*A/3)
        pref=pref*M(d)
    D,F=R[0][-1],R[2][-1]
    E=D*F*(L2-sum((ww*r[2] for ww,r in zip(weights,R)),S.zeros(2)))
    E+=S.Rational(ds[0]+2,ds[0])*weights[0]*R[0][1]*F
    E+=weights[1]*D*R[1][2]*F+S.Rational(ds[2]+2,ds[2])*weights[2]*D*R[2][1]
    eq(S.trace(E*H2)/(-6),target)

# Independently construct literal trace matrices for short cyclic words.
# These rank checks are regression tests, not the proof of all lengths.
def trace(word):
    a,b,c,d=1,0,0,1
    for x in word:
        a,b,c,d=a*x+b*x*(x-1),-a-b*x,c*x+d*x*(x-1),-c-d*x
    return a+d

def changed(word,*updates):
    q=list(word)
    for i,delta in updates:q[i]+=delta
    return trace(q)

first=second=0
for kk in range(2,7):
    aa,bb=kk*(kk-1)//2,kk*(kk+1)//2
    for n in (4,6,8):
        for word in itertools.product((aa,bb),repeat=n):
            if word.count(aa)%2!=1 or word!=min(word[i:]+word[:i] for i in range(n)):continue
            eq(trace(word))
            R=S.Matrix(n,n,lambda i,j:changed(word,(i,-1),(j,1)))
            assert R.det()!=0,(kk,word)
            first+=1
            if kk==2 and any(word[i]==word[(i+1)%n]==aa for i in range(n)):continue
            rows=[]
            for i in range(n):
                for j in range(i,n):
                    if i==j and word[i]==1:continue
                    beta=list(word);beta[i]-=1;beta[j]-=1
                    rows.append([S.Rational((word[p]+1)*(word[p]+2),(beta[p]+1)*(beta[p]+2))*changed(beta,(p,2)) if beta[p]+2>word[p] else 0 for p in range(n)]+[-trace(beta)])
            assert S.Matrix(rows).rank()==n+1,(kk,word)
            second+=1
print(f'PASS: symbolic M1/M2 identities, uniform determinants, 8 triple identities; {first} literal M1 ranks and {second} M2 ranks')
