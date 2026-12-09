import sympy as S
u,v,w,f,g,h=S.symbols('u v w f g h', positive=True)
E=S.diag(u,v,w); F=S.diag(f,g,h)
G=S.Matrix([[0,1,1],[1,0,0],[1,0,0]])
def anti(A,B):return A*B+B*A
def inv_diag(vals,X):return S.Matrix(len(vals),len(vals),lambda i,j:X[i,j]/(vals[i]+vals[j]))
B=inv_diag((f,g,h),anti(G,E)); Z2=inv_diag((u,v,w),anti(G,B))
y=S.symbols('y', real=True); R=S.Matrix([[0,0,0],[0,y,1],[0,1,0]])
M2=anti(Z2,R)-anti(G,inv_diag((f,g,h),anti(G,R)))
expr=S.factor(S.trace(R*M2)/2)
Delta=((u+v)/(f+g)+(u+w)/(f+h))/(v+w)-1/(f+g)
expected=u*y*y/(v*(f+g))+u/(v*(f+g))+u/(w*(f+h))+2*Delta*y
assert S.factor(expr-expected)==0
expr2=S.factor(expr.subs({v:1,w:2,g:1,y:-1})*(f+1)*(f+h))
assert S.simplify(expr2-(u*(S.Rational(7,6)*f+S.Rational(4,3)*h-S.Rational(1,6))-S.Rational(4,3)*(1-h)))==0
print('Exact star quadratic and sign identities verified')
E=S.diag(256,64,1); F=S.diag(S.Rational(1,16),S.Rational(1,8),1); W=E*F
K=S.Matrix([[181,20,0],[20,381,-140],[0,-140,181]])
R=S.Matrix([[12,64,0],[64,-47,0],[0,0,-1]])
def inv(K,U):
    n=K.rows; A=S.kronecker_product(K,S.eye(n))+S.kronecker_product(S.eye(n),K.T)
    return S.Matrix(n,n,A.inv()*S.Matrix(list(U)))
assert [K[:i,:i].det() for i in range(1,4)]==[181,68561,8861941]
X=inv(K,W); Z=inv(E,anti(F,X)); Y=inv(K,anti(F,R))
gap=S.trace(anti(F,R)*Y)/4-S.trace(Z*R*R)
assert gap==S.Rational(10009002375863,14618023783997568)>0
print('Exact p=3/2 rational gap:',gap)
