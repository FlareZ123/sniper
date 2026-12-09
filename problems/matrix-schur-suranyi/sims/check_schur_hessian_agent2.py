"""Exact Schur Hessian identities; requires SymPy. No optimization or floats."""
import sympy as s
from itertools import combinations
z,Z,k=s.symbols('z Z k',positive=True)
e=s.symbols('u v w',real=True)

def spectral_H(m,n):
    a=[int(i!=m) for i in range(3)]
    b=[z*int(i!=n) for i in range(3)]
    f=lambda x:{0:0,1:1,z:Z}[x]
    out=0
    for i in range(3):
        j,l=[x for x in range(3) if x!=i]
        A,B=a[i],b[i]
        out+=(f(A)+f(B))*(e[i]-e[j])*(e[i]-e[l])
        if A!=B:
            delta=(f(A)-f(B))/(A-B)
            out+=delta*e[i]*((A-a[j]+B-b[j])*(e[i]-e[l])+
                             (A-a[l]+B-b[l])*(e[i]-e[j]))
        else:
            assert A==0
        if A==0 and B!=0:out+=Z/z**2*e[i]**2
        if B==0 and A!=0:out+=z**2*e[i]**2
    H=s.hessian(out,e)/2
    if m is not None and m==n:H.row_del(m);H.col_del(m)
    return H.applyfunc(s.factor)

def word_H(j,m,n):
    # Independent ordered-monomial calculation for integer powers.
    ds=[(int(i!=m),z*int(i!=n)) for i in range(3)]
    H=s.zeros(3)
    W=[]
    for i in range(3):
        a,b=[x for x in range(3) if x!=i]
        W.extend([((i,)*(j+2),1),((i,)*(j+1)+(a,),-1),
                  ((i,)*(j+1)+(b,),-1),((i,)*j+(a,b),1)])
    for w,c in W:
        for p,q in combinations(range(len(w)),2):
            i,h=w[p],w[q]
            v=c*sum(s.prod(ds[w[t]][b if t<p or t>q else 1-b]
                            for t in range(len(w)) if t not in [p,q]) for b in [0,1])
            if i==h:H[i,i]+=v
            else:H[i,h]+=v/2;H[h,i]+=v/2
    if j==1 and m is not None and m!=n:H[m,m]+=1/z
    if j==1 and n is not None and n!=m:H[n,n]+=z**2
    if m is not None and m==n:H.row_del(m);H.col_del(m)
    return H.applyfunc(s.factor)

P=8*z**4-24*z**3+34*z**2-24*z+8
expected=[(Z+1,3*(Z+1)**2/4,0),
 ((z-1)**2,(z-1)*(8*Z*z-4*Z-z-3)/4,0),
 (2*(Z*z-1)/(z-1),0),
 (Z*(2*z**2-2*z+1)/z**2,(Z*P-Z**2-z**4)/(4*z**2),0)]
checks=0
for (m,n),mins in zip([(None,None),(None,0),(0,0),(0,1)],expected):
    H=spectral_H(m,n)
    for j,M in enumerate(mins,1):
        assert s.factor(H[:j,:j].det()-M)==0
        checks+=1
    g=s.Matrix([int(i!=m)-z*int(i!=n) for i in range(3)])
    if m is not None and m==n:g.row_del(m)
    assert (H*g).applyfunc(s.factor)==s.zeros(H.rows,1)
    checks+=1
    for j in range(1,9):
        assert (H.subs(Z,z**j)-word_H(j,m,n)).applyfunc(s.factor)==s.zeros(*H.shape)
        checks+=1

# At equal scales the opposite-missing block has a limiting determinant
# on the quotient by simultaneous conjugation.
H=spectral_H(0,1)
lim=H.subs(Z,z**k).applyfunc(lambda v:s.simplify(s.limit(v,z,1)))
assert lim==s.Matrix([[1,1,-(k+2)/2],[1,1,-(k+2)/2],[-(k+2)/2,-(k+2)/2,2*(k+1)]])
checks+=1
# Exact elementary polynomial identity giving uniform positivity for 1<=k<=4:
# z^k+z^(4-k) <= z^4+1 (convexity of exp, k in [0,4]).
assert s.expand(P-z**4-1-(z-1)**2*(7*z*z-10*z+7))==0
assert s.expand(7*z*z-10*z+7-(7*(z-1)**2+4*z))==0
x=s.symbols('x',nonnegative=True)
assert s.expand((8*z**4-P).subs(z,x+1)-(24*x**3+38*x**2+28*x+6))==0
checks+=3
# Direct rank-one perturbation independent of the divided-difference derivation.
t,a,b=s.symbols('t a b',real=True)
A=s.Matrix([[a*a*t*t/z,a*t],[a*t,z]])
B=s.Matrix([[1,b*t],[b*t,b*b*t*t]])
C=s.diag(1,z)
# For a rank-one PSD matrix X, X^k=(tr X)^(k-1) X.
# Since the zeroth-order trace products vanish, the leading term is obtained
# simply by multiplying the rank-one traces by z^(k-1) and 1 respectively.
qA=s.expand(s.trace(A*(A-B)*(A-C)))
qB=s.expand(s.trace(B*(B-A)*(B-C)))
qC=s.expand(s.trace(s.diag(1,Z)*(C-A)*(C-B)))
for q in (qA,qB,qC):
    assert q.coeff(t,0)==0 and q.coeff(t,1)==0
Q=s.expand((Z/z)*qA.coeff(t,2)+qB.coeff(t,2)+qC.coeff(t,2))
assert s.factor(Q-(s.Matrix([a,b]).T*H[:2,:2]*s.Matrix([a,b]))[0])==0
checks+=1
for j in range(5,9):
    zz=9
    MM=H[:2,:2].subs({z:zz,Z:zz**j})
    bb=-MM[0,1]/MM[1,1]
    assert (s.Matrix([1,bb]).T*MM*s.Matrix([1,bb]))[0]<0
    checks+=1
print('PASS',checks,'symbolic Hessian, limiting, and rank-one perturbation checks')
