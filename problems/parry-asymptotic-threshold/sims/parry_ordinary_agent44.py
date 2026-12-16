"""Exact finite certificates for ordinary simple-Parry repetition thresholds.
The manuscript proves the unbounded m>=50 case and all comparison arguments.
All computations here use Python integers / exact fractions.
"""
from fractions import Fraction as F
from math import isqrt


def lengths(m,N):
    A=list(range(1,m+1)); l=m-1
    for n in range(m,N+1):
        A.append(A[n-1]+A[n-m])
    S=[0]*len(A)
    for n in range(l,len(A)):
        S[n]=S[n-l]+A[n-l]
    for n in range(m,len(A)):
        assert S[n]==S[n-1]+S[n-m]+1+int(n%l==0)
    return A,S


def exact_small_equalities():
    # The manuscript handles n>=N+1 by rigorous residue estimates.
    cases=[(4,49,F(138027756,100000000),F(6375766,10390321),49),
           (5,19,F(13247,10000),F(117,245),18)]
    for m,N,x,expected,k in cases:
        A,S=lengths(m,N)
        assert x**(m-1)*(x-1)<1
        vals=[F(S[n],A[n]) for n in range(N+1)]
        assert max(vals)==expected and vals[k]==expected
        assert expected < (x-1)/(2-x)
        print('m',m,'finite low-index max',expected,'at',k,'PASS')
    assert 4*F(24,25)**50<1
    assert 2*F(9,10)**20<F(1,3)


TABLE={6:(F(1851,4639),36,45),7:(F(32,93),26,28),
       8:(F(59,194),30,32),9:(F(37,134),22,26),10:(F(46,181),25,28)}


def amax(m):
    a=(isqrt(8*m+1)-1)//2
    if a*(a+1)<2*m:a+=1
    assert a*(a-1)<2*m<=a*(a+1)
    return a


def exact_finite_maxima():
    count=0
    for m in range(6,50):
        l=m-1
        if m in TABLE:
            c,k,start=TABLE[m]
        else:
            a=amax(m); c=F(a,m+a*(a-1)//2); k=l+a-1
            start={11:30,12:31}.get(m,2*l)
        N=start+m-1; A,S=lengths(m,N)
        D=[c*a-s for a,s in zip(A,S)]
        assert min(D)>=0 and D[k]==0,(m,c,k,start,min(D))
        assert min(D[start:])>=2,(m,c,start,min(D[start:]))
        if m<=10:
            gamma=1+c; g=(m-1)//2
            assert gamma**(-g)+gamma**(-(m-1))>c
        if m<=12:print('m',m,'exact maximum',c,'at',k,'inductive block',start,N,'min slack',min(D[start:]),'PASS')
        count+=1
    print('PASS',count,'finite exact maxima and inductive blocks')


def large_symbolic_diagnostic():
    # Optional numerical-order checks of the general integer identity; not needed in proof.
    for m in range(50,301):
        l=m-1; a=amax(m); c=F(a,m+a*(a-1)//2); A,S=lengths(m,3*l)
        assert min(c*A[n]-S[n] for n in range(2*l,3*l+1))>=2
        assert max(F(S[n],A[n]) for n in range(2*l))==c
    print('PASS 251 large-m induction-block diagnostics')


if __name__=='__main__':
    exact_small_equalities()
    exact_finite_maxima()
    large_symbolic_diagnostic()
