from math import factorial, comb, prod
from fractions import Fraction
from functools import lru_cache

@lru_cache(None)
def tail_data(mu):
    l=len(mu); w=tuple(mu[i]+l-i-1 for i in range(l))
    kap=Fraction(prod((w[i]-w[j])**2 for i in range(l) for j in range(i+1,l)),prod(factorial(z)**2 for z in w))
    d=2*l+2
    def P(A,B):return (A-B)**2*prod((A-z)**2*(B-z)**2 for z in w)
    mat=[[Fraction(P(A,B)) for B in range(d+1)] for A in range(d+1)]
    coeff=[]
    for u in range(d+1):
        for v in range(d+1):
            c=sum((-1)**(u-i+v-j)*comb(u,i)*comb(v,j)*mat[i][j] for i in range(u+1) for j in range(v+1))/factorial(u)/factorial(v)
            if c: coeff.append((u,v,c))
    return w,kap,tuple(coeff)

def moment(n,mu):
    if n<sum(mu):return 0
    l=len(mu);S=n-sum(mu)+2*l+1
    w,kap,cs=tail_data(mu)
    tot=Fraction(0)
    for u,v,c in cs:
        if u+v<=S:tot+=c*(factorial(S)//factorial(S-u-v))*comb(2*S-u-v,S-u)
    scale=Fraction(factorial(n)**2,factorial(S)**2)*kap
    H=scale*tot/2
    low=(mu[0] if mu else 0)+l
    Q=sum(comb(S,B)**2*(S-2*B)**2*prod((S-B-z)**2*(B-z)**2 for z in w) for B in range(min(low,(S+1)//2)))
    T=H-scale*Q
    assert T.denominator==1,(n,mu,T)
    return T.numerator

def hook(lam):
    n=sum(lam)
    return factorial(n)//prod(lam[i]-j+sum(row>j for row in lam[i+1:]) for i in range(len(lam)) for j in range(lam[i]))

def direct(n,mu):
    N=n-sum(mu); lo=mu[0] if mu else 0
    return sum(hook((N-b,b)+mu)**2 for b in range(lo,N//2+1))

def parts(n,m=None):
    if n==0:yield ()
    else:
        for a in range(min(n,n if m is None else m),0,-1):
            for b in parts(n-a,a):yield (a,)+b

if __name__=='__main__':
    count=0
    for m in range(8):
        for mu in parts(m):
            for n in range(0,46):
                x,y=moment(n,mu),direct(n,mu)
                assert x==y,(n,mu,x,y)
                count+=1
    print('Exact factorial-moment checks:',count)
