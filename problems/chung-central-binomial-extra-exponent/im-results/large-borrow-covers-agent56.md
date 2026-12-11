# Larger extra-exponent counterfamilies (borrow budgets 3 and 4)

**Claim.** For each (B\in\{3,4\}) there are infinitely many non-prime-power even integers (n) with distinguished prime (p) odd and extra exponent δ_2(n) >= B+1 in Chung's notation. In particular δ_2 >= 5 is attained infinitely often. This strengthens the negative answer in [the main proof](crt-counterfamily-agent56.md); it is not a second original solution. The computational existence of the two modular covers is established by exact integer checks below. Unboundedness is not claimed.

## Generalized covering lemma

Let B >= 2, K=2^B, r=B+2. Choose increasing positive integers a_i with a_1 >= B+1 and consecutive gaps at least B+1. Put n=2+sum_i 2^{a_i}. Then n=2 mod 4. For odd k, 1<k<n-1, Kummer's theorem and k*binom(n,k)=n*binom(n-1,k-1) give

v_2(binom(n,k)) = 1 + (number of binary borrows in subtracting k-1 from n-1).

If there are at most B borrows, they occur in runs ending at distinct 1-bits a_i of n-1; they cannot end at bit 0 because k-1 is even and has zero bit 0. No run can cross a gap between consecutive 1-bits, since that would exceed the total budget. A run ending at a_i of length j (1<=j<=B) begins by a 1 at position a_i-j of k-1. The intermediate j-1 bits are arbitrary, and bit a_i itself is zero to terminate the borrow. If no borrow ends there, bit a_i is zero or one in k-1. Thus

k = 1 + sum_i c_i 2^{a_i-B},   0<=c_i<=K,

where cost(0)=cost(K)=0, cost(c)=B-v_2(c) otherwise, and sum_i cost(c_i)<=B. The all-zero and all-K patterns correspond only to k=1,n-1, so are excluded. The complement pattern K-c corresponds to n-k and has identical cost.

Suppose we have a positive modulus M, separated exponents A_i, and for every remaining pattern up to complement a row (c,p,d,e) with p odd >1, d|M, 2^d=1 mod p, A_i=e_i mod d, and residues x_i=2^{e_i} mod p satisfying

2+sum_i x_i=0 mod p,     K+sum_i c_i x_i=0 mod p.

For every t>=0 put a_i=A_i+tM. Both n and Kk are divisible by p, hence p|gcd(n,k) (also for the complementary pattern), contradicting coprimality. Consequently every coprime interior k has v_2(binom(n,k))>=B+2.

The final central-band and odd distinguished-prime arguments of the main proof apply without modification: the leading binary power is 2^{a_r}; n is strictly between that power and 1.25 times that power, k=n/2-2 is an interior coprime index in the band, and irrational rotation of (A_r+tM) log_3(2) gives infinitely many t with a power of 3 in (2^{a_r},n]. Thus the largest prime power <=n is then odd, and δ_2>=B+1.

## Reproducible finite certificates

The generator [chung_general56.py](chung_general56.py) is a deterministic search (Python random seed 5601). For each complementary class, it chooses an unused large prime factor l of an order d=h*l of 2 modulo an odd p. It searches residue cosets with exponents e_i=R_i mod h, solves the two modular linear equations in two remaining free variables, and recovers discrete logarithms. This is **only a discovery algorithm**; the independent checker below verifies the whole cover with exact arithmetic, not relying on primality tests or heuristic search success.

The independent checker [verify_chung56.py](verify_chung56.py) exhaustively enumerates all (K+1)^r coefficient patterns, filters by cost, verifies disjoint complementary-pair coverage, checks every modular identity, checks the pairwise coprimality of all l and their coprimality with L0=lcm(h), reconstructs M and A by CRT, separates the exponents by multiples of M, and then verifies all congruences again using A mod d. No floating-point arithmetic is used.

Run with Python 3.13.5 and SymPy 1.14.0:

```sh
python chung_general56.py 3 150000
python chung_general56.py 4 500000
python verify_chung56.py /tmp/chung56-B3.json /tmp/chung56-B4.json
```

Actual checked output (canonical SHA-256 is over the complete generated certificate as sorted-key compact JSON):

```
B=3; r=5; patterns=1030; rows=515; L0=16; M digits=1903; sha256=af7694ecd17d2c6cacad64a7758f6df78a95343b57becdd44d929c23b7d97fde
B=4; r=6; patterns=8202; rows=4101; L0=32; M digits=19833; sha256=d964554b9759f08f67a9f2a8bdfea8a2a492e892b01a48ad6b1a9c7d24566c72
```

The B=3 run was also independently regenerated with the stated command and gave the same digest. The generator and checker are exact local file versions (Git blobs 2229b7300b2437d3339fdbd407eab77a68228aba and 67b0560732aabb73609af0db96dcdb561c727c9f). The stronger B=3,4 finite checks are not Lean formalizations, unlike the B=2 certificate in the main manuscript. They are reproducible computational proofs with exhaustive exact integer verification. The general construction gives a sufficient modular-cover criterion for arbitrary B, but existence of such covers for all B is unresolved; in particular no conjecture on primitive roots is assumed.
