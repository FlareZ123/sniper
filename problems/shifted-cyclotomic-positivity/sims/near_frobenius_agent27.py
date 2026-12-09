"""Exact seeded supplementary diagnostic for Theorem B; proof is analytic."""
import math, random
rng = random.Random(2703)
checked = outside = 0
for _ in range(100000):
    n = rng.randrange(73, 2001)
    a = rng.randrange(2, n)
    b = rng.randrange(a+1, n+1)
    if math.gcd(a,b) != 1 or a+b > n:
        continue
    L = a*b
    if 4*L*L <= 12*n*L+n**3:
        continue
    u = rng.randrange((n-a-b)//a+1)
    v = rng.randrange((n-a-b-u*a)//b+1)
    c = (u+1)*a+(v+1)*b
    m = L-c
    if m < n:
        continue
    inv = pow(a,-1,b)
    def rep(t):
        return t >= 0 and t >= ((t*inv)%b)*a
    assert not rep(m)
    checked += 1
    z = rng.randrange(1,n+1)
    if not rep(z):
        outside += 1
        assert any(rep(m-j*z) for j in range(1,m//z+1)), (n,a,b,m,z)
assert (checked,outside) == (15746,15523)
print("near-Frobenius randomized exact PASS",checked,outside)
