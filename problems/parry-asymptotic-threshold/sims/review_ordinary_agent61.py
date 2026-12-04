"""Independent exact binomial-sum verification of ordinary Parry certificates.

A_n is evaluated without the manuscript's length recurrence: if H_n counts
compositions with parts 1 and m, then A(z)=1/(1-z)+z H(z)/(1-z).
Summing the binomial formula for H gives
A_n=1+sum_{j>=0} binom(n-(m-1)j,j+1).
"""
from fractions import Fraction as F
from math import comb

def A(m,n):
    return 1+sum(comb(n-(m-1)*j,j+1)
                 for j in range(n//m+1)
                 if n-(m-1)*j>=j+1)

def S(m,n):
    return sum(A(m,n-j*(m-1)) for j in range(1,n//(m-1)+1))

def am(m):
    a=1
    while a*(a+1)<2*m:
        a+=1
    return a

def low():
    rows=[(4,49,F(138027756,100000000),F(6375766,10390321),49),
          (5,19,F(13247,10000),F(117,245),18)]
    for m,N,x,c,k in rows:
        vals=[F(S(m,n),A(m,n)) for n in range(N+1)]
        assert max(vals)==c and vals[k]==c
        assert x**(m-1)*(x-1)<1
        assert c<(x-1)/(2-x)
        print('LOW',m,'maximum',c,'at',[i for i,v in enumerate(vals) if v==c], 'PASS')
    assert 4*F(24,25)**50<1
    assert 2*F(9,10)**20<F(1,3)

def maxima():
    special={6:(F(1851,4639),36,45,F(11010,4639)),
             7:(F(32,93),26,28,F(224,93)),
             8:(F(59,194),30,32,F(737,194)),
             9:(F(37,134),22,26,F(186,67)),
             10:(F(46,181),25,28,F(602,181))}
    counts=0
    for m in range(6,50):
        if m in special:
            c,k,b,expected=special[m]
        else:
            a=am(m)
            c=F(a,m+a*(a-1)//2)
            k=m+a-2
            b={11:30,12:31}.get(m,2*m-2)
            expected={11:F(67,21),12:F(28,11)}.get(m)
        N=b+m-1
        av=[A(m,n) for n in range(N+1)]
        sv=[S(m,n) for n in range(N+1)]
        for n in range(m,N+1):
            assert av[n]==av[n-1]+av[n-m]
            assert sv[n]==sv[n-1]+sv[n-m]+1+int(n%(m-1)==0)
        slack=[c*av[n]-sv[n] for n in range(N+1)]
        assert min(slack)>=0 and slack[k]==0
        assert min(slack[b:])>=2
        if expected is not None:
            assert min(slack[b:])==expected
        if m<=10:
            gamma=1+c
            assert gamma**(-((m-1)//2))+gamma**(-(m-1))>c
        print('MAX',m,c,'zeros',[i for i,v in enumerate(slack) if v==0],
              'block',b,N,'min',min(slack[b:]),'PASS')
        counts+=1
    print('PASS',counts,'finite all-index closure certificates')

if __name__=='__main__':
    low()
    maxima()
