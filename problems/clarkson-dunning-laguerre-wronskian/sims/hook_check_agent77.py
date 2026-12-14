"""Exact corroboration of hook Wronskian derivative, discriminant and real-zero census."""
import sympy as s
from functools import lru_cache
x,t=s.symbols('x t')
@lru_cache(None)
def lag(n,alpha):
    p,q=s.Integer(1),x-alpha-1
    if n==0: return p
    for k in range(1,n): p,q=q,s.expand((x-2*k-alpha-1)*q-k*(k+alpha)*p)
    return q

def uv(a,b,beta):
    return s.expand((-1)**a*lag(a,-beta).subs(x,-x)), lag(b,beta)

def expr(a,b,beta):
    u,v=uv(a,b,beta)
    return s.expand(x*(s.diff(u,x)*v-u*s.diff(v,x))+(x-beta)*u*v)

def literal(a,b,beta):
    degrees=list(range(1,a+1))+[a+b+1]
    L=[lag(k,beta-a-1) for k in degrees]
    return s.Poly(s.expand(s.wronskian(L,x)),x).monic().as_expr()

def census(a,b,beta):
    if beta<0:
        p,n,o=census(b,a,-beta);return n,p,o
    if beta==0:return b,a,1
    if beta.is_integer and beta<=a:
        k=int(beta);return b,a-k,k+1
    k=min(a,int(s.floor(beta)))
    return b+1-k%2,a-k,0

literal_count=disc_count=real_count=0
for a in range(5):
    for b in range(5):
        u,v=uv(a,b,t);Q=expr(a,b,t);N=a+b+1
        assert s.expand(s.diff(Q,x)-N*u*v)==0
        R=s.resultant(u,v,x)
        assert s.degree(R,t)==a*b//2
        assert s.expand(Q-literal(a,b,t))==0
        literal_count+=1
        pref=N**N*s.prod(j**j*(j-t)**j for j in range(1,a+1))*s.prod(j**j*(j+t)**j for j in range(1,b+1))
        assert s.expand(s.discriminant(Q,x)-pref*R**2)==0
        disc_count+=1
        for i in range(-2*b-7,2*a+8):
            beta=s.Rational(i,2)
            pol=s.Poly(Q.subs(t,beta),x)
            pos,neg,zero=census(a,b,beta)
            q=pol
            while q.eval(0)==0:q=q.exquo(s.Poly(x,x))
            assert pol.degree()-q.degree()==zero,(a,b,beta,'zero')
            assert q.count_roots(0,s.oo)==pos,(a,b,beta,'pos',q,pos)
            assert q.count_roots(-s.oo,0)==neg,(a,b,beta,'neg',q,neg)
            real_count+=1
print(literal_count,disc_count,real_count,'PASS')
