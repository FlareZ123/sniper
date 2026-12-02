"""Exact arithmetic replay of the finite algebra in Agent 6's affine-fiber note.
No external dependencies. Not a finite Hankel test of the original conjecture.
"""
from fractions import Fraction as F
from math import comb, factorial, prod


def rising(x, n):
    if n < 0:
        return 1 / rising(x + n, -n)
    return prod((x + j for j in range(n)), start=F(1))


def binom_poly(x, n):
    return prod((x - j for j in range(n)), start=F(1)) / factorial(n)


def deficit_rows(h, N):
    c = h - 1
    rows = [[1]]
    for n in range(1, N + 1):
        rows.append([sum((h*n+1+l-r)*comb(n-l+r,r)*rising(c,r)*rows[-1][l-r]
                         for r in range(l+1) if l-r < len(rows[-1]))
                     for l in range(n+1)])
    return rows


def polynomials(n):
    # P[l][j](n) for h=4; exact polynomial representation, not a fit in the proof.
    return [
        [F(1)],
        [(3*n-2)*(4*n+5)/F(7), F(10,7)],
        [(4*n+5)*(90*n**3-99*n**2-67*n+342)/F(245),
         20*(2*n+3)*(3*n-10)/F(49), F(258,49)],
        [(4*n+5)*(4680*n**5-11934*n**4-2605*n**3+56615*n**2-100446*n-170352)/F(22295),
         2*(2*n+3)*(180*n**3-1113*n**2+1157*n+6230)/F(343),
         774*(n-6)*(4*n+7)/F(343), F(24)]
    ]


def test_first_fiber():
    count=0
    for h in range(2, 14):
        c=h-1; beta=F(h+1,h); d=h+1
        rows=deficit_rows(h,18)
        u2=d*(2*h+1)
        for k in range(17):
            b=rows[k+1][1]
            m=factorial(k)*b
            expect=(((c*(k+1)-2)*factorial(k)*h**(k+2)*rising(beta,k+2))
                   +2*d*(h+2)*factorial(k)*h**k*rising(2*beta,k))/F(2*h-1)
            assert m==expect
            q=m/F(factorial(k+2)*h**k*rising(2*beta,k))
            # Beta-density partial fractions before the cancellation at x=0.
            e=rising(beta+1,k)/rising(2*beta,k)
            expected_q=u2/F((2*h-1)*(beta+1))*(
                (c-2*beta/F(k+1)+beta/F(k+2))*e
                 +2*(2*beta-1)/F((k+1)*(k+2)))
            assert q==expected_q
            count+=1
    return count


def test_polynomial_decomposition():
    h=4;c=3
    a=lambda j:1+F(j+1,h)
    # Each difference is a polynomial of degree at most 2(l-j)+1.
    # Exact equality at degree+1 distinct points proves it identically.
    checked=0
    for l in range(1,4):
        assert sum(polynomials(0)[l])==0
        for j in range(l+1):
            for n in range(2*(l-j)+2):
                lhs=(n+a(j)-1)*polynomials(n)[l][j]-(n+a(l)-1)*polynomials(n-1)[l][j]
                rhs=sum((n+a(l-r)-1)*binom_poly(n-l+r,r)*rising(c,r)*polynomials(n-1)[l-r][j]
                        for r in range(1,l-j+1))
                assert lhs==rhs,(l,j,n,lhs,rhs)
                checked+=1
            if j<l:
                assert polynomials(-a(j))[l][j]==0
            else:
                assert polynomials(0)[l][j]>0
        for n in range(-1,l):
            assert sum(rising(a(j),n)*polynomials(n)[l][j] for j in range(l+1))==0
    # Supplementary recurrence check at positive integers.
    rows=deficit_rows(4,24)
    for n in range(25):
        for l in range(min(n,3)+1):
            assert rows[n][l]==4**n*sum(rising(a(j),n)*polynomials(n)[l][j] for j in range(l+1))
    return checked


def derivative_by_interpolation(l,j,n):
    # Interpolate the polynomial at degree+1 integer points and differentiate
    # Lagrange basis exactly, including evaluation at interpolation nodes.
    deg=2*(l-j)
    ans=F(0)
    for i in range(deg+1):
        den=prod(i-t for t in range(deg+1) if t!=i)
        for r in range(deg+1):
            if r==i: continue
            num=prod(n-t for t in range(deg+1) if t!=i and t!=r)
            ans+=polynomials(i)[l][j]*F(num,den)
    return ans


def derivative_form(l,n):
    # Triples represent rational + coefficient*pi + coefficient*log(2).
    # Euler's constant cancels since the function value is zero.
    psi=[(F(4),F(-1,2),F(-3)),(F(2),F(0),F(-2)),
         (F(4,3),F(1,2),F(-3)),(F(1),F(0),F(0))]
    result=[F(0)]*3
    for j in range(l+1):
        a=1+F(j+1,4);r=rising(a,n);p=polynomials(n)[l][j]
        result[0]+=r*(derivative_by_interpolation(l,j,n)+p*(psi[j][0]+sum(1/(a+i) for i in range(n))))
        for i in (1,2): result[i]+=r*p*psi[j][i]
    return tuple(result)


def atan_bounds(x, N):
    s=sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(N)), start=F(0))
    t=s+(-1)**N*x**(2*N+1)/F(2*N+1)
    return min(s,t),max(s,t)


def signs():
    # Machin's identity and the atanh series give rigorous bounds.
    a,b=atan_bounds(F(1,5),12),atan_bounds(F(1,239),5)
    pi=(16*a[0]-4*b[1],16*a[1]-4*b[0])
    x=F(1,3);N=16
    lo=2*sum((x**(2*j+1)/F(2*j+1) for j in range(N)),start=F(0))
    log2=(lo,lo+2*x**(2*N+1)/F(2*N+1)/(1-x*x))
    def bounds(coeff):
        low=high=coeff[0]
        for q,(a,b) in zip(coeff[1:],(pi,log2)):
            low+=min(q*a,q*b);high+=max(q*a,q*b)
        return low,high
    f20=derivative_form(2,0)
    f30=derivative_form(3,0)
    f31=derivative_form(3,1)
    assert f20==(F(2493,245),F(-6,7),F(-600,49))
    assert f30==(F(-797798,22295),F(-198,7),F(8868,49))
    assert f31==(F(-12261257,89180),F(-729,14),F(20886,49))
    assert bounds(f20)[1]<-1
    assert bounds(f31)[1]<0
    assert bounds(tuple(-a-2*b for a,b in zip(f31,f30)))[0]>4
    return [tuple(float(t) for t in bounds(v)) for v in (f20,f30,f31)]


def obstructions():
    # Degree-two covariance calculations for shape shift and compact scaling.
    for d in range(2,20):
        vu=d*(d-1);vv=d*d*(3*d*d-3*d-1);cov=F(d*(4*d*d-4*d-1),2)
        assert vu*vv-cov*cov==-F(d*d*(2*d*d-2*d-1)**2,4)
    b=lambda n:F(30*factorial(3*n+4),factorial(5*n+6))
    assert b(2)*270-(b(1)*10)**2==F(-95,3171168)


if __name__=='__main__':
    print('first fiber identities:',test_first_fiber())
    print('polynomial identity evaluations:',test_polynomial_decomposition())
    print('certified derivative intervals (rounded for display):',signs())
    obstructions()
    print('exact algebra and obstruction checks passed')
