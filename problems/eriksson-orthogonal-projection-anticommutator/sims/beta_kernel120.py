"""Exact checks for the all-Dyson Jacobi kernel; SymPy, no floating-point arithmetic.
The all-order proof is analytic. Run python beta_kernel120.py.
"""
from itertools import product
import sympy as s
from functools import lru_cache

x=s.Symbol('x')
R=s.Rational

@lru_cache(None)
def jacobi(m,a,b):
    B=[(a+1)/(a+b+2)]
    A=[(a+1)*(b+1)/((a+b+2)**2*(a+b+3))] if m else []
    for j in range(1,m+1):
        B.append((1+(a*a-b*b)/((2*j+a+b)*(2*j+a+b+2)))/2)
        if j<m:
            k=j+1
            A.append(k*(k+a)*(k+b)*(k+a+b)/((2*k+a+b)**2*(2*k+a+b-1)*(2*k+a+b+1)))
    h=[R(1)]
    for q in A:h.append(h[-1]*q)
    return B,A,h

def weights(m,a,b,gamma):
    c=[R(1)]*(m+1)
    for j in reversed(range(m)):
        c[j]=c[j+1]*(m-j-1+gamma)*(m+j+a+b+2)/((m-j)*(m+j+a+b+1+gamma))
    return c

def kernel(m,a,b,gamma):
    B,A,h=jacobi(m,a,b);c=weights(m,a,b,gamma)
    # P_j(u) modulo u^2-(1+2x)u+x^2: r_j(x)u+s_j(x).
    r,s0=s.S.Zero,s.S.One
    rp,sp=s.S.Zero,s.S.Zero
    F=0
    for j in range(m+1):
        F+=c[j]/h[j]*(x*x*r*r+(1+2*x)*r*s0+s0*s0)
        if j<m:
            rr=s.expand((1+2*x-B[j])*r+s0-(A[j-1]*rp if j else 0))
            ss=s.expand(-x*x*r-B[j]*s0-(A[j-1]*sp if j else 0))
            rp,sp,r,s0=r,s0,rr,ss
    return s.Poly(s.expand(h[m]*F),x,domain=s.QQ)

def check_inertia(m,a,b,gamma):
    B,A,h=jacobi(m,a,b);c=weights(m,a,b,gamma)
    X=s.diag(*B)
    for j in range(m):X[j+1,j]=1;X[j,j+1]=A[j]
    C=s.diag(*c);D=s.diag(*h)
    K=(D*(X*X*C+C*X*X-2*X*C*X))[:m,:m]
    if gamma<1:K=-K
    assert K==K.T
    assert all(K[:j,:j].det()>0 for j in range(1,m+1))

def direct(m,a,b,dyson):
    """Independent ordered-simplex integration of integer-weight density."""
    u=s.symbols('u0:'+str(m))
    rho=s.prod((u[j]-u[i])**dyson for j in range(m) for i in range(j))*s.prod(t**a*(1-t)**b for t in u)
    f=s.prod(x*x-2*t*x-t*(1-t) for t in u)
    def integ(p):
        total=0
        for ex,c in s.Poly(p,*u,x).terms():
            den=1;d=0
            for e in ex[:-1]:d+=e+1;den*=d
            total+=c*x**ex[-1]/den
        return total
    return s.Poly(s.expand(integ(rho*f)/integ(rho)),x,domain=s.QQ)

def main():
    n=0
    for m in range(1,4):
      for a,b,dyson in product(range(2),range(2),[1,2,3,4]):
        gamma=R(2,dyson)
        a0=gamma*(a+1)-1;b0=gamma*(b+1)-1
        F=kernel(m,a0,b0,gamma)
        assert F==direct(m,a,b,dyson),(m,a,b,dyson,F)
        n+=1
    print('independent exact ordered-simplex comparisons:',n,flush=True)
    n=0
    for m,a,b,gamma in product(range(1,8),[R(-3,4),R(0),R(2)],[R(-1,2),R(1),R(4)],[R(1,5),R(1,2),R(4,5),R(1),R(6,5),R(3,2),R(2)]):
        F=kernel(m,a,b,gamma)
        assert F.degree()==2*m and F.LC()==1
        assert F.count_roots(R(-1,4),0)==m and F.count_roots(0,2)==m and F.gcd(F.diff()).degree()==0
        if gamma!=1:check_inertia(m,a,b,gamma)
        n+=1
    print('exact root partitions for gamma <= 2:',n,'(also exact Sylvester inertia for gamma != 1)',flush=True)
    n=0
    for m,a,b,gamma in product(range(1,8),[R(-3,4),R(0),R(2)],[R(-1,2),R(1),R(4)],[R(5,2),R(3),R(7),R(30)]):
        F=kernel(m,a,b,gamma)
        assert F.degree()==2*m and F.LC()==1
        assert F.count_roots(R(-1,4),0)==m and F.count_roots(0,2)==m and F.gcd(F.diff()).degree()==0
        c=weights(m,a,b,gamma);c1=weights(m,a,b,gamma+1)
        for j in range(m+1):
            assert c1[j]*gamma*(2*m+a+b+1+gamma)==c[j]*(m-j+gamma)*(m+j+a+b+1+gamma)
        n+=1
    print('exact root partitions and coefficient shift for gamma > 2:',n,flush=True)

if __name__=='__main__':main()
