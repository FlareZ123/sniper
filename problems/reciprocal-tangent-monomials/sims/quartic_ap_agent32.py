import sympy as S
from math import comb,isqrt
x=S.symbols('x')
B=lambda s:(-1)**s*2**(s-1)/((1-x)**(s-1)*(1+x)**(s+1))
D=lambda s:B(s).subs(x,-x)*(-1)**s
A=[-1/((1-x)*(1+x)**2)]
for s in range(1,6):
    A.append(S.factor((S.diff(A[-1],x)+(s+1)*B(s+1))/(1-(s+1)*x)))
def certificate(F,q,R,L,expected,minimum=None):
    terms=[]
    for term in S.Add.make_args(S.apart(F,x)):
        num,den=S.fraction(term)
        c0,[(base,k)]=S.factor_list(den,x)
        j=-base.coeff(x)/base.subs(x,0)
        c=num/(c0*base.subs(x,0)**k)
        terms.append((int(j),int(k),c))
    assert S.cancel(F-sum(c/(1-j*x)**k for j,k,c in terms))==0
    assert [(k,c) for j,k,c in terms if j==q]==[(1,L)]
    others=[(j,k,c) for j,k,c in terms if j!=q]
    assert all(abs(j)<q and abs(j)*(R+k)<=q*(R+1) for j,k,c in others)
    ratio=sum(abs(c)*comb(R+k-1,k-1)*S.Rational(abs(j),q)**R for j,k,c in others)/L
    assert ratio<S.Rational(99,100)
    vals=[sum(c*comb(r+k-1,k-1)*j**r for j,k,c in terms) for r in range(R)]
    assert [(r,v) for r,v in enumerate(vals) if v<=0]==expected
    if minimum is not None:assert min(vals)==minimum
certificate(A[5]-49*D(6)/(1-6*x),6,10,S.Rational(104092778965248,26796875),[],2072)
G=A[0]/(1-2*x)
for s,q,R,L,expected in [(1,3,3,S.Rational(243,32),[(0,-4),(1,-2),(2,-6)]),
                         (2,4,5,S.Rational(8192,45),[]),
                         (3,5,8,S.Rational(9765625,1152),[(0,-32)])]:
    G=S.factor((S.diff(G,x)+A[s])/(1-(s+2)*x))
    H=(-(s+1)/S.Integer(2)+x/(1-x))*B(s+2)
    assert S.cancel(G+x*A[s+1]-H)==0
    certificate(-G,q,R,L,expected)
m,d,w=S.symbols('m d w')
X,Y,Z=m-d,m,m+d
T=X+Y+Z;p=X*Y+X*Z+Y*Z
R=18-2*(T-2)*(1/(X+Y-1)+1/(X+Z-1)+1/(Y+Z-1))+(T-2)*(T*T-T-4*p)/(X*Y*Z)
P=S.cancel(R*X*Y*Z*(X+Y-1)*(X+Z-1)*(Y+Z-1))
assert S.expand(P-(-12*m**5+(12*d*d+72)*m**4-(101*d*d+87)*m**3+(6*d**4+111*d*d+39)*m*m+(14*d**4-48*d*d-6)*m-8*d**4+8*d*d))==0
coeffs=S.Poly(P.subs(m,w+d+2),w).all_coeffs()
assert coeffs[0]==-12
def positive_shift(f,a):
    cs=S.Poly(f.subs(d,d+a),d).all_coeffs()
    assert cs[-1]>0 and all(c>=0 for c in cs)
for f in coeffs[1:]:positive_shift(f,7)
positive_shift(P.subs(m,d*d-2),12)
positive_shift(-P.subs(m,d*d-1),12)
roots=[]
for j in range(12):
    f=S.Poly(P.subs(d,j),m)
    rr=[]
    while f.eval(0)==0:
        rr.append(0);f=f.exquo(S.Poly(m,m))
    n=abs(int(f.eval(0)))
    divisors=set()
    for k in range(1,isqrt(n)+1):
        if n%k==0:divisors.update([k,n//k])
    rr.extend(k for k in sorted(divisors) if f.eval(k)==0)
    rr=sorted(set(rr))
    assert all(k<j+2 for k in rr)
    roots.append(rr)
assert roots==[[0],[0,1,2],[],[3],[],[],[],[],[],[],[],[]]
print('PASS: four rational pole certificates, AP polynomial signs, twelve exhaustive integer-root cases')
