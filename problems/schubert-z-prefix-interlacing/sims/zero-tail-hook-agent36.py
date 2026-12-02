"""Exact certificate for Schubert hook boards with at most three zero tail rows.
Requires Python 3 and SymPy. No finite rank/width extrapolation.
"""
import sympy as s
n,a,X,u=s.symbols('n a X u'); N,A,y=s.symbols('N A y')
H=(n+3)*(n+4)
D=(n+3)*(a*n*(n+1)+n+4)+n*(n+4-3*a)*X
K=n*((a-1)*n**2+(7*a-3)*n+4+(n+4-3*a)*X)
R=[(1,0),(0,1)]
for j in range(2,5):
    R.append(tuple(s.factor(((2*(n-j+1)+3)*u*R[-1][i]-(n-j+4)*R[-2][i])/((n-j+1)*(X+4))) for i in range(2)))
def even(expr):
    expr=s.cancel(expr)
    p,q=s.fraction(expr)
    def convert(v):
        P=s.Poly(v,u)
        assert all(i[0]%2==0 for i,c in P.terms())
        return sum(c*X**(i[0]//2) for i,c in P.terms())
    return s.cancel(convert(p)/convert(q))
P=[]
for z in range(4):
    U=D/H-z*a; W=-u*K/H+z*(a-1)*u
    for k in range(1,z+1):
        rk=[1,u,X-1,u*(X-3)][k]
        U+=rk*(a*R[k][0]-(a-1)*u*R[k+1][0]); W+=rk*(a*R[k][1]-(a-1)*u*R[k+1][1])
    fac=H*s.prod(n-j for j in range(1,z+1))*(X+4)**z
    E=s.cancel(even(U)*fac); F=s.cancel(-even(W/u)*fac)
    assert s.Poly(E,n,a,X) and s.Poly(F,n,a,X)
    P.append((E,F,fac))

def trans(poly,cap,base):
    p=s.Poly(poly,X); deg=p.degree()
    return s.Poly(s.expand(sum(c*cap**i[0]*y**i[0]*(1+y)**(deg-i[0]) for i,c in p.terms()).subs({n:N+base,a:A+1})),N,A,y)
def positive(poly,deg):
    assert all(c>=0 for i,c in poly.terms())
    assert all(poly.coeff_monomial(y**j)>0 for j in range(deg+1))
    return len(poly.terms())

def certificate(z):
    E,F,_=P[z]; d,k,_=P[z-1]; m=n-1; d=d.subs(n,m); k=k.subs(n,m)
    V=4*m*d*E-X*(((2*m+3)*E-(m+3)*F)*k-m*d*E)
    div=s.prod(n-j for j in range(1,z+1))*(n+2)*(n+3)*(X+4)**z
    v=s.cancel(V/div); assert s.Poly(v,n,a,X)
    base=[0,4,5,9][z]
    L=n*n/3; M=n*(n+1)/3; prev=(n-1)**2/3
    dcounts=positive(trans(E,L,base),z+1)
    kcounts=positive(trans(F,M,base),z+1)
    T=trans(v,prev,base); deg=s.degree(v,X)
    # Square correction for the leading negative linear-A terms, then
    # complete same-N-degree squares for each residual negative term.
    top={1:(5,s.Rational(1,3)),2:(8,s.Rational(1,9)),3:(11,s.Rational(1,27))}[z]
    k0,c0=top
    W=c0*N**k0*(N**2-N*A+A**2)*y**z*(1+y)
    T-=s.Poly(W,N,A,y)
    neg=[(i,c) for i,c in T.terms() if c<0]
    squares=[]
    for (e,i,j),c in neg:
        assert i==1
        v2=T.coeff_monomial(N**e*A**2*y**j)
        assert v2>0
        t=v2/2; b=-c/(2*t)
        W2=t*N**e*(A-b)**2*y**j
        T-=s.Poly(W2,N,A,y)
        squares.append((e,j,t,b))
    print('z',z,'D/K/V residual counts',dcounts,kcounts,positive(T,deg),'squares',squares)

for z in range(1,4): certificate(z)

# Universal root caps, using the fourth moment of the squared positive roots.
def fourth(m):
    return s.expand((s.binomial(m,2)**2-4*s.binomial(m,4)).expand(func=True))
for cap,m in [(n*n/3,n-1),(n*(n+1)/3,n)]:
    f=s.Poly(s.expand((cap**2-fourth(m)).subs(n,N+3)),N)
    assert all(c>=0 for i,c in f.terms()) and f.eval(0)>0
# Third transition root-sum increment exceeds actual largest R_{n-1} root squared.
base_inc=n-1+(n-4)*(n-3)/2
f=s.Poly(s.expand((base_inc**2-fourth(n-1)).subs(n,N+9)),N)
assert all(c>=0 for i,c in f.terms()) and f.eval(0)>0
print('root caps and third transition margin',f.as_expr())

# Supplementary direct path DP with polynomial weights in u,a.
def direct(n0,z):
    # Positive internal positions eligible for common column are <=r.
    r=n0-z-1
    # Track height, count h and first-position flag in the state.
    dp={(0,0,False):s.Integer(1)}
    for i in range(1,n0+1):
        nxt={}
        for (height,h,e),val in dp.items():
            for dh,w in ((-1,1),(0,u),(1,-1)):
                hnew=height+dh
                if hnew<0 or hnew>n0-i: continue
                key=hnew,h+int(1<=i<=r and hnew>0), bool(hnew>0) if i==1 else e
                nxt[key]=nxt.get(key,0)+w*val
        dp={k:s.expand(v) for k,v in nxt.items()}
    return s.expand(sum(v*(1+h+(a-1)*int(e)*h) for (height,h,e),v in dp.items() if height==0))
def rpoly(j):
    return sum((-1)**k*s.binomial(j,2*k)*s.catalan(k)*u**(j-2*k) for k in range(j//2+1))
checks=0
for z in range(4):
    E,F,fac=P[z]
    for j in range(max(4,z+3),15):
        ep,fp,hp=[q.subs(n,j).subs(X,u*u) for q in (E,F,fac)]
        assert s.expand(hp*direct(j,z)-ep*rpoly(j)+u*fp*rpoly(j-1))==0
        checks+=1
print('PASS',checks,'independent symbolic-a path DP identities')
