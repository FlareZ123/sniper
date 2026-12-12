# Exact independent diagnostics for Agent 92's all-orders shift-two theorem.
import sympy as s
from math import factorial, comb
from fractions import Fraction
x=s.symbols('x')
for m in range(1,21):
    q=sum(comb(m,k)*factorial(2*m-k)//factorial(m)*x**k for k in range(m+1))
    r=s.expand((x+m)*q-x*s.diff(q,x))
    assert s.expand(r-(-1)**(m+1)*factorial(m+1)*s.assoc_laguerre(m+1,-2*m-1,x))==0
    W=s.expand(s.diff(r,x)*q-r*s.diff(q,x))
    S=s.expand(q*q.subs(x,-x))
    T=s.expand(s.diff(q,x)*q.subs(x,-x)-q*s.diff(q.subs(x,-x),x))
    assert s.expand(T-S+(-1)**m*x**(2*m))==0
    target=sum((-1)**(m-k)*comb(2*k,k)*factorial(m+k)//factorial(m-k)*x**(2*m-2*k) for k in range(m+1))
    assert s.expand(S-target)==0
    a=[int(v) for v in s.Poly(W,x).all_coeffs()]
    L=(len(a)+1)//2
    a0=list(map(Fraction,a[::2]));a1=list(map(Fraction,a[1::2]));a1 += [Fraction(0)]*(L-len(a1))
    assert a0[0]>0 and a1[0]>0
    for _ in range(2,len(a)):
        a2=[(a1[0]*a0[j+1]-a0[0]*a1[j+1])/a1[0] for j in range(L-1)]+[Fraction(0)]
        assert a2[0]>0,(m,a2[0]);a0,a1=a1,a2
    def moment(j):return sum(comb(m,k)*factorial(2*m-1+j-k)*x**k for k in range(m+1))
    M=s.expand(moment(0)*moment(2)-moment(1)**2)
    lead=s.Poly(M,x).LC()
    assert s.expand(M-lead*W)==0,m
    print('PASS m',m,flush=True)
