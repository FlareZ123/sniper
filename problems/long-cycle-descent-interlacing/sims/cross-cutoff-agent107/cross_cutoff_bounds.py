"""Independent exact constants for arbitrary-cutoff consecutive interlacing.
No floating point or unverified logarithm evaluation is used.
"""
from fractions import Fraction as Q
from math import isqrt, factorial

N=128
SMALL={2:(Q(83,100),Q(101,100)),3:(Q(93,100),Q(101,100)),
       4:(Q(96,100),Q(101,100)),5:(Q(97,100),Q(101,100))}
LARGE={q:(1-Q(5,4*q)**5,1+Q(5,4*q)**5) for q in SMALL}

def mobius(n):
    p=2; sign=1
    while p*p<=n:
        if n%p==0:
            n//=p; sign=-sign
            if n%p==0:return 0
        p+=1
    return -sign if n>1 else sign

def log1minus_interval(x, terms=32):
    assert abs(x)<1
    s=-sum((x**j/j for j in range(1,terms+1)),Q(0))
    e=abs(x)**(terms+1)/((terms+1)*(1-abs(x)))
    return s-e,s+e

def necklace(j,q):
    z=sum(mobius(d)*q**(j//d) for d in range(1,j+1) if j%d==0)
    assert z%j==0
    return z//j

def exact_small_alphabet():
    # Cauchy bound on both finite-alphabet and limiting leading-coefficient
    # products on |y|=4/3, and complete Taylor tails for r>=128.
    R=Q(4,3)
    assert all(j-1<=2**((j+1)//2) for j in range(2,9))
    C=R/(1-R/2)+sum(2*R**j/(j*(1-(R/2)**j)) for j in range(2,9))
    assert C<21
    assert sum(Q(1,factorial(j)) for j in range(9)) + Q(1,factorial(9))*Q(10,9)<3
    tau=4*3**21*Q(3,4)**(N+1)
    assert 54*tau<Q(1,1000)
    count=0
    for q,(lower,upper) in SMALL.items():
        target_lo=log1minus_interval(1-lower-Q(1,1000))[1]
        target_hi=log1minus_interval(1-upper+Q(1,1000))[0]
        for sigma in (-1,1):
            lo=hi=Q(0)
            for j in range(1,9):
                M=necklace(j,sigma*q)
                a,b=log1minus_interval(Q(sigma,q)**j)
                aa,bb=sorted((M*a,M*b))
                lo+=Q(1,j)+aa; hi+=Q(1,j)+bb
                if j>=2:
                    assert target_lo<lo<=hi<target_hi,(q,sigma,j,lo,hi)
                    count+=1
    assert count==56
    print('PASS 56 exact small-alphabet log enclosures (both orientations)')


def derivative_and_integer_increments():
    count=0
    for q in range(2,5):
        for A in (SMALL,LARGE):
            for B in (SMALL,LARGE):
                # h(q)=q*u_{n+1,l}(q)/u_{n,k}(q). No common cutoff assumed.
                lo=(q+1)*A[q+1][0]/B[q+1][1]-q*A[q][1]/B[q][0]
                hi=(q+1)*A[q+1][1]/B[q+1][0]-q*A[q][0]/B[q][1]
                assert Q(1,4)<lo<=hi<Q(5,3),(q,lo,hi)
                if q>=4:assert Q(7,12)<lo<=hi<Q(3,2)
                count+=1
    assert count==12
    r=Q(1,16) # (5/(4q))^2 at q=5
    assert (1-5*r)/(1+r)==Q(11,17)>Q(7,12)
    assert (1+r)/(1-r)*(1+4*r/(1-r))==Q(323,225)<Q(3,2)
    assert all(lo>=Q(83,100) and hi<=Q(11,10) for d in (SMALL,LARGE) for lo,hi in d.values())
    assert 1-r>=Q(83,100) and 1+r<=Q(11,10)
    print('PASS 12 independent-type adjacent increment bounds; real q>=5 derivative margins')


def adverse_tail():
    a=Q(1,50)
    # b=m+1: q=m+2r contributes distance 2r-1; q=m-(2r+1)
    # contributes distance 2r+2. Reflection covers b=m-1.
    bad=a*(1+a*a)/(1-a*a)**2 + 2*a*a*(2-a*a)/(1-a*a)**2
    assert bad<Q(11,500)
    for r in range(1,100):
        for side in (-1,1):
            for j in (-r,r):
                if j==side: continue
                oriented=(-side)*((-1)**(j%2))*(1 if j>side else -1)
                expected=(j*side<0 and abs(j)%2==1) or (j*side>0 and abs(j)%2==0)
                assert (oriented<0)==expected
    small=Q(83,100)*Q(1,4)-Q(11,10)*Q(5,3)*(Q(2,50)+Q(11,500))
    large=Q(15,16)*Q(7,12)-Q(11,10)*(Q(3,2)*Q(2,7)+Q(5,3)*Q(11,500))
    assert small>0 and large>0
    assert N>=100 and Q(N,2*4**2)>=4
    assert sum(Q(4)**j/factorial(j) for j in range(9))>50
    assert sum(Q(2)**j/factorial(j) for j in range(6))>7
    print('PASS signed-tail parity and dominance margins',small,large)

if __name__=='__main__':
    exact_small_alphabet();derivative_and_integer_increments();adverse_tail()
