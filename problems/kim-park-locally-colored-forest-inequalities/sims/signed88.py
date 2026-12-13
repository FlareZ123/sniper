#!/usr/bin/env python3
"""Independent exact product recurrence and rational tail checks for signed forests."""
from fractions import Fraction as Q
from math import comb, factorial

def tables(N):
    f=[1]+[0]*N
    t=[0]*(N+1)
    for n in range(1,N+1):
        p=sum(f[i]*f[n-1-i] for i in range(n))+(f[(n-1)//2] if n%2 else 0)
        assert p%2==0
        t[n]=p//2
        # Multiply the entire truncated product by (1-x^n)^(-t[n]);
        # use fresh coefficient arrays, not the differentiated recurrence.
        c=[comb(t[n]+k-1,k) for k in range(N//n+1)]
        f=[sum(f[j-k*n]*c[k] for k in range(j//n+1)) for j in range(N+1)]
    return f,t

def main():
    N=301
    f,t=tables(N)
    assert f[:11]==[1,1,2,5,13,37,111,345,1105,3624,12099]
    assert t[:11]==[0,1,1,3,7,21,60,189,595,1948,6455]
    for n in range(1,N+1):
        assert 2*t[n]==sum(f[i]*f[n-1-i] for i in range(n))+(f[(n-1)//2] if n%2 else 0)
        assert n*f[n]==sum(f[n-k]*sum(d*t[d] for d in range(1,k+1) if k%d==0) for k in range(1,n+1))
    forests=[(n,f[n-1]*f[n+1]-f[n]**2) for n in range(1,300)]
    trees=[(n,t[n-1]*t[n+1]-t[n]**2) for n in range(2,300)]
    cross=[(n,t[n+2]*f[n]-t[n+1]*f[n+1]) for n in range(250)]
    assert all(v>0 for _,v in forests)
    assert [(n,v) for n,v in trees if v<=0]==[(3,-2),(5,-21),(7,-21)]
    assert [(n,v) for n,v in cross if v<=0]==[(0,0),(2,-1)]
    R=Q(1,3)
    # g=xF(x^2)+2 sum_{j>=2}T(x^j)/j.
    # Rg'(R) = sum (2n+1) f_n R^(2n+1) + 2 sum n t_n R^(2n)/(1-R^n).
    # Coefficient majorant f_n,t_n <= 4^(n-1). Use first six positive indices.
    s=sum((2*n+1)*f[n]*R**(2*n+1) for n in range(7))
    s+=2*sum(Q(n*t[n])*R**(2*n)/(1-R**n) for n in range(1,7))
    q=4*R*R
    # sum_{n>=7} q^n, sum_{n>=7} n q^n.
    geo=q**7/(1-q); arith=q**7*(7-6*q)/(1-q)**2
    s+=R*(2*arith+geo)/4+arith/(2*(1-R**7))
    assert s==Q(465990040533833,479692849360725)<Q(972,1000)
    # v(27/100)>1/e follows already from g>=x+x^2 (f0=t1=1).
    x=Q(27,100); a=1+x+x*x
    assert x*sum(a**j/factorial(j) for j in range(9))>1
    assert 2**32*300**5*81**299<100**299
    assert 81*301**5<100*300**5
    assert 4*800*4096*16<2**28
    assert 2**36*250**5*81**250<100**250
    assert 81*251**5<100*250**5
    print('Original:',len(forests)+len(trees),'determinants checked; forest all positive; tree exceptions',[(n,v) for n,v in trees if v<=0])
    print('Cross:',len(cross),'determinants checked; nonpositive',[(n,v) for n,v in cross if v<=0])
    print('Rg prime bound:',s,'< 0.972; tail and ratio base inequalities passed')

if __name__=='__main__': main()
