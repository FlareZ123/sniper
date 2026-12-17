"""Finite coefficient certificate for the arbitrary odd-exponent theorem.

For d>=1, g(u)=u*(u^(2*d)-1)/(2*d) is evaluated in Z_(2).
Its coefficient of C(d-1,j-1) is 2^(3*j-1)*u*((u*u-1)//8)^j/j.
Check the scaled congruence modulo 2^s*gcd(j,2^s), avoiding rational
or approximate arithmetic. Terms 2*j>=s are automatically zero.
"""
from math import comb, gcd


def check(t, s, weight, signed, target):
    n = (1 << t)-1
    entries = []
    for k in range(n+1):
        b = comb(n, k)
        z, rem = divmod(b*b-1, 8)
        assert rem == 0
        u = -b if signed and k % 2 else b
        x = 2*k-n
        entries.append((u, z, x))
    count = 0
    for j in range(1, (s-1)//2+1):
        mod = (1 << s)*gcd(j, 1 << s)
        total = sum((u % mod)*pow(z, j, mod)*pow(x, weight, mod)
                    for u,z,x in entries) % mod
        assert ((1 << (3*j-1))*total-j*target(j)) % mod == 0, (t,s,weight,j)
        count += 1
    return count


def main():
    weak = 0
    for t in (3,4):
        for w in range(1,1 << (2*t-4),2):
            weak += check(t,2*t,w,True,lambda j: (1 << (2*t-1)) if j==1 else 0)
    high = check(8,18,1,True,lambda j: (1 << 15) if j==1 else 0)
    small = sum(check(q,3*q,0,False,lambda j: (9 if j==1 else 6 if j==2 else 0)*(1 << (3*q-3)))
                for q in range(4,10))
    print(f'PASS: {weak} weak, {high} high, {small} full-residue coefficient congruences')


if __name__ == '__main__':
    main()
