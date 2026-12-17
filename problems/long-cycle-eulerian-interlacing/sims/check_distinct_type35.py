"""Exact universal one-sided derivative bound and n>=257 margins."""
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
    return (1-x/256)**(-256)
tail=16*Q(41*41+2*41+3,2**40)
massprod=Q(1)
for j in range(3,81):
    massprod*=1+sum(Q(abs(mu(d)),2**(j-j//d)) for d in range(2,j+1) if j%d==0)
assert massprod*exp_upper(tail)<Q(5,2)
for sig in (1,-1):
    pos=Q(0);absd=Q(0);low=Q(1);up=Q(0)
    for j in range(3,81):
        terms=[(j-j//d,mu(d)*sig**(j-j//d)) for d in range(2,j+1) if j%d==0 and mu(d)]
        neg=sum(Q(1,2**e) for e,c in terms if c<0)
        positive=sum(Q(1,2**e) for e,c in terms if c>0)
        assert neg<1
        pos+=sum(Q(e,2**e) for e,c in terms if c>0)/(1-neg)
        absd+=sum(Q(e,2**e) for e,c in terms)/(1-neg)
        low*=1-neg;up+=positive
    assert pos+tail<Q(7,10) and absd+tail<4
    assert low*(1-tail)>Q(1,4) and up+tail<Q(17,100)
    print('PASS signed derivative bounds, sign',sig)
assert exp_upper(Q(17,100))<Q(6,5)
assert Q(33,40)/exp_upper(Q(1,2))>Q(1,2)
assert Q(222,250)/exp_upper(Q(8,25))>Q(16,25)
assert exp_upper(Q(17,100)*Q(4,25))*Q(41,25)<Q(17,10)
for r,lower in [(Q(1,1000),Q(1,20)),(Q(1,100),Q(1,2))]:
    assert 6*(2*r+2*(r/(1-r)**2+2*r/(1-r)))<lower
assert Q(16,25)>Q(17,10)*Q(2,7)+6*Q(2648,122451)
m=256;N=m+1;R=Q(63,25);v=Q(1,2)
assert (R/v)**2*Q(N,m*(m-1))<Q(11,100)
assert (R/v)**2*Q(N,(m//2)**2)<Q(4,9)
assert (R/v)**2*Q(N,(m-2)**2)<Q(1,4)
assert Q(11,4)**2*(R/v)**2*Q(N,m*m)<Q(81,100)
assert m*m*N*Q(9,10)**m < Q(6,500)**2
assert Q(9,10)*Q((m+1)*(m+2),m*m)<1
assert Q(3,2)*(Q(10,7)*Q(4,3)*Q(11,100)+Q(1,100))<Q(4,5)
print('PASS explicit n>=257 central and exterior margins')
