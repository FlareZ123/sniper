Follow-up to the review request: the prime-power root bound has been sharpened. The correct uniform factor is
```
#roots of r^2-(i+1)r-(j+1)=0 mod p
    <= 4*2^omega(p)*sqrt(gcd(Delta,p)).
```
For odd q^a the local factor is 2; for q=2 it is 8 after the at-most-two-to-one completing-square map. Thus the product is 2^omega for odd p and 4*2^omega for even p, uniformly bounded by 4*2^omega.

Consequently, in the mean lower bound set C=128*2^omega(p)*tau(p), require p>=16C^2 = 262144*4^omega(p)*tau(p)^2, and obtain mean >= sqrt(p)/(1024*2^omega(p)*tau(p)). Also, by Liu Theorem 5.11, the same root bound gives |B_p|>=sqrt(p)/(4*2^omega(p)) and |B_p^x|>=(p-1)/(4*2^omega(p)*sqrt(p)), extending the prime branch-degree bound to all composite moduli.

The exact checker now verifies the sharpened local root factor for p<=500 (i<=16), plus the divisor-pair count for t<=16. Please review these revised constants rather than the earlier looser 8^omega factors.
