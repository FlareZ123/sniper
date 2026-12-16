"""Two-pass repair certificate. Python 3, standard library only."""
from math import comb, prod
from fractions import Fraction as F

ROWS = [
 (6,6,5,F(231,500),F(1,2),F(3,2),500,4600,9),
 (5,4,4,F(2,5),F(1,2),F(3,2),1000,49577,12),
 (5,5,4,F(2,5),F(43,100),F(7,5),800,9504,5),
 (5,5,4,F(43,100),F(9,20),F(31,20),1000,10004,32),
 (5,5,4,F(9,20),F(23,50),F(8,5),2000,19957,16),
 (4,3,3,F(31,100),F(7,20),F(13,10),600,7178,7),
 (4,3,3,F(7,20),F(19,50),F(7,5),3000,134899,30),
 (4,4,3,F(31,100),F(33,100),F(5,4),3000,89962,11),
]

def base_ln(r):
    assert 1 <= r <= 2
    y=(r-1)/(r+1); t=y; s=F(0); m=18
    for j in range(m):
        s += t/(2*j+1)
        t *= y*y
    return 2*s, 2*(s+t/((2*m+1)*(1-y*y)))

LN2=base_ln(F(2))

def ln(r):
    assert r >= 1
    z=0
    while r>=2:
        r/=2
        z+=1
    lo,hi=base_ln(r)
    return lo+z*LN2[0], hi+z*LN2[1]

def g(c,b):
    return ln(c/(c-b))

def integral(c,b):
    assert c-1>b>0
    x,y,z=ln(c/(c-1)),g(c,b),g(c-1,b)
    return (b*x[0]+(c-b)*y[0]-(c-1-b)*z[1],
            b*x[1]+(c-b)*y[1]-(c-1-b)*z[0])

def tail(d,r,m,a,b,c,N):
    assert c*b<=F(d,d+1)
    K=a*N
    def certify(a,b,depth=0):
        qa,qb=c*a,c*b
        qlo=qa-(d+r-(d+1)*qa)/(N-d-1)
        assert qlo>0
        beta=(qb**(d+1)+d*qb**d*(1-qb)*F(N,N-d)*(1-qlo**r)**m)/a
        if beta<c-1:
            R=integral(c,beta)[1]+(g(c-1,beta)[1]-g(c,beta)[0])/K
            H=integral(1/a,F(1))[0]
            if H>=R:
                return 1,depth
        assert depth<18
        mid=(a+b)/2
        x=certify(a,mid,depth+1); y=certify(mid,b,depth+1)
        return x[0]+y[0],max(x[1],y[1])
    return certify(a,b)

def falling(n,k):
    return prod(range(n-k+1,n+1)) if n>=k else 0

def expected(d,r,m,n,l):
    if l<d:
        return F(0)
    U=n-d-1; L=l-d
    assert U>=m*r
    den=falling(U,m*r)
    none=sum((-1)**j*comb(m,j)*falling(L,j*r)*falling(U-j*r,(m-j)*r)
             for j in range(m+1))
    assert 0<=none<=den
    return F(n*falling(l,d),falling(n,d))*F(
        (l-d)*den+d*(n-l)*none,(n-d)*den)

def passes(d,r,m,n,k,l):
    assert k<=l<n
    b=expected(d,r,m,n,l)
    x,y=b.numerator,b.denominator
    if x>y*(l-k+1):
        return False
    return (prod(y*(l-i)-x for i in range(k))*comb(n,k)
            >= y**k*falling(l,k)*comb(n-k-1,k))

def finite(d,r,m,a,b,c,N):
    count=0
    for n in range(d*d+1,N):
        for k in range(max(11,int(a*n)+1),min((n-1)//2,int(b*n))+1):
            count+=1
            assert passes(d,r,m,n,k,int(c*k)),(d,r,n,k)
    return count

def main():
    for d,r,m,a,b,c,N,cases,leaves in ROWS:
        count=finite(d,r,m,a,b,c,N)
        t,depth=tail(d,r,m,a,b,c,N)
        assert (count,t)==(cases,leaves)
        print(d,r,a,b,count,t,depth,"PASS",flush=True)

if __name__=="__main__":
    main()
