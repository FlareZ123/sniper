"""Exact rational constants for the cross-cutoff extension, no float assertions."""
from fractions import Fraction as Q
from math import isqrt, factorial

MU = {1:1, 2:-1, 3:-1, 4:0, 5:-1, 6:1, 7:-1, 8:0}

def coeff(k,d):
    z=Q(0)
    for j in range(1,k):
        for a in range(1,j+1):
            if j%a==0 and (d+j//a)%j==0:
                z-=Q(MU[a],d+j//a)
    if d==0: z+=sum(Q(1,j) for j in range(1,k))
    return z

def short_log_bounds():
    # Each coefficient has at most one term for each (j,a|j).
    assert sum(Q(sum(j%a==0 for a in range(1,j+1)),j) for j in range(1,9))<6
    tail=Q(24,2**24)
    for k in range(3,10):
        assert coeff(k,0)==coeff(k,1)==0
        for reverse in [False,True]:
            c=[coeff(k,d)*((-1)**d if reverse else 1) for d in range(2,25)]
            pos=4*sum(max(x,0)*Q(1,2)**d for d,x in enumerate(c,2))+tail
            neg=4*sum(max(-x,0)*Q(1,2)**d for d,x in enumerate(c,2))+tail
            assert pos<Q(17,200) and neg<Q(7,10), (k,reverse,pos,neg)
    print('PASS small-cutoff signed logarithm coefficient bounds, both directions')

def small_uniform():
    H=sum(Q(1,j) for j in range(1,9))
    assert (1-H/256)**(-256)<16
    r=Q(4,3)
    mass=r/(1-r/2)+sum(2*r**j/(j*(1-(r/2)**j)) for j in range(2,9))
    assert mass<21 and all(j-1<=2**((j+1)//2) for j in range(2,9))
    err=64*3**21*Q(3,4)**129
    assert err<Q(1,19000)
    assert 1/(1-(Q(17,200)+Q(7,10))/4)<Q(5,4)
    assert Q(9,4)/18999<Q(1,8000)
    assert Q(7,10)+Q(1,2000)<Q(71,100)
    assert Q(17,200)/(1-Q(17,200)/4)+Q(1,2000)<Q(1,10)
    print('PASS small-cutoff uniform analytic error constants')

def large_uniform():
    # Absolute log majorant for j>=10, primitive and repeated terms.
    w=Q(1,2);u=Q(71,100);V=Q(93,100)
    assert w<=u*u and w**30<Q(1,2)
    C=Q(0)
    for j in range(10,30):
        I=[a for a in range(1,j+1) if j%a==0 and a%4 and a%9]
        C+=sum((w**(j-j//a)/j for a in I if a>1),Q(0))
        C+=sum((w**(2*j-j//a) for a in I),Q(0))/(2*j*(1-w**10))
    C+=Q(3,2)*u**30/(1-u)
    assert C<Q(7,1000)
    # Prior appendix checked C_8(V)<2.55; hence exp(C_10(V))<16.
    assert (1-Q(255,100)/256)**(-256)<16
    assert 2*Q(7,993)+256*(w/V)**64*16<Q(3,200)
    # n*(w/V)^(n/2) decreases for n>=128 (square ratio).
    assert Q(129,128)**2*w/V<1
    assert 4*Q(3,200)<Q(1,10)
    print('PASS large-cutoff uniform error constants')

def modal():
    A=lambda q: Q(81,100)*q/(q*q-Q(71,100))
    assert A(2)+A(3)<Q(4,5)
    assert A(3)+A(4)<Q(51,100)
    lo=1-Q(71,400);lo4=1-Q(71,1600);hi=Q(41,40)
    assert lo/hi-Q(1,7)-Q(2,49)>Q(1,2)
    L=lambda r:2*(r/(1-r)**2+2*r/(1-r))
    assert lo*Q(1,5)>hi*Q(9,5)*(Q(2,50)+L(Q(1,2500)))
    assert lo4*Q(49,100)>hi*Q(9,5)*(Q(2,25)+L(Q(1,50)))
    assert sum(Q(4)**j/factorial(j) for j in range(9))>50
    print('PASS cross-cutoff modal moment margins')

if __name__=='__main__':
    short_log_bounds();small_uniform();large_uniform();modal()
