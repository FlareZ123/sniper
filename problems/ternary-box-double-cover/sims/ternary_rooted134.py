"""Exact formal-power-series replay for rooted primitive trees and padding.
Independent of the typed-partition/Pruefer implementation.
"""
from fractions import Fraction as F
from math import factorial

def mul(a,b,n):
    return [sum(a[i]*b[k-i] for i in range(k+1)) for k in range(n+1)]

def powseries(a,p,n):
    b=[F(1)]+[F(0)]*n
    for _ in range(p):b=mul(a,b,n)
    return b

def rooted(n):
    R=[F(0)]*(n+1)
    for k in range(1,n+1):
        U=[F(1)]+R[1:k+1]
        seeds=[(1,3,2),(3,36,5),(4,27,8)]+[(m,F(6**m,2),2*m-1) for m in range(4,k+1)]
        R[k]=sum(F(v)*powseries(U[:k-m+1],p,k-m)[k-m] for m,v,p in seeds if m<=k)
    return R

def normalized(n):
    R=rooted(n)
    vals=[]
    for d in range(1,n+1):
        z=F(factorial(d),3**d)*sum(R[k]*F(3**(d-k),factorial(d-k)) for k in range(1,d+1))
        assert z.denominator==1
        vals.append(int(z))
    return vals

if __name__=='__main__':
    vals=normalized(12)
    print(vals)
    assert vals[:10]==[1,6,53,940,25985,885026,34765381,1564390808,80555850465,4707914033470]
    print('PASS: independent rooted EGF reproduces exact canonical counts')
