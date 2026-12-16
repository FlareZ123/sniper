from fractions import Fraction as F
from math import comb
import sympy as S
x,t=S.symbols('x t')
def rising(a,k):
    p=F(1)
    for i in range(k): p*=a+i
    return p
def fall(k): return S.prod(x-i for i in range(k))
def inverse(a,l,m,s):
    return S.Poly(sum(S.Rational(comb(m,j)*s**(m-j)/rising(a,l+j))*fall(l+j) for j in range(m+1)),x)
def image(a,b,l,m,s):
    return S.Poly(sum(S.Rational(comb(m,j)*s**(m-j)*rising(b,l+j)/rising(a,l+j))*t**(l+j) for j in range(m+1)),t)
def admissible(q):
    sq=q.sqf_part()
    return sq.count_roots(-1,0)==sq.degree()
def predicted(a,b,m):
    d=b-a
    return m<=1 or (d>=0 and (d.denominator==1 or d>=m-2))
count=0
for n in range(2,9):
    for l in range(n-1):
        if l==0 and n%2: continue
        m=n-l
        for a in (F(1,3),F(1),F(7,3)):
            s=F(1,1000)
            while True:
                p=inverse(a,l,m,s)
                if p.count_roots(0,S.oo)==n: break
                s/=2
            for b in sorted(set([a/2,a]+[a+F(j,2) for j in range(1,2*m+1)])):
                q=image(a,b,l,m,s)
                assert admissible(q)==predicted(a,b,m),(a,b,l,m,s,q)
                count+=1
print('exact restricted symbol witness cases',count)
for l,m in [(1,3),(0,4)]:
    a=F(1);s=F(1,1000)
    p=inverse(a,l,m,s)
    print('l,m',l,m,'P=',p.as_expr(),'nonnegative roots',p.count_roots(0,S.oo))
