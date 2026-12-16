from fractions import Fraction as Q
from math import comb, factorial

# Direct strict-tail recurrence, deliberately not the author's symmetry split.
def strict_tail(n, k):
    term = comb(n, k)
    den = term
    s = 0
    for j in range(k + 1, n + 1):
        num = term * (n - j + 1)
        term, rem = divmod(num, j)
        assert rem == 0
        s += term
    assert term == 1
    return Q(s, den)

# Integrate the odd Taylor polynomial for exp((a*x-x*x)/v),
# using polynomial multiplication instead of a double binomial summation.
def integrated_lower(a, v, L, degree):
    assert degree % 2 == 1
    poly = [Q(1)]
    total = Q(0)
    for j in range(degree + 1):
        total += sum(coef * L**(r+1) / (r+1) for r, coef in enumerate(poly)) / factorial(j)
        q = [Q(0)] * (len(poly) + 2)
        for r, coef in enumerate(poly):
            q[r+1] += coef*a/v
            q[r+2] -= coef/v
        poly = q
    return total

def exp_upper(x):
    return sum(x**j / factorial(j) for j in range(9)) + x**9 / (factorial(9)*(1-x/10))

broad = integrated_lower(Q(37,25), Q(1), Q(3), 15)
small = integrated_lower(Q(7,5), Q(32,25), Q(9,2), 35)
assert broad > Q(13,5)
assert small > Q(47591,20000)
for m,c,d,h,Rmax,Imin,C in [(25,62,625,625,Q(253,100),Q(13,5),Q(9,10)),(75,186,5625,5625,Q(127,50),Q(13,5),Q(9,10)),(100,240,12800,1200,Q(296459,125000),Q(47591,20000),Q(39,50))]:
    n=2*d+2*h-c+2-m; k=d+h-c+1
    assert 0<=k<n and 2*m<=c<=Q(62,25)*m and m*m<=d<=Q(9,5)*m*m
    if C==Q(39,50):
        assert m>=63 and Q(54,25)<=Q(c,m)<=Q(12,5) and Q(32,25)<=Q(d,m*m)<=Q(36,25)
    R = strict_tail(n,k)/m
    assert R < Rmax
    margin=Imin-Rmax-C/m
    assert margin>0
    print('finite', m,n,k,'margin>',margin)

x=Q(49,128)
assert exp_upper(x)<Q(1467,1000)
assert Q(1011,1000)**2>Q(143,140)
u=Q(1467,1000)*(Q(1011,1000)+Q(7,10)-Q(7,10)**3/(3*Q(13,10))+Q(7,10)**5/(10*Q(13,10)**2))
assert u==Q(4048573299,1690000000)<Q(12,5)
assert Q(16,25)*Q(12,5)-Q(224,125)==-Q(32,125)
assert -Q(32,125)/Q(169,25)==-Q(32,845)
assert Q(32,845)*Q(1,50)==Q(16,21125)
assert exp_upper(Q(1369,5000))<Q(263,200)
assert Q(627,500)**2>Q(11,7)
a=Q(37,50)
assert Q(263,200)*(Q(627,500)+a-a**3/6+a**5/40)==Q(19054450432073,7500000000000)<Q(51,20)
print('all independent exact arithmetic assertions passed')
