"""Exact all-r non-tie proof: a Runge auxiliary integer polynomial, Taylor remainder
bounds by coefficient sums, and a finite modular-sieve/binary-search remainder.
Requires Python 3 and SymPy 1.14.0. No floating point or unbounded search.
"""
from fractions import Fraction as F
from math import ceil
import sympy as s
r,l,x,y=s.symbols('r l x y')
Q=16*l**4+(32*r**2+64*r)*l**3+(12*r**4+36*r**3-36*r**2-96*r-64)*l**2-(12*r**5+84*r**4+192*r**3+164*r**2+100*r)*l-(3*r**7+24*r**6+75*r**5+108*r**4+78*r**3+36*r**2)
P=4240*l**3*r-44192*l**3+6360*l**2*r**3-53568*l**2*r**2-94404*l**2*r+162936*l**2-3180*l*r**4+14064*l*r**3+164940*l*r**2+88424*l*r-40876*l-1590*r**6+7032*r**5+67629*r**4+134376*r**3+4962*r**2-25260*r-34748
B=512
M=16

def poly_power(a,b,lim):
    z=[F(1)]
    for _ in range(b):
        c=[F(0)]*min(lim+1,len(z)+len(a)-1)
        for i,u in enumerate(z):
            for j,v in enumerate(a[:len(c)-i]):c[i+j]+=u*v
        z=c
    return z

def taylor_certificate():
    H=s.Poly(s.expand(x**14*Q.subs({r:x**-2,l:y*x**-3})),x,y)
    G=s.Poly(s.expand(x**12*P.subs({r:x**-2,l:y*x**-3})),x,y)
    Hdict={tuple(k):F(v) for k,v in H.terms()}
    assert H.eval(x,0).as_expr()==12*y*y-3
    # Bound H-H(0,y), H_y-24y for x<=1/B and 1/3<=y<=2/3.
    e0=sum(abs(c)*F(1,B)**i for (i,j),c in Hdict.items() if i)
    e1=sum(abs(c)*j*F(1,B)**i for (i,j),c in Hdict.items() if i)
    assert e0<F(1) and e1<F(1)
    # Taylor coefficients of the positive root, determined by H_y(0,1/2)=12.
    a=[F(1,2)]
    for n in range(1,M+1):
        powrs={j:poly_power(a,j,n) for j in range(5)}
        c=sum(v*powrs[j][n-i] for (i,j),v in Hdict.items() if 0<=n-i<len(powrs[j]))
        a.append(-c/12)
    assert sum(abs(c)*F(1,B)**i for i,c in enumerate(a) if i)<F(1,6)
    Y=s.Poly(sum(s.Rational(c.numerator,c.denominator)*x**i for i,c in enumerate(a)),x)
    # Exact univariate polynomial substitutions, via Poly arithmetic not expanded powers.
    X=s.Poly(x,x)
    def subst(Fxy):
        result=s.Poly(0,x)
        powers={j:Y**j for j in range(Fxy.degree(y)+1)}
        for (i,j),v in Fxy.terms():result+=v*X**i*powers[j]
        return result
    def abs_tail(R,start):
        assert all(i>=start for (i,),c in R.terms() if c)
        return sum(abs(F(c))*F(1,B)**(i-start) for (i,),c in R.terms())
    HH=subst(H);GG=subst(G)
    C_H=ceil(abs_tail(HH,M+1))
    C_G=ceil(abs_tail(GG,14))
    C_D=sum(j*abs(int(c)) for (i,j),c in G.terms())
    # H_y>7 and G_y bounded by C_D on the rectangle; mean-value theorem.
    bound=F(C_G,B**2)+F(C_D*C_H,7*B**(M+1-12))
    assert bound<F(1,2), (C_H,C_G,C_D,bound)
    # P = (l^3-l)(r+1)+1 mod 3, hence never 0 at integers.
    assert s.Poly(P-(l**3-l)*(r+1)-1,r,l,modulus=3).is_zero
    print('Taylor coefficients:',a)
    print('H nonconstant error <1; derivative error <1; Taylor root residual <=',C_H,'x^17')
    print('G Taylor residual <=',C_G,'x^14; G_y <=',C_D)
    print('upper bound |P|:',bound,'<1/2')
    print('mod-3 obstruction verified')

# Horner coefficients in l, exact integer arithmetic.
def coeff(r):
    r2=r*r;r3=r2*r;r4=r2*r2;r5=r4*r;r6=r3*r3;r7=r6*r
    return (16,32*r2+64*r,12*r4+36*r3-36*r2-96*r-64,-12*r5-84*r4-192*r3-164*r2-100*r,-3*r7-24*r6-75*r5-108*r4-78*r3-36*r2)
def evalq(c,l):
    z=0
    for a in c:z=z*l+a
    return z

def finite_certificate():
    # Confirm the hand-coded integer Horner polynomial matches Q identically.
    assert s.Poly(sum(c*l**(4-i) for i,c in enumerate(coeff(r)))-Q,r,l).is_zero
    primes=[5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79]
    allowed={p:{a for a in range(p) if any(evalq(coeff(a),b)%p==0 for b in range(p))} for p in primes}
    # Every integer zero of Q survives every residue filter.
    tested=0
    for k in range(1,B*B):
        if any(k%p not in allowed[p] for p in primes):continue
        c=coeff(k); lo=2; hi=4
        assert evalq(c,lo)<0
        while evalq(c,hi)<0:hi*=2
        # unique positive root by one coefficient sign change (proved in text).
        while hi-lo>1:
            mid=(lo+hi)//2
            if evalq(c,mid)<0:lo=mid
            else:hi=mid
        assert evalq(c,hi)>0, (k,hi)
        tested+=1
    print('finite r range 1..',B*B-1,'; sieve survivors',tested,'; all strict crossings PASS')

if __name__=='__main__':
    taylor_certificate();finite_certificate()
