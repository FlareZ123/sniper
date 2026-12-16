"""Exact polynomial witnesses for Johnson/Kneser graphs on unordered pairs.
No numerical roots are used. SymPy supplies polynomial arithmetic only.
"""
import sympy as s
from functools import lru_cache
z,w,X=s.symbols('z w X')

@lru_cache(None)
def c(k):
    if k==0:return s.Integer(2)
    if k==1:return z
    return s.expand(z*c(k-1)-c(k-2))
@lru_cache(None)
def a(k):
    return s.expand(k+sum((k-j)*c(j) for j in range(1,k)))
@lru_cache(None)
def v(k):
    if k==0:return s.Integer(1)
    if k==1:return z
    return s.expand(z*v(k-1)-v(k-2))
@lru_cache(None)
def u(k):
    return s.expand(1+sum(c(j) for j in range(1,k+1)))

def primitive(p):
    q=s.Poly(p,z,w,domain=s.QQ)
    _,q=q.clear_denoms(convert=True)
    _,q=q.primitive()
    return q if q.LC()>0 else -q

def witnesses(n):
    assert n>=5
    h=n//2
    if n%2:
        A=-(z+2)**h*v(h-1)**(n-1)
        B=u(h)**n
    else:
        A=-u(h-1)**(n-1)
        B=(z+2)**h*v(h-1)**n
    A,B=s.Poly(A,z),s.Poly(B,z)
    N=n*(n-1)//2
    assert A.degree()==N-(n-1) and B.degree()==N
    assert s.gcd(A,B).degree()==0
    az,cz=a(n),a(n-1)
    aw,cw=az.subs(z,w),cz.subs(z,w)
    bz,bw=1-az-cz,1-aw-cw
    R=(az*cw-aw*cz)**2-(az*bw-aw*bz)*(bz*cw-bw*cz)
    J=primitive(s.Poly(R,z,w).exquo(s.Poly((z-w)**2,z,w)).as_expr())
    D=s.Poly(A.as_expr()*B.as_expr().subs(z,w)-B.as_expr()*A.as_expr().subs(z,w),z,w,domain=s.QQ)
    K=primitive(D.exquo(s.Poly(z-w,z,w,domain=s.QQ)).exquo(J.set_domain(s.QQ)).as_expr())
    assert (J.degree(z),J.degree(w))==(2*(n-2),)*2
    assert (K.degree(z),K.degree(w))==((n-2)*(n-3)//2,)*2
    for p in (J,K):
        assert p.as_expr().subs({z:w,w:z},simultaneous=True)==p.as_expr() or s.expand(p.as_expr().subs({z:w,w:z},simultaneous=True)-p.as_expr())==0
        assert p.as_expr().subs(w,z)!=0
    return A,B,J,K

if __name__=='__main__':
    for n in range(5,11):
        A,B,J,K=witnesses(n)
        print(n,A.degree(),B.degree(),J.degree(z),K.degree(z),len(J.terms()),len(K.terms()),flush=True)
        if n==5:
            print('A=',A.as_expr(),'B=',B.as_expr())
            print('J=',J.as_expr())
            print('K=',K.as_expr())
