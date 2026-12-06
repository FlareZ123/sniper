"""Exact rational diagnostics for the frustum capacity formulas.

The analytic proof does not depend on these finite tests. Interior roots are
represented by choosing a rational cut z and setting s=1/h(z); this yields
exact rational checks of the nonlinear phase without approximating a root.
"""
from fractions import Fraction as F


def moments(n, a, b):
    return ((b**n-a**n)/n, (b**(n+1)-a**(n+1))/(n+1))


def side(n, s, a, b):
    return (s*(b**(n-1)-a**(n-1)), (n-1)*s*(b**n-a**n)/n)


def fgh(n, z):
    f = n+1-sum(z**k for k in range(n+1))
    g = n-sum(z**k for k in range(n))
    fp = -sum(k*z**(k-1) for k in range(1,n+1))
    gp = -sum(k*z**(k-1) for k in range(1,n))
    h = (f*gp/fp-g)/n
    return f,g,fp,gp,h


def call(n,s,z):
    f,g,_,_,_=fgh(n,z)
    return f/((n+1)*(n+s*g))


def put(n,s,a,z):
    m,j=moments(n,a,z)
    e,k=side(n,s,a,z)
    den=a**(n-1)*(z-a)+z*e-k
    return (z*m-j)/den


def phase(n,a):
    m,j=moments(n,a,F(1))
    mean=j/m
    sstar=(1+a**n-mean*(1+a**(n-1)))/(mean*(1-a**(n-1))-(n-1)*m)
    scrit=1/fgh(n,a)[-1]
    return sstar,scrit


def call_of_piece(n,s,lam,a,b,z):
    if z>=b: return F(0)
    lo=max(a,z)
    m,j=side(n,s,lo,b)
    return lam*(j-z*m)


def source_call(n,a,b,z):
    if z>=b: return F(0)
    lo=max(a,z)
    m,j=moments(n,lo,b)
    return j-z*m


def checks(n,a,s,lam,cut=None,regime='P'):
    m,j=moments(n,a,F(1))
    e,k=side(n,s,a,F(1))
    assert lam>=m/(e+a**(n-1)+1)
    if regime=='P':
        low=lam*a**(n-1); top=m-low-lam*e
        assert 0<=top<=lam
        assert j==a*low+top+lam*k
        law=lambda z: low*max(F(0),a-z)+top*max(F(0),1-z)+call_of_piece(n,s,lam,a,F(1),z)
    elif regime=='A':
        top=lam; low=m-top-lam*e
        assert 0<=low<=lam*a**(n-1)
        assert j==a*low+top+lam*k
        law=lambda z: low*max(F(0),a-z)+top*max(F(0),1-z)+call_of_piece(n,s,lam,a,F(1),z)
    else:
        assert cut is not None and a<cut<1
        m1,j1=moments(n,cut,F(1)); e1,k1=side(n,s,cut,F(1))
        assert m1==lam*(1+e1)
        assert j1==lam*(1+k1)
        assert lam*(n-1)*s>=cut
        law=lambda z: source_call(n,a,cut,z)+lam*max(F(0),1-z)+call_of_piece(n,s,lam,cut,F(1),z)
    for i in range(1,20):
        z=a+(1-a)*F(i,20)
        assert law(z)>=source_call(n,a,F(1),z)
        assert put(n,s,a,z)<=lam
        assert call(n,s,z)<=lam
    return 57


def main():
    phase_count=nonlinear_count=hinge_count=0
    for n in range(2,13):
        for a in map(lambda i:F(i,10),range(10)):
            star,crit=phase(n,a)
            assert 1<star<=crit
            assert (star==crit)==(a==0)
            assert put(n,star,a,F(1))==call(n,star,a)
            for s in ((1+star)/2,star,(star+crit)/2,crit):
                p=put(n,s,a,F(1));q=call(n,s,a)
                regime='P' if p>=q else 'A'
                hinge_count+=checks(n,a,s,max(p,q),regime=regime)
                phase_count+=1
            for i in range(1,8):
                z=a+(1-a)*F(i,8)
                f,g,fp,gp,h=fgh(n,z)
                s=1/h
                assert s>crit
                lam=call(n,s,z)
                assert lam==fp/((n+1)*s*gp)
                assert lam>put(n,s,a,F(1))
                hinge_count+=checks(n,a,s,lam,z,'N')
                nonlinear_count+=1
    print('PASS:',phase_count,'affine/flat regimes;',nonlinear_count,'exact nonlinear roots;',hinge_count,'rational hinge checks')


if __name__=='__main__':main()
