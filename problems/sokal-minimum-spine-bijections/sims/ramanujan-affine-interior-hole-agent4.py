"""Exact rational diagnostics for the depth-two missing-column tangent theorem.
Requires Python 3 and SymPy. Not a finite-search proof of the theorem.
"""
from math import comb, factorial as f
from functools import lru_cache
import sympy as sp
x=sp.Symbol('x')
P=lambda v:sp.Poly(v,x,domain=sp.QQ)
Z=P(0)
Q=sp.Rational
@lru_cache(None)
def R(n):
    return P(1) if n==0 else R(n-1)*P(x+n-1)
@lru_cache(None)
def U(n): return R(n)*Q(1,f(n))
@lru_cache(None)
def C(n): return sum((f(j-1)*R(n-j) for j in range(1,n+1)),Z)
def lag(n,s): return [(-1)**(n-k)*comb(n,k)*R(n-k).shift(s+k) for k in range(n+1)]
def boundary(r,n,s):
    return sum((a*b*C(s+j+k) for j,a in enumerate(lag(r,s)) for k,b in enumerate(lag(n,s))),Z)*Q((-1)**(r-n+1),f(r)*f(n))
def B(r,n):
    return sum((U(m)*U(k)*Q(f(r-1-k)*f(n-1-m+k),(m+1)*f(n-1-m)*f(r)) for m in range(n) for k in range(r-n+m+1)),Z)
def A(r,n):
    return sum((U(k)*Q(f(r-1-k)*f(n+k),f(n)*f(r)) for k in range(r-n)),Z)
def W(n,t,m): return f(n+t-m)//f(n-m)
def D(n,t): return sum((W(n,t,m)*U(m)*U(m+2) for m in range(n+1)),Z)
def Qoff(n,t):
    r=n+2
    return sum((W(r,t,k)*Q(comb(n-m+k-1,k),comb(r,k)*(m+1))*U(k)*U(m) for k in range(t+1,r) for m in range(max(0,k-2),n)),Z)
def Qdiag(n,t):
    return sum((W(n,t,k)*Q(comb(n-m+k-1,k),comb(n,k)*(m+1))*U(k)*U(m) for k in range(t+1,n) for m in range(k,n)),Z)
def Poff(n,t):
    if t==1:return Q(2*(n+1),n+2)*U(2)
    return sum((W(n,t,m)*U(m)*U(m+2) for m in range(min(n,t-2)+1)),Z)
def Zunmatched(n,t):
    z=Z
    if 1<=t<=n:z+=Q(f(n+1),(n+2)*t*f(n-t))*U(t-1)*U(t+1)
    if 0<=t<=n-1:z+=Q(f(n),(n+2)*(t+1)*f(n-t-1))*U(t)*(U(t+1)+U(t+2))
    return z
def ge(a,b=Z):return all(c>=0 for c in (a-b).all_coeffs())
def pair(n,t):
    N=n+t+1;beta=P((x+N)*(x+N+1))*Q(1,2)
    p=Z
    for k in range(t+1,n):
        for m in range(k,n):
            c=Q((n+t-k+1)*(n+t-k+2),(n+1)*(n+2))
            a=beta-P(c)
            if k==m:
                a-=P(x+m)*Q(n*(n+t-m+1),(n+1)*(n+2)*(m+1))
                a-=P((x+m)*(x+m+1))*Q(n,(n+2)*(m+1)*(m+2))
            assert ge(a) and ge(beta,a),(n,t,k,m,a)
            p+=a*W(n,t,k)*Q(comb(n-m+k-1,k),comb(n,k)*(m+1))*U(k)*U(m)
    assert p==beta*Qdiag(n,t)-Qoff(n,t)+Zunmatched(n,t),(n,t,'pair')

def check(n,s):
    r=n+2; N=n+s; c=Q(n+1,n+2); beta=P((x+N)*(x+N+1))*Q(1,2)
    a=A(r,n);b=B(r,n)
    assert a==P(1+x)*Q(1,r)
    if s==0:
        assert boundary(r,n,0)==a+P(x-1)*b
        bd=B(n,n);p=Z
        for m in range(n):
            for k in range(m+1):
                k0=Q(f(n-1-k)*f(n-1-m+k),(m+1)*f(n-1-m)*f(n))
                v=beta-P(Q((n-k)*(n+1-k),(n+1)*(n+2)))
                if k==m:
                    v-=P(x+m)*Q(n*(n-m),(n+1)*(n+2)*(m+1))
                    v-=P((x+m)*(x+m+1))*Q(n,(n+2)*(m+1)*(m+2))
                assert ge(v) and ge(beta,v)
                p+=v*k0*U(k)*U(m)
        assert p==beta*bd-b
        w=U(n)
        assert ge(beta*(w.diff()-P(w.diff().eval(0))),P(x)*w*Q(1,2)+P(x)*Q(1,r))
    else:
        t=s-1
        assert P(x)*a.shift(1)+P(x*x)*b.shift(1)-D(n,0)==P(x)*c+P(x-1)*Qoff(n,0),(n,'first telescope')
        for j in range(1,t+1):
            assert P(x*x)*Qoff(n,j-1).shift(1)-D(n,j)==-Poff(n,j)+P(x-1)*Qoff(n,j),(n,j,'telescope')
        bb=c*R(s)-sum((R(h)*Poff(n,t-h).shift(h) for h in range(s-1)),Z)+P(x-1)*Qoff(n,t)
        assert bb==boundary(r,n,s),(n,s,'boundary')
        pair(n,t)
        scale=Q(f(n),f(n+t));w=R(N)*Q(1,f(N-1))
        budget=P(x+N+1)*Q(N-1,2)*w
        assert ge(beta*(w.diff()-P(w.diff().eval(0))),budget)
        assert ge(budget,P(x)*w*Q(1,2)+scale*c*R(s)+P(x)*scale*Zunmatched(n,t)),(n,s,'budget')
    w=R(N)*Q(1,f(n))
    diag=(s+2*n)*w+P(1-x)*w.diff()+boundary(n,n,s) # boundary sign=-1 at d=0
    assert ge(beta*diag+P(1-x)*w*Q(1,2)-boundary(r,n,s)),(n,s,'final')

if __name__=='__main__':
    count=0
    for n in range(2,10):
        for s in range(0,12):
            check(n,s);count+=1
        print('PASS n=',n,flush=True)
    print('PASS',count,'exact cases')
