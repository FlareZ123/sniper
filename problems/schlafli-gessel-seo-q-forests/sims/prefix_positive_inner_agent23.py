from fractions import Fraction as F
from math import prod

def gauss(n,k,q):
    return prod((1-q**(n-i))/(1-q**(i+1)) for i in range(k))

def signed(t,q,M,X):
    return sum((-1)**k*gauss(t,k,q*q)*q**k*prod((M+q**a)*(M-X*q**(a-1)) for a in range(1,k+1))*prod((1+q**a)*(M*M*q**a-1) for a in range(1,t-k+1)) for k in range(t+1))

def positive(t,q,M,X):
    return sum(q**(k*(k+1)//2)*gauss(t,k,q)*prod(M+q**a for a in range(1,k+1))*prod(M*q**a-1 for a in range(t-k))*prod(1+M*q**a for a in range(k+2,t+2))*prod(X-q**(-a) for a in range(1,k+1)) for k in range(t+1))

def qint(a,q): return sum(q**i for i in range(a))
def normalized(t,q,U,V):
    r=q-1;M=1+r*U
    return sum(gauss(t,k,q)*prod(M+q**a for a in range(1,k+1))*prod(qint(a,q)+q**a*U for a in range(t-k))*prod(1+M*q**a for a in range(k+2,t+2))*prod(qint(a,q)+q**a*V for a in range(1,k+1)) for k in range(t+1))

if __name__=='__main__':
    count=0
    for q in map(F,['2','3/2','5/4','3']):
        for U in map(F,['0','1','5/3','17']):
            for V in map(F,['0','1','7/2','13']):
                M=1+(q-1)*U;X=1+(q-1)*V
                for t in range(9):
                    a=signed(t,q,M,X);b=positive(t,q,M,X);c=(q-1)**t*normalized(t,q,U,V)
                    assert a==b==c,(t,q,M,X,a,b,c)
                    count+=1
    print('Exact identities checked:',count)
