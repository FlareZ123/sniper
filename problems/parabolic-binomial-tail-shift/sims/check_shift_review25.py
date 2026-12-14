from fractions import Fraction as Q
from math import comb, factorial

def exp_upper(x):
    assert 0<x<1
    return sum(x**j/factorial(j) for j in range(9))+x**9/(factorial(9)*(1-x/10))

def gaussian_lower(a,v,r,degree):
    assert degree%2==1
    return sum(Q((-1)**i*comb(j,i),factorial(j))*a**(j-i)*r**(j+i+1)/(v**j*(j+i+1)) for j in range(degree+1) for i in range(j+1))

def tail_ratio(m,n,k):
    term=comb(n,k)
    den=term*m
    num=0
    for j in range(k,n):
        term,rem=divmod(term*(n-j),j+1)
        assert rem==0
        num+=term
    return Q(num,den)

assert exp_upper(Q(49,128))<Q(1467,1000)
assert Q(1011,1000)**2>Q(143,140)
u=Q(1467,1000)*(Q(1011,1000)+Q(7,10)-Q(7,10)**3/(3*Q(13,10))+Q(7,10)**5/(10*Q(13,10)**2))
assert u==Q(4048573299,1690000000)<Q(12,5)
assert (Q(16,25)*Q(12,5)-Q(224,125))/Q(169,25)==-Q(32,845)
assert Q(32,845)*Q(1,50)==Q(16,21125)
assert exp_upper(Q(1369,5000))<Q(263,200)
assert Q(627,500)**2>Q(11,7)
assert Q(263,200)*(Q(627,500)+Q(37,50)-Q(37,50)**3/6+Q(37,50)**5/40)==Q(19054450432073,7500000000000)<Q(51,20)
assert gaussian_lower(Q(37,25),Q(1),Q(3),15)==Q(465930059947484611515500398693249611147,178518095767974853515625000000000000000)>Q(13,5)
assert gaussian_lower(Q(7,5),Q(32,25),Q(9,2),35)>Q(47591,20000)
for m,c,d,h,bound,Ilo,C,margin in [(25,62,625,625,Q(253,100),Q(13,5),Q(9,10),Q(17,500)),(75,186,5625,5625,Q(127,50),Q(13,5),Q(9,10),Q(6,125)),(100,240,12800,1200,Q(296459,125000),Q(47591,20000),Q(39,50),Q(39,500000))]:
    n,k=2*d+2*h-c+2-m,d+h-c+1
    assert 0<=k<n and Q(2)<=Q(c,m)<=Q(62,25) and 1<=Q(d,m*m)<=Q(9,5) and h>=1
    if C==Q(39,50):
        assert m>=63 and Q(54,25)<=Q(c,m)<=Q(12,5) and Q(32,25)<=Q(d,m*m)<=Q(36,25)
    assert tail_ratio(m,n,k)<bound
    assert Ilo-bound-C/m==margin>0
    print('PASS literal full tail',m,n,k,'margin >',margin)
print('PASS all rational inequalities, including both asymptotic gap certificates')
