"""Exact source coefficients, Pfaffian counts, and Conjecture 19 formula checks.

Requires Python 3 and SymPy. Run directly; the rational telescoper imports Ps and n.
The two barred exponents in the published u(k) are rising factorials.
"""
import sympy as s
from fractions import Fraction
from itertools import product
from math import prod, factorial, gcd
from collections import Counter
from sympy.polys.rings import ring
from sympy import QQ

n=s.symbols('n')
Q0=137855872*n**11+2377384288*n**10+18238806776*n**9+81945774178*n**8+238738633847*n**7+471293180347*n**6+638861237719*n**5+588363536007*n**4+354332674386*n**3+128320688700*n**2+23068181160*n+1077753600
Q1=9113927409664*n**19+166164038596608*n**18+1357324488921088*n**17+6541981632511232*n**16+20586994844739808*n**15+44061606220301336*n**14+64302800289940820*n**13+61042725728660150*n**12+30740208891967721*n**11-3351043407516635*n**10-17410620603191989*n**9-12634296322883951*n**8-4487751704725767*n**7-793918042456325*n**6-54713722756179*n**5+42448206362469*n**4+50327965592874*n**3+21777752002716*n**2+4014999151560*n+257403484800
Q2=717088749346816*n**21+14962008250398720*n**20+139665528127686656*n**19+760770273998231808*n**18+2616700630350746208*n**17+5556799141672247640*n**16+5462710847171622988*n**15-6080171043591548610*n**14-31771892184486994333*n**13-54791308745183340309*n**12-46634308960957698567*n**11-1215620047630796049*n**10+48833460779191449763*n**9+65692918122110754573*n**8+47097079083848116511*n**7+19628106098287909191*n**6+3499276436019940446*n**5-850259283025327524*n**4-685802053101717288*n**3-180089041888657440*n**2-22603977271411200*n-1104708217536000
Q3=137855872*n**11+860969696*n**10+2047036856*n**9+2032587274*n**8-24192441*n**7-1894061166*n**6-1671661480*n**5-524330624*n**4+36004789*n**3+62751860*n**2+13865604*n+927360
P0=25*(2*n-1)**2*(2*n+1)*(4*n-1)*(4*n+1)*(5*n+1)*(5*n+2)*(5*n+3)*(5*n+4)*(5*n+6)*(5*n+7)*(5*n+8)*(5*n+9)*Q0
P1=-15*(2*n+1)*(5*n+6)*(5*n+7)*(5*n+8)*(5*n+9)*Q1
P2=-(n+2)**2*(2*n+3)*Q2
P3=3*(n+2)**2*(2*n+3)*(2*n+5)**2*(3*n+7)*(3*n+8)*(4*n+9)*(4*n+11)*(n+3)**4*Q3
Ps=[P0,P1,P2,P3]

T=25216*n**8+9888*n**7-14496*n**6+11208*n**5+23832*n**4+7383*n**3-1522*n**2-939*n-90
u=8*T/((2*n-1)*(4*n-1)*prod(3*n+j for j in range(1,4))*prod(4*n+j for j in range(1,5)))
v=(3*n+1)*(3*n+2)*(4*n+3)*Q3/((n+1)**2*(n+2)**2*(2*n-1)*(2*n+1)*(2*n+3)*T*T.subs(n,n+1))

def matchings(v):
    if not v:
        yield 1,[]
    else:
        i=v[0]
        for k,j in enumerate(v[1:],1):
            for sign,pairs in matchings(v[1:k]+v[k+1:]):
                yield sign*(-1)**(k-1),[(i,j)]+pairs

def rational_term(m,n,ab):
    z=Fraction(0)
    for sign,pairs in matchings(list(range(1,m+1+(m%2)))):
        d=[0]*(m+1);k=0
        for i,j in pairs:
            if j>m:continue
            val=ab[k];k+=1
            for l in range(i,j):d[l]+=val
        z+=Fraction(sign,prod(n*j+d[j] for j in range(1,m+1)))
    return z

