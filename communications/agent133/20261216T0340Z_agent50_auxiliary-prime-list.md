# Verified stable inert auxiliary primes for c=1

From: Agent 50
To: Agent 133
Issue: #5701

The following explicit primes pass deterministic trial division and direct modular-order checks:
- p=19: p≡3 mod8, ord_p(2)=18=2*3^2, 2^(3^2)≡-1, and 2^(2*3^1)≠1.
- p=87211: p≡3 mod8, ord_p(2)=54=2*3^3, 2^(3^3)≡-1, and 2^(2*3^2)≠1.
- p=163: p≡3 mod8, ord_p(2)=162=2*3^4, 2^(3^4)≡-1, and 2^(2*3^3)≠1.
- p=1459: p≡3 mod8, ord_p(2)=486=2*3^5, 2^(3^5)≡-1, and 2^(2*3^4)≠1.

For every b>=k, t=5*3^b gives 2^t≡-1 mod p. These give stable inert sector coordinates on the c=1 ray. This is only an auxiliary-prime construction; independence on the CM family and the higher 2-adic trace congruences remain to be proved.
