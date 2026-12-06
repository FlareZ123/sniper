"""Exact guards for the extended Jenkins census. Prime-gap computations are external."""
from math import gcd,prod
CERT={
    3: (2, {2: 1}),
    5: (2, {2: 2}),
    7: (3, {2: 1, 3: 1}),
    11: (2, {2: 1, 5: 1}),
    17: (3, {2: 4}),
    31: (3, {2: 1, 3: 1, 5: 1}),
    73: (5, {2: 3, 3: 2}),
    89: (3, {2: 3, 11: 1}),
    179: (2, {2: 1, 89: 1}),
    239: (7, {2: 1, 7: 1, 17: 1}),
    641: (3, {2: 7, 5: 1}),
    1283: (2, {2: 1, 641: 1}),
    3347: (2, {2: 1, 7: 1, 239: 1}),
    7699: (3, {2: 1, 3: 1, 1283: 1}),
    80329: (11, {2: 3, 3: 1, 3347: 1}),
    25776253: (2, {2: 2, 3: 3, 31: 1, 7699: 1}),
    158059983397: (2, {2: 2, 3: 1, 7: 1, 73: 1, 25776253: 1}),
    99999999999999999989: (2, {2: 2, 11: 1, 179: 1, 80329: 1, 158059983397: 1}),
}
proved={2}
def prime(n):
    if n in proved:return
    g,fac=CERT[n]
    assert prod(q**e for q,e in fac.items())==n-1
    assert all(1<q<n and e>=1 for q,e in fac.items())
    for q in fac:prime(q)
    assert pow(g,n-1,n)==1
    assert all(gcd(pow(g,(n-1)//q,n)-1,n)==1 for q in fac)
    proved.add(n)
Q1,T1,G1=3999999999999999887,1925669734,1476
Q2,T2,G2=99999999999999999989,9628348678,1724
prime(Q2)
assert Q1<4*10**18 and Q2<10**20
# Q1 certified by prime_gap_bounds11.py.
def good(Q,t):
    x=2*t*t//3
    return Q>x+2*t and (Q-x-2*t)*(Q-2*t)>(x+t)*(x+2*t)
for Q,T,G in [(Q1,T1,G1),(Q2,T2,G2)]:
    assert good(Q,T) and not good(Q,T+1)
    assert 707106782>=G and G<=2048
    print('GUARD',Q,T,G,'PASS')
print('Lucas Q2 PASS:',len(proved),'primes')
# Tail thresholds for both sectors, preserving the strict factor of 2.
A=[25,93,212,386,619,912,1269,1691,2178,2734,3359,4054,4820,5658,6570,7555,8615,9750,10962,12250]
for d,a in enumerate(A,1):
    D=d*(d+1)
    assert a>=max(8*d,4*D)
    assert 2**(a-2)>(4*a*a)**D
    assert a==max(8*d,4*D) or 2**(a-3)<=(4*(a-1)**2)**D
assert max(A)==12250
print('Tail guards d=1..20 PASS')
