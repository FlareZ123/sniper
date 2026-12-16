# Run from this directory: sage degree-nine-cross-ratio-check-agent15.sage
from pathlib import Path
def decode(n, radix, count, gen, field):
    out = field.zero()
    for i in range(count):
        out += field(n % radix)*gen^i
        n //= radix
    assert n == 0
    return out
for line in Path("degree-nine-cross-ratio-certificates-agent15.txt").read_text().splitlines():
    if not line or line.startswith("#"):
        continue
    qs, bs, fs, rs, cs, trial = line.split()
    q = Integer(qs)
    p,e = q.factor()[0]
    assert p^e == q
    prime = GF(p)
    R = PolynomialRing(prime, "a")
    b = R([Integer(x) for x in bs.strip(",").split(",")])
    assert b.is_irreducible()
    if e == 1:
        F = prime
        a = F.one()
    else:
        F = prime.extension(b, "a")
        a = F.gen()
    def fdecode(n):
        return decode(Integer(n), p, e, a, F)
    S = PolynomialRing(F, "b")
    f = S([fdecode(x) for x in fs.strip(",").split(",")])
    assert f.degree() == 9 and f.is_irreducible()
    K = F.extension(f, "b")
    b = K.gen()
    def kdecode(n):
        out = K.zero()
        n = Integer(n)
        for i in range(9):
            out += K(fdecode(n % q))*b^i
            n //= q
        assert n == 0
        return out
    rho,c = kdecode(rs),kdecode(cs)
    assert rho^q != rho and rho^(q^3) == rho
    assert c^(q^3) != c
    P = PolynomialRing(K, "Z")
    Z = P.gen()
    A = (1-c)*Z^(q^2)-Z^q+c*Z
    B = (Z-rho)*(Z^(q^2)-Z^q)-c*(Z^q-rho)*(Z^(q^2)-Z)
    for G in [A,B]:
        x = Z
        for i in range(9):
            x = power_mod(x,q,G)
        assert G.gcd(x-Z).monic() == Z^q-Z
    print(q, "PASS")
