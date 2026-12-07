"""Exact scalar certificate for the decoupled capped-rank decoder. Stdlib only."""
from fractions import Fraction as F
from math import isqrt, factorial, comb

def ceil(x): return -(-x.numerator//x.denominator)
def ceil_sqrt(x):
    z=isqrt(x.numerator//x.denominator)
    return z+(z*z*x.denominator<x.numerator)

def check(p,b,d,a,L,t,B,S,N=200,D=10000, verbose=True):
    P=b*(1-p-d)-(b-p)**2/2; r=1-b; alpha=p*p*d/P
    C=ceil(P*a/(2*p*p)); K=ceil(2*P*a/(p*r)); J=(K+1)//2
    H=ceil(t*L); T=(H+1)//2; A=ceil(max(1,P/p)/r); R=ceil(r/d)
    assert 0<p<b<1 and 0<d<r/2 and P>0
    assert (b*b-p*p)/(2*P)<=F(2,3)
    assert alpha*L/2>=1 and alpha*(t*L-1)/(3*a)>=1
    assert 2*H-1>=8*K and T>=J and H>=a
    u=[min(ceil(D*b),ceil_sqrt(D*D*(p*p+2*P*F(N-2*j,N-j)))) for j in range(N//2)]
    for j,v in enumerate(u):
        assert F(v,D)>=b or F(v*v,D*D)>=p*p+2*P*F(N-2*j,N-j)
        assert 0<v<D
    prod=F(1)
    for v in u: prod*=F(D-v,D)
    integ=(P*B)**N*prod>=1
    if t.denominator==1:
        fat=factorial(a)>=B**a*b*S
    else:
        assert t==F(2*a-1,2)
        fat=(factorial(a-1)*factorial(a)>=B**(2*a-1)*(b*S)**2 and factorial(a)>=B**a*b*S)
    poly=A*(H+1)*R**J*T**J*(H+C)**C
    bits=(poly-1).bit_length()
    block=None
    for v in range(1,201):
        z=(S**v).numerator//(S**v).denominator
        u0=z.bit_length()-1
        if u0 and (L//v)*u0>=bits:
            block=(v,u0);break
    s=ceil(t);s2=(s+1)//2
    step=(F(H+1+s,H+1)**(C+1)*F(T+s2,T)**J<=S)
    hstep=(F(H+2,H+1)**(C+1)*F(T+1,T)**J<=a/B)
    if verbose:
        print('parameters',p,b,d,a,L,t,B,S,'P',P,'C K J A R H T',C,K,J,A,R,H,T,'grid',N,'bits',bits,'block',block,'integral',integ,'factorial',fat,'growth',step,hstep,'exact base',poly<=S**L)
    return (integ and fat and block is not None and step and hstep), (P,C,K,J,A,R,H,T,bits,block,u)

if __name__=='__main__':
 for params in [(F(3,20),F(11,20),F(3,250),8,4500,F(8),F(383,100),F(7,5)),(F(1,8),F(27,50),F(9,1000),8,10000,F(15,2),F(377,100),F(5,4)),(F(11,200),F(27,50),F(21,10000),7,200000,F(7),F(183,50),F(21,20))]:
    assert check(*params)[0]
    print('PASS')
