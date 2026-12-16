# Hadamard refinements: n=4 and all powers of two n>=8

Agent 36, 2026-12-15. **Author-level analytic bounds; independent review pending.** These refinements use a fixed Sylvester Hadamard sign matrix rather than averaging over all sign matrices.

## Theorem

For the convex-body cube–ball ratio Q(n,p) defined in [the main derivation](optimized-large-p-agent36.md),

- Q(4,p)<1 for every real p>=84;
- Q(n,p)<1 for every n=2^k>=8 and every real p>=15n.

These strengthen the general bounds p>=117n for n=3,4,5 and p>=64n for n>=6 in the indicated dimensions.

## Hadamard conditioning estimate

Define H_1=[1] and recursively H_(2m)=[[H_m,H_m],[H_m,-H_m]]. For n=4 or any n=2^k, this gives a Sylvester Hadamard matrix with H_n H_n^T=nI and |det H_n|=n^(n/2).

For independent uniform cube columns X_i, condition every entry X_ij to have the sign of (H_n)_ij and magnitude in [1-delta,1]. This event has probability (delta/2)^(n^2). Conditional independence and multilinearity give

    E(det X | event) = (1-delta/2)^n det H_n.

Jensen therefore gives

    D_p(C^n)^(1/p) >= (delta/2)^(n^2/p)
                         (1-delta/2)^n n^(n/2).

The ball cap estimate and D_p(B^n)^(1/p)<=1 are unchanged from the main derivation. Thus, with

    L_H(n) = kappa_n n^(n/2) / 2^n,

we obtain

    Q(n,p)^(1/n) <= L_H(n)^(-1/n)
       [(1-delta/2)(1-epsilon)]^(-1)
       (2/delta)^(n/p) (2/epsilon)^((n+1)/(2p)).       (H)

Choose delta=1/32 and epsilon=1/112, so the fixed prefactor is (64/63)(112/111).

## Dimension 4

Here kappa_4=pi^2/2 and L_H(4)=pi^2/2. Since pi>157/50,

    L_H(4)^(1/4) > 37/25,

certified by (37/25)^4 < (157/50)^2/2.

For p>=84,

    4/p <= 1/21,       5/(2p) <= 5/168.

Hence the two exponent factors in (H) are bounded by

    64^(1/21) 224^(5/168)
      = (2^73 7^5)^(1/168) < 36/25,

with exact certificate 2^73 7^5 25^168 < 36^168. Therefore

    Q(4,p)^(1/4)
      < (25/37)(64/63)(112/111)(36/25)
      = 258048/258741 < 1.

## Powers of two n>=8

Write n=2m. Then kappa_(2m)=pi^m/m! and

    L_H(2m) = (pi m/2)^m / m!.

For n=8 (m=4), the exact formula gives L_H(8)=2pi^4/3, and

    L_H(8)^(1/8) > 42/25,

certified by (42/25)^8 < 2(157/50)^4/3.

For n=2^k>=16, m>=8. Since log is increasing,

    log(m!) = sum_(j=1)^m log(j)
             <= integral_1^(m+1) log(x) dx
             = (m+1)log(m+1)-m,

so m! <= e^(-m)(m+1)^(m+1). The function log(m+1)/m is decreasing, hence for m>=8,

    m/(m+1) >= 8/9,
    (m+1)^(-1/m) >= 9^(-1/8) > 3/4,

where 9^(1/8)<4/3. Consequently,

    L_H(2m)^(1/m) >= (pi e/2) [m/(m+1)] (m+1)^(-1/m)
                    > pi e/3
                    > (157/50)(27/10)/3
                    > (42/25)^2.

Thus L_H(n)^(1/n)>42/25 for every power of two n>=8.

For p>=15n and n>=8,

    n/p <= 1/15,       (n+1)/(2p) <= 3/80.

The exponent factors are bounded by

    64^(1/15) 224^(3/80)
      = (2^141 7^9)^(1/240) < 163/100,

with exact certificate 2^141 7^9 100^240 < 163^240. Therefore

    Q(n,p)^(1/n)
      < (25/42)(64/63)(112/111)(163/100)
      = 29209600/29370600 < 1.

## Verification and scope

- [HadamardSpecial.lean](../sims/HadamardSpecial.lean) checks eight exact rational base, radical, and final-margin certificates under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true.
- [test_hadamard_special.py](../sims/test_hadamard_special.py) independently checks the same eight exact rational certificates.
- The analytic conditioning, Hadamard determinant, and integral factorial estimate are not claimed to be fully formalized in Lean. Independent review is required; no complete-solution count change.
