"""Independent endpoint bound via the exact Bessel flux identity."""
from math import comb,factorial

def b(m,j):
    if not 0<=j<=m:return 0
    return comb(m+j,2*j)*(factorial(2*j)//(2**j*factorial(j)))**2

def p(m,k):
    return comb(m,k)*factorial(2*(m-k)+1) if 0<=k<=m else 0

def s(m,k):
    x=4*sum(p(m,i)*p(m,k-i) for i in range(k+1))
    if k<=m+1:
        j=m+1-k
        x-=(2**m*factorial(m))**2*(9*b(m,j)+4*b(m+1,j)-(12 if j==0 else 0))
    return x

def shifted(m,i):
    u,v=(169,9) if m==2 else ((m+2)**2,1)
    return sum(s(m,k)*comb(k,i)*u**(k-i)*v**(2*m-k) for k in range(i,2*m+1))

def main():
    assert all(shifted(m,i)>0 for m in range(2,17) for i in range(2*m+1))
    # The worst case is c=2/3, since B_m>=1; c=1 requires no separate test.
    print('PASS 15 endpoint cases, 285 exact strictly positive translated coefficients')
if __name__=='__main__':main()
