"""Verify the explicit upper prime and arithmetic guards; external Table 8 is not recomputed."""
from math import gcd, prod

# Complete Lucas certificates: n -> (base, complete prime factorization of n-1).
CERT = {
    3999999999999999887: (5, {2:1,11:1,181818181818181813:1}),
    11: (2,{2:1,5:1}), 5:(2,{2:2}),
    181818181818181813:(5,{2:2,3:1,29:1,192631:1,2712263549:1}),
    3:(2,{2:1}), 29:(2,{2:2,7:1}), 7:(3,{2:1,3:1}),
    192631:(3,{2:1,3:1,5:1,6421:1}),
    6421:(6,{2:2,3:1,5:1,107:1}), 107:(2,{2:1,53:1}),
    53:(2,{2:2,13:1}),13:(2,{2:2,3:1}),
    2712263549:(2,{2:2,157:1,4318891:1}),
    157:(5,{2:2,3:1,13:1}),
    4318891:(2,{2:1,3:1,5:1,19:1,7577:1}),
    19:(2,{2:1,3:2}),7577:(3,{2:3,947:1}),
    947:(2,{2:1,11:1,43:1}),43:(3,{2:1,3:1,7:1}),
}
proved = {2}
def prime(n):
    if n in proved: return
    g, fac = CERT[n]
    assert prod(q**e for q,e in fac.items()) == n-1
    assert all(1<q<n and e>=1 for q,e in fac.items())
    for q in fac: prime(q)
    assert pow(g,n-1,n)==1
    for q in fac: assert gcd(pow(g,(n-1)//q,n)-1,n)==1
    proved.add(n)

Q=3999999999999999887
T=707106781
prime(Q)
assert Q<4*10**18
assert 8*T*T+2*T<Q
assert 8*(T+1)**2+2*(T+1)>Q
# Table 8: next record starts, with its preceding maximal gap.
for l,h,p,G in [(72,130,155921,72),(131,200,360653,86),(201,1475,20831323,180)]:
    assert l>=G and 8*h*h+2*h<p
assert 1476<=T
assert 3*1476+2*T<1453168141
assert sum(8*t*t for t in range(2,72))==974680
assert 2*sum(a-1 for a in range(2,289))==82656
print('Lucas certificates PASS:',len(proved),'primes; all range/count guards PASS')
