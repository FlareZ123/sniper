"""Exact universal one-sided derivative bound for distinct long-cycle types."""
from fractions import Fraction as Q
def mu(n):
    s=1;p=2
    while p*p<=n:
        if n%p==0:
            n//=p;s=-s
            if n%p==0:return 0
        p+=1
    return -s if n>1 else s
tail=16*Q(41*41+2*41+3,2**40)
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
    assert low*(1-tail)>Q(1,4) and up+tail<1
    print('PASS signed derivative bounds, sign',sig)
assert Q(12800,2*20**2)>=16 and Q(12800,21**2)>16
r=Q(1,10**6)
assert 20*(2*r+2*(r/(1-r)**2+2*r/(1-r)))<Q(1,20)
assert Q(9,10)>Q(11,10)*Q(2,7)+20*Q(2648,122451)
assert Q(49,50)*Q(24,25)>Q(9,10)
assert Q(50,49)*Q(26,25)<Q(11,10)
print('PASS exact exterior and high-alphabet increments')
