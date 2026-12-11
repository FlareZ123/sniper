"""Exact fixed-point certificate for the iterated reverse-witness branch.
Run from sims/. No floating point; inherits A19 coverage validation.
"""
from fractions import Fraction as F
from verify_global19 import validate, phi_dual
Q=10**12
D=7
DMIN=F(139,20)
C=F(847,200)
X=F(2646,1000)

def ceildiv(n,d):
    assert d>0
    return -((-n)//d)

def lower_charge(P,A,H,i):
    # All quantities are integer multiples of 1/Q.
    t=i*Q//2000; u=(i+1)*Q//2000
    s=min(Q,(Q-u)**2//A)
    T=Q-ceildiv((Q-s)*2646,1000)
    m=max(T,u)
    rect=4*(Q-u)**2*(m-u)//(Q*Q)
    tail=4*max(0,(Q-m)**3-(Q-H)**3)//(3*Q*Q)
    return (847*t//200+rect+tail)//D

def nonpositive_branch():
    a,b=F(10285,5000),F(10435,5000)
    assert a*a<C and 0<D-b*b and (D-b*b)**2<D
    assert b*b<D and X*X>D and DMIN>F(1,4)
    gaps=[]
    for k in range(10285,10435):
        b=k+1
        P=max(k*k*Q//25000000,847*Q//200)
        A=ceildiv((D*Q-P)**2,D*Q)
        H=Q-ceildiv((D*Q-P)*b,D*5000)
        L=min(lower_charge(P,A,H,i) for i in range(2000))
        J=phi_dual(F(b,5000))
        gap=L*L*139*25000000//(20*b*b*Q)+10000*Q//b+(J*Q).__floor__()-Q
        assert gap>0,(k,gap)
        gaps.append(gap)
    assert min(gaps)==1046089286 and min(gaps)>Q//1000
    return F(min(gaps),Q)

if __name__=='__main__':
    print('PASS',validate(),'coverage profiles;',300000,'boxes; margin',nonpositive_branch())
