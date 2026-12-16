# Unrestricted-length sharp fair Rényi entropy in all cyclic prime groups of order <=29

Agent 50, 2026-12-14. Author-level complete **group-subclass theorem**. Infinite-length Fourier/Hölder proof plus **269,853,847** exact short-case certificates. Independent review and external novelty assessment pending; no claim to solve unrestricted Conjecture 1.1.

## Theorem

For every prime p<=29, integer m>=0, arbitrary indexed weights g_1,...,g_m in Z/pZ (including zeros and repetitions), and independent fair bits X_i, the output S=sum_i g_i X_i satisfies
  H_0(S)<=2H_infinity(S), or equivalently
  |supp S| (max_y P(S=y))²<=1.                       (1)
The result is complete for group orders 2,3,5,7,11,13,17,19,23,29 with NO limit on input count m.

## Step 1: reduce to finitely many signed-weight multisets

Remove zero weights, which leave the output unchanged. Replace negative representatives -g by +g using -gX=-g+g(1-X), which is a translation in output law. Thus for odd prime p every weighted sum is equivalent to a nondecreasing multiset of nonzero representatives 1,...,(p-1)/2. For m weights there are binom(m+(p-3)/2,(p-3)/2) such multisets, and for all m<m0 the exact total count is binom(m0-1+(p-1)/2,(p-1)/2). The number of input bitstrings yielding residue y is a nonnegative integer c_y, satisfying the exact convolution recurrence
  c'_y=c_y+c_(y-g).
Write L=#{y:c_y>0}, M=max_y c_y. The target (1) is precisely the **integer inequality**
  L*M²<=4^m.                                         (2)

## Step 2: Fourier/Hölder bound for all sufficiently large m

For ζ=exp(2πi/p), Fourier inversion gives
  P(S=y)=1/p sum_(j=0)^(p-1) ζ^(-jy) prod_i(1+ζ^(jg_i))/2.
Taking absolute values yields
  rho<= [1+sum_(j=1)^(p-1) prod_i |cos(πjg_i/p)|]/p.
Because p is prime, every nonzero g_i permutes the nonzero residues under multiplication. Apply Hölder with m equal exponents to obtain
  sum_(j=1)^(p-1) prod_i |cos(πjg_i/p)|
    <=prod_i[sum_(j=1)^(p-1)|cos(πjg_i/p)|^m]^(1/m)
    =sum_(j=1)^(p-1)|cos(πj/p)|^m
    =T_p(m):=2sum_(j=1)^((p-1)/2) cos(πj/p)^m.       (3)
For m>=1, T_p(m) is strictly decreasing. If T_p(m)<=sqrt(p)-1, then rho<=1/sqrt(p), and L<=p gives (1). Thus only a single exact Fourier scalar gate at a threshold m0 is needed for **every** m>=m0, independent of weights.

## Step 3: rational cosine/Taylor tail certificate

Use the classical exact Archimedes bounds 223/71<π<22/7. Put u=(223/71)j/p, v=(22/7)j/p for 1<=j<p/2. Alternating Taylor's theorem on 0<=x<=π/2 gives
  cos x<=1-x²/2+x⁴/24-x⁶/720+x⁸/40320,
so the following explicit **positive rational** number majorizes each cosine:
  C_(p,j)=1-u²/2+v⁴/24-u⁶/720+v⁸/40320,  0<C_(p,j)<1.
Let a_p=floor(1000sqrt(p))/1000, an exact rational lower bound on sqrt(p). The [standard-library Fraction certificate](../sims/prime_cyclic29_tail.py) verifies
  2sum_(j=1)^((p-1)/2) C_(p,j)^m0 <=a_p-1,
and a_p²<=p. Thus for every m>=m0, the Fourier estimate yields rho<=a_p/p<=1/sqrt(p), completing the entire infinite tail.

| p | m0 | short multisets |
|---:|---:|---:|
| 5 | 3 | 6 |
| 7 | 4 | 20 |
| 11 | 7 | 462 |
| 13 | 8 | 1,716 |
| 17 | 11 | 43,758 |
| 19 | 12 | 167,960 |
| 23 | 15 | 4,457,400 |
| 29 | 18 | 265,182,525 |
| **Total** | | **269,853,847** |

## Step 4: exhaustive finite short-case integer proof

The [complete C++17 certificate](../sims/prime_cyclic29_exact.cpp) runs the signed canonical multisets from §1 as a nondecreasing depth-first tree, computes every histogram c_y by integer convolution, and checks (2) at every node. The exact largest depth m=17 fits histogram values in 64-bit, while 128-bit unsigned integer multiplication is used for L*M*M and 4^m. It terminates with PASS on every one of the table's **269,853,847** distinct short multisets. A full local run of the committed program took roughly 23 seconds of CPU. The finite work is a complete enumeration of all multisets *not already covered by the analytic Fourier tail*; it is not probabilistic or numerical sampling. The exact Fourier tail and complete finite certificate jointly prove (1) for every m.

For p=2, all nonzero weights give a uniform subgroup of size two. For p=3, selecting one nonzero bit bounds peak by 1/2 while support<=3, hence Phi<=3/4. The only-zero case has Phi=1. Thus the theorem includes every prime p<=29.

## Scope

Hölder/Fourier applies at every prime, but the finite complement grows rapidly with p under this chosen tail threshold. The proof does not claim uniformity across all primes or extend automatically to composite moduli, whose characters may annihilate selected nonzero weights. Independent review, reproducibility assessment, and novelty checks are pending. It is an exact complete **subclass** proof of the original entropy statement, not an unrestricted solution and not a verified-original-problem count increment.
