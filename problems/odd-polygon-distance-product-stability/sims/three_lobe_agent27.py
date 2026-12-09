"""Exact rational certificates for the finite orders of the three-lobe bound."""
from fractions import Fraction as F
from math import comb

def lower(n,j):
    m=n-j
    return max(F(1,j)-F(2,n)+(1-F(j,n))*sum((F(2*l*n,(l*n)**2-j*j)-F(2*l*n,(l*n)**2-1) for l in range(1,17)),F(0)),F(2*m*(m*m-1),n**4))

def B(q,L):
    b=[[F(0) for _ in range(L)] for _ in range(L)]
    for h in range(1,L+1):
        for a in range(h+1):
            j=h+a; k=2*h-a
            if j<=L and k<=L:
                b[j-1][k-1]=q**h*F(comb(h,a),h)
    return b

def positive_inverse_quadratic(M,b):
    """Exact Schur elimination, proving positive definiteness and evaluating b^T M^-1 b."""
    n=len(M); M=[r[:] for r in M]; b=b[:]; val=F(0)
    for i in range(n):
        v=M[i][i]
        assert v>0
        val+=b[i]**2/v
        for j in range(i+1,n):
            if M[j][i]==0: continue
            r=M[j][i]/v
            b[j]-=r*b[i]
            for k in range(i+1,n):
                if M[i][k]: M[j][k]-=r*M[i][k]
    return val

def tail(s,K):
    return s**(K+1)/((K+1)*(1-s))

def tails(n,q,L):
    cross=sum((q**h*F(comb(h,a),h) for h in range(1,L+1) for a in range(h+1) if h+a>L or 2*h-a>L),F(0))+tail(2*q,L)
    return n*n*cross+n*tail(2*q,L//3)

def matrix_bound(n,q):
    L=n-2
    b=B(q,L); d=[lower(n,j) for j in range(1,L+1)]
    ell=[(2*q)**(j//3)/F(j//3) if j%3==0 else F(0) for j in range(1,L+1)]
    M=[[int(i==j)*d[i]+b[i][j] for j in range(L)] for i in range(L)]
    N=[[int(i==j)*d[i]-b[i][j] for j in range(L)] for i in range(L)]
    positive_inverse_quadratic(N,[F(0)]*L)
    return positive_inverse_quadratic(M,ell)/4+tails(n,q,L)

def scalar_bound(n,q):
    L=n-2
    r=[F(0),q,2*q+q*q]
    for j in range(3,L+1): r.append(q*(r[-1]+r[-2]))
    eta=[F(0)]+[j*lower(n,j)-r[j] for j in range(1,L+1)]
    assert min(eta[1:])>0
    return sum((F(3,4)*(2*q)**(2*h)/(h*eta[3*h]) for h in range(1,L//3+1)),F(0))+tails(n,q,L)

def show(n,q,v):
    assert v<1
    print(n,str(q),(10**6*v.numerator+v.denominator-1)//v.denominator)

show(7,F(5,32),matrix_bound(7,F(5,32)))
for n in (9,11,13): show(n,F(1,5),matrix_bound(n,F(1,5)))
for n in range(15,45,2): show(n,F(1,4),scalar_bound(n,F(1,4)))
# analytic n>=45 checks
for n in (45,47): assert F(9,16)*F(2,3)**(n//4-1) <= F(1,2*n)
assert F(5,16)+F(2,19)+F(24,256)+F(360,2048)+F(14,128)<1
