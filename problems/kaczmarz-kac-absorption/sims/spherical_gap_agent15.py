"""Exact rational certificate for the even spherical harmonic gap, r>=3."""
from fractions import Fraction as Q
from math import comb

def rising(a,n):
    z=Q(1)
    for i in range(n): z*=a+i
    return z

def moment(d,j):
    return rising(Q(1,2),j)/rising(Q(d,2),j)

def ymoment(r,j):
    return sum((-1)**i*comb(j,i)*moment(r-1,i) for i in range(j+1))

def gapbound(r,p):
    return 1-sum((-1)**j*comb(p,j)*moment(r,j)*ymoment(r,j) for j in range(p+1))-moment(r-1,p)

def even_eigenvalue(r,k):
    # degree 2k; mixed moments of U ~ Beta(1/2,(r-1)/2)
    a=sum((-1)**j*comb(2*k,2*j)*moment(r-1,j)*rising(Q(1,2),j)*rising(Q(r-1,2),k-j)/rising(Q(r,2),k) for j in range(k+1))
    b=(-1)**k*moment(r-1,k)
    return a+b

if __name__=='__main__':
    for r,p in ((3,15),(4,7),(5,5),(6,4),(7,4),(8,4),(9,4)):
        d=Q(2*(r*r-4),r*(r*r-1))
        assert even_eigenvalue(r,2)==1-d
        vals=[(even_eigenvalue(r,k),2*k) for k in range(3,p)]
        mx,l=max(vals)
        assert mx<1-d<1 and gapbound(r,p)>d
        print(r,p,'finite max',l,mx,'tail gap',gapbound(r,p),'target',d)
    # For r>=10, the exact difference has denominator
    # r(r-1)(r+1)(r+2)(r+3)(r+4) and numerator in r below.
    coeff=[48,16,-108,-44,-3,1]
    shift=[sum(coeff[i]*comb(i,j)*10**(i-j) for i in range(j,len(coeff))) for j in range(len(coeff))]
    assert shift==[15408,22656,6772,836,47,1]
    assert all(c>0 for c in shift)
    for r in range(10,101):
        num=sum(c*r**i for i,c in enumerate(coeff))
        assert gapbound(r,3)-Q(2*(r*r-4),r*(r*r-1))==Q(num,r*(r-1)*(r+1)*(r+2)*(r+3)*(r+4))
    print('PASS: finite exceptions and positive tail polynomial')