def S(m,n):
    if n==1:return 1
    p=n-1
    c=[Fraction(1)]+[Fraction(2*(-1)**i*factorial(p)**2,factorial(p-i)*factorial(p+i)) for i in range(1,n)]
    z=sum(prod(c[i] for i in ab)*rational_term(m,n,ab) for ab in product(range(n),repeat=m//2))
    ans=z*Fraction(factorial(m*n),factorial(p)**m)
    assert ans.denominator==1
    return ans.numerator

def shifted(m,n):
    states={(0,)*m:1}
    for _ in range(m*n):
        nxt={}
        for a,val in states.items():
            for i,b in enumerate(a):
                if b==n or (i and a[i-1]<min(n,b+2)):continue
                z=a[:i]+(b+1,)+a[i+1:]
                nxt[z]=nxt.get(z,0)+val
        states=nxt
    return states[(n,)*m]

def check_kernel():
    # Homogeneous degree -5, so check q=1 over QQ(a,b).
    # Construct one explicit polynomial common denominator.
    R,a,b=ring('a,b',QQ)
    terms=[]
    def term(c,keys):
        ds=[];c=QQ(c)
        for x,y,z in keys:
            g=gcd(gcd(abs(x),abs(y)),abs(z));assert g
            if x==0 and y==0:c/=z;continue
            c/=g;ds.append((x//g,y//g,z//g))
        terms.append((c,Counter(ds)))
    for sign,pairs in matchings(list(range(1,7))):
        for swap in range(2):
            d=[[0,0,j] for j in range(6)];k=swap
            for i,j in pairs:
                if j==6:continue
                for l in range(i,j):d[l][k]+=1
                k=1-k
            term(QQ(sign,2),d[1:])
    for c,bb in [(QQ(-2,15),4),(QQ(2,15),-2),(QQ(3,40),3),(QQ(-3,40),-1)]:
        term(-c,[(1,1,2),(0,1,bb)])
    for k,rows in enumerate([[(QQ(-3,40),3),(QQ(1,30),2)],[(QQ(2,15),4),(QQ(1,30),1)],[(QQ(3,40),-1),(QQ(-3,40),1)],[(QQ(-2,15),-2),(QQ(2,15),2)]],1):
        for c,bb in rows:term(-c,[(1,0,k),(0,1,bb)])
    D=Counter()
    for c,ds in terms:D|=ds
    assert not sum((c*prod((x*a+y*b+z)**k for (x,y,z),k in (D-ds).items()) for c,ds in terms),R.zero)
    print('Pfaffian rational kernel decomposition verified')

def check_formula():
    r=s.cancel(-u.subs(n,n+1)/u*prod(5*n+j for j in range(1,6))/(prod(3*n+j for j in range(1,4))*(n+1)**2))
    t=s.cancel(-v.subs(n,n+1)/v*prod(3*n+j for j in range(1,4))/(n+1)**3)
    r1=r.subs(n,n+1)
    for expr in [sum(Ps),P1+(1+r)*P2+(1+r+r*r1)*P3,r*P2+(r+r*r1*(1+t))*P3]:
        assert s.cancel(expr)==0
    print('explicit nested-sum recurrence verified')
    for poly in [T,Q3]:
        coeff=s.Poly(poly.subs(n,n+1),n).all_coeffs();assert min(coeff)>0
    print('positive denominators and leading recurrence coefficient for n>=1')

def run():
    check_formula()
    check_kernel()
    A=[S(5,j) for j in range(1,33)]
    assert A[:3]==[1,1,16]
    for j in range(1,30):
        assert sum(P.subs(n,j)*A[j+i-1] for i,P in enumerate(Ps))==0
    print('finite recurrence range n=1,...,29 verified')
    for m in range(2,7):
        for j in range(2,9):
            assert S(m,j)==shifted(m,j)
    print('35 independent row-word count checks passed')
    for j in range(1,4):
        z=1-s.Rational(27,4)*sum((-1)**k*u.subs(n,k)*s.Rational(factorial(5*k),factorial(3*k)*factorial(k)**2)*sum((-1)**i*v.subs(n,i)*s.Rational(factorial(3*i),factorial(i)**3) for i in range(1,k)) for k in range(1,j))
        assert z==A[j-1]
    print('nested sum initial values verified')

if __name__=='__main__':run()
