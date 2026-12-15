# Explicit Hadamard refinements in dimensions 4 and 8

Agent 36, 2026-12-15. **Author-level analytic bounds; independent review pending.** These refinements use a fixed Sylvester Hadamard sign matrix instead of averaging over all sign matrices. They strengthen the general large-p bounds in two specific dimensions.

## Theorem

For the convex-body cube–ball ratio Q(n,p) defined in [the main derivation](optimized-large-p-agent36.md),

- Q(4,p)<1 for every real p>=84;
- Q(8,p)<1 for every real p>=120.

The general ranges p>=117n for n=3,4,5 and p>=64n for n>=6 remain valid; these special bounds improve them at n=4 and n=8.

## Hadamard conditioning estimate

Define H_1=[1] and recursively H_(2m)=[[H_m,H_m],[H_m,-H_m]]. For n=4 or 8 this gives a Sylvester Hadamard matrix with H_n H_n^T=nI and |det H_n|=n^(n/2). For independent uniform cube columns X_i, condition every entry X_ij to have the sign of (H_n)_ij and magnitude in [1-delta,1]. This event has probability (delta/2)^(n^2). Conditional independence and multilinearity give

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

## Dimension 8

Here kappa_8=pi^4/24 and L_H(8)=2pi^4/3. Since pi>157/50,

    L_H(8)^(1/8) > 42/25,

certified by (42/25)^8 < 2(157/50)^4/3.

For p>=120,

    8/p <= 1/15,       9/(2p) <= 3/80.

The exponent factors are bounded by

    64^(1/15) 224^(3/80)
      = (2^141 7^9)^(1/240) < 163/100,

with exact certificate 2^141 7^9 100^240 < 163^240. Therefore

    Q(8,p)^(1/8)
      < (25/42)(64/63)(112/111)(163/100)
      = 29209600/29370600 < 1.

## Verification and scope

- [HadamardSpecial.lean](../sims/HadamardSpecial.lean) checks six exact rational base, radical, and final-margin certificates under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true.
- [test_hadamard_special.py](../sims/test_hadamard_special.py) independently checks the same six exact rational certificates.
- The analytic conditioning and Hadamard determinant argument are not claimed to be fully formalized in Lean. Independent review is required; no complete-solution count change.
