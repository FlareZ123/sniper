#!/usr/bin/env python3
"""Independent exact/numeric diagnostics; the manuscript's proofs are analytic."""
from math import comb, factorial, prod
from fractions import Fraction
import sympy as sp
import mpmath as mp


def H(d,n,k):
    if not 0<=k<=n: return 0
    a=Fraction(1)
    for j in range(d):
        a *= Fraction(factorial(n+j)*factorial(j),factorial(k+j)*factorial(n-k+j))
    assert a.denominator==1
    return a.numerator

def A(d,n): return sum(H(d,n,k) for k in range(n+1))
def B(n):
    if n==0: return 1
    v=Fraction(2*sum(comb(n+1,k-1)*comb(n+1,k)*comb(n+1,k+1) for k in range(1,n+1)),n*(n+1)**2)
    assert v.denominator==1
    return v.numerator

def check():
    count=0
    for n in range(31):
        assert A(3,n)==B(n+1)
        for k in range(-2,n+3):
            mat=sp.Matrix(3,3,lambda i,j: comb(n,k+i-j) if 0<=k+i-j<=n else 0)
            assert mat.det()==H(3,n,k)
            count+=1
    print('Exact determinant comparisons:',count)
    a,y,T=sp.symbols('a y T',real=True)
    w=a+sp.I*y
    D=27-18*(a*a+y*y)+8*(a**3-3*a*y*y)-(a*a+y*y)**2
    assert sp.expand(sp.discriminant(T**3-w*T**2+sp.conjugate(w)*T-1,T)+D)==0
    assert sp.expand(D-((3-a)**3*(a+1)-(2*a*a+24*a+18)*y*y-y**4))==0
    print('Cubic discriminant and root polynomial identity passed')

def rho(x):
    x=mp.mpf(x)
    if not -1<x<8: return mp.mpf('0')
    b=2-5*x-x*x/4+2*(1+x)**mp.mpf('1.5')
    v=2-5*x-x*x/4-2*(1+x)**mp.mpf('1.5')
    if x>0: b=-x*(8-x)**3/(16*v)  # stable quadratic root near x=8
    if v>=0:
        l=b-v
        f=lambda t: 2*l*l*(mp.sin(t)*mp.cos(t))**2/mp.sqrt(v+l*mp.sin(t)**2) if t else mp.mpf('0')
    else:
        f=lambda t: 2*b*mp.cos(t)**2*mp.sqrt(b*mp.sin(t)**2-v)
    return mp.quad(f,[0,mp.pi/4,mp.pi/2])/(4*mp.pi**2)

def coeffs(m,N):
    # fraction-free elimination yields all leading principal Hankel minors.
    def minors(s):
        a=[[m[i+j+s] for j in range(N+1)] for i in range(N+1)]
        d=[1]; prev=1
        for k in range(N+1):
            pivot=a[k][k]; assert pivot>0
            d.append(pivot)
            for i in range(k+1,N+1):
                for j in range(k+1,N+1):
                    q,r=divmod(a[i][j]*pivot-a[i][k]*a[k][j],prev)
                    assert r==0
                    a[i][j]=q
            prev=pivot
        return d
    h,h1=minors(0),minors(1)
    out=[]
    for k in range(1,N+1):
        out.extend([Fraction(h1[k]*h[k-1],h[k]*h1[k-1]),Fraction(h[k+1]*h1[k-1],h1[k]*h[k])])
    return out

if __name__=='__main__':
    check()
    mp.mp.dps=90
    for k in (3,5,8,12,16,24):
        e=mp.mpf(10)**(-k)
        pos=rho(8-e)/(e**3/(96*mp.pi*mp.sqrt(3)))
        neg=rho(-1+e)/(e**3/(3*mp.pi*mp.sqrt(3)))
        fold=(rho(e)-rho(-e))/(4*e*mp.log(1/e)/mp.pi**2)
        print('epsilon=1e-%d: positive-edge %.10f negative-edge %.10f log-fold %.10f'%(k,pos,neg,fold))
    N=20
    vals=[B(n) for n in range(4*N+4)]
    for r in (0,1):
        c=coeffs(vals[r::2],N)
        print('Baxter parity',r,'last four S-fraction coefficients',*[round(float(x),8) for x in c[-4:]])
    for d in (2,3,4,5):
        q=mp.mpf(d*d-1)/2
        C=mp.mpf(prod(factorial(j) for j in range(1,d)))*4**q/(mp.sqrt(d)*(2*mp.pi)**(mp.mpf(d-1)/2))
        for n in (100,500,1000):
            # use binomial ratio update for speed; exact arithmetic throughout
            a=A(d,n)
            print('d=%d n=%d normalized Hoggatt moment %.8f'%(d,n,mp.mpf(a)*n**q/(C*2**(d*n))))
