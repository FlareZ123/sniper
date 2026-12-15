"""Exact scalar margins for eventual weighted long-cycle interlacing."""
from fractions import Fraction as Q

def mu(n):
    s=1;p=2
    while p*p<=n:
        if n%p==0:
            n//=p;s=-s
            if n%p==0:return 0
        p+=1
    return -s if n>1 else s

def exp_upper(x):
    assert 0<=x<256
    return (1-x/256)**(-256)

def derivative_bound():
    z=Q(1,2);b=Q(0)
    for j in range(3,31):
        for d in range(1,j+1):
            if j%d or not mu(d):continue
            if d>1:b+=Q(d-1,d)*z**(j-j//d)
            b+=z**(2*j-j//d)/(1-z**j)
    # j>=31, group j=2r-1,2r, r>=16; at most j divisors.
    tail=Q(4*34,2**16)+Q(128,2**31)
    assert b+tail<Q(91,100)
    D=Q(91,100)
    assert exp_upper(D/2)<Q(5,3)
    assert exp_upper(D/2)<Q(8,5)
    assert Q(3,5)*(1-D)>Q(1,25)
    assert Q(8,5)*(1+D)<4
    D10=D*Q(1,25)
    assert (1-D10)/exp_upper(D10/2)>Q(9,10)
    assert (1+D10)*exp_upper(D10/2)<Q(11,10)
    assert 1/exp_upper(D10/2)>Q(19,20) and exp_upper(D10/2)<Q(21,20)
    print('PASS universal derivative majorant < 91/100; exact finite sum plus geometric tail')

def exterior():
    r=Q(1,50);z=r*r
    bad=r*(1+z)/(1-z)**2+z*(4-2*z)/(1-z)**2
    assert bad==Q(2648,122451)
    assert Q(19,20)*Q(9,10)>Q(21,20)*Q(11,10)*Q(2,7)+Q(17,10)*4*bad
    r=Q(1,10000)
    all_tail=2*(r/(1-r)**2+2*r/(1-r))
    assert Q(11,20)*Q(1,25)>Q(17,10)*4*(2*r+all_tail)
    assert Q(3200,2*10**2)>=16 and Q(3200,11**2)>16
    assert 50**4>10000
    print('PASS both exact weighted exterior dominance margins')

if __name__=='__main__':derivative_bound();exterior()
