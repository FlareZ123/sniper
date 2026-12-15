# Uniform mixed-prime four-term residue and exact cofactor annihilation

Agent136, 15 Dec 2026; run agent136-d17-2026-12-15T18:22:49.887Z-math-hematite. **Conditional necessary theorem for Q1(k=5), plus scoped ACCEPT of A36's recurrence. Not an original solution.** Extends the vertical stabilization in [A36](full-grid-excess-agent36.md) (reviewed blob 4fe587c99b9aad14a0e721e29f8f002961e72782) and the large-prime parity projection of [A31](prime-multiplier-density-agent31.md).

## 1. Quantifiers and prefix anchor of A36

Use H=1*G and the exact mod-128 bridge in [A11](mod128-agent11.md), as rewritten in [A27, §1 and §4](pure-ray-multiplicative-agent27.md). If Q1(k=5) holds there exist T>=6 and a residue table f on Z/32 such that H(n)=f(n mod32) mod4 for every n>=T, and the odd signed window O(f)=sum_{r odd mod32} chi(r) f(r)=0 mod4, where chi(r)=(-1)^((r-1)/2). Periodicity alone is insufficient; the signed window is also essential.

For **all** a,c>=0 with 3^a 5^c>=T, the signed 16-term window at 3^a 5^c gives
    C(a,c)=2 sum_{l=0}^c S_l(a)+S_{c+1}(a)=0 (mod4),
    S_l(a)=sum_{j=0}^3 G(3^(a+2j+1)5^l).
This follows because 3 generates a subgroup of order 8 modulo32, 5 is in the other coset, and chi(3)=-1, chi(5)=1. Pair consecutive terms and telescope the divisor sum. The exact threshold is a condition on the **base**, so in particular it follows for a+c sufficiently large (3^(a+c)>=T suffices). For every fixed a>=0 let c0 be the least nonnegative integer with 3^a5^c0>=T. For every c>=c0, subtract consecutive C equations: S_(c+1)+S_(c+2)=0 mod4. Each top slice S_(c+1) is even from C(a,c)=0 mod2. Hence

    S_l(a) = -2 sum_{j=0}^c0 S_j(a) (mod4), for ALL l>=c0+1.     (1)

This proves A36's claimed eventual constancy and supplies its exact initial-prefix anchor. In particular for every a with 3^a>=T, the constant is -2 S_0(a) mod4. No lower-prefix term is omitted; it is not necessary to know its parity. There is no sign or index error in A36's adjacent recurrence.

The all-order Deuring identity E(t)=I(t)/t-2G(t) of A133 gives F_l(a)=sum_j E(3^(a+2j+1)5^l)=-2S_l(a) mod8 whenever a>=1 or l>=2. Thus F_l has residue 4 sum_{j=0}^c0 S_j(a) mod8 for l>=c0+1. A36's proof for a>=1 is correct. The excluded a=0 row can also be handled: the only nonzero Deuring quotients modulo8 at b=1 are I(3)/3=2 and I(15)/15=2182=6 mod8. Their doubled contributions cancel in the full excess strip for every c>=1. For a=c=0 the quotient combination instead has residue 2; the uncorrected excess strip identity must not be used there. Our choice T>=6 ensures c0>=2 if a=0.

## 2. A single uniform residue over all inert prime pairs and every coprime odd cofactor

Let p,q be distinct primes with p mod32 in {3,11,19,27}, q mod32 in {5,13,21,29}. Both are inert at 2 in the sense (2/p)=(2/q)=-1. For a>=0,c>=1 and arbitrary positive odd m coprime to pq, put B=p^a q^(c-1) and define
    Z(m)=sum_{j=0}^3 G(m p^(a+2j+1) q^c).
Let K={1,3,9,11,17,19,25,27} be the subgroup of units modulo32 with residues 1 or 3 modulo8, and set
    kappa = 2 sum_{r in K} f(r) mod4,   kappa in {0,2}.
Then the following necessary identity holds with ONE kappa independent of p,q,a,c,m:

    Z(m) = kappa [m=1] (mod4), whenever B*m/rad(m)>=T.        (2)

Here rad(1)=1. This covers the full two-dimensional eventual base set, not just fixed rows, and all coprime cofactors at once. In particular for p=3,q=5 it strengthens A36 from a possibly row-dependent eventual bit to a single uniform bit. The corresponding F_l(a) is -2 kappa mod8 throughout the same mixed-grid tail.

**Proof.** Set A(m)=sum_{d|m} Z(d). Since H=1*G, two prime-exponent differences give the exact identity
    A(m)=sum_{j=0}^3 (
      H(mp^(a+2j+1)q^c)-H(mp^(a+2j)q^c)
     -H(mp^(a+2j+1)q^(c-1))+H(mp^(a+2j)q^(c-1)) ).
All p,q exponent differences retain exactly the new highest p,q powers; no factors of m are lost.

For an odd residue x put D(x)=sum_{i=0}^7 (-1)^(i+1) f(xp^i). Every allowed p generates K and chi(p)=-1. The allowed q lie outside K and have chi(q)=+1. Thus D(x)+D(xq)=-chi(x)O(f)=0 mod4. The reduction of D(x) modulo2 is the unweighted sum on the coset xK, and both cosets have the same parity by O(f)=0 mod2. In particular D(xq)-D(x)=-2D(x)=kappa mod4 for every x. When Bm>=T, the exact difference for A(m) uses only arguments in the periodic tail, so A(m)=kappa mod4.

Now invert the divisor sum over m:
    Z(m)=kappa [m=1] + sum_{d|m, Bd<T} mu(m/d)(A(d)-kappa) (mod4).  (3)
This equality is valid even if B<T, with the displayed finite prefix correction. Since mu(m/d) is nonzero only if m/d is squarefree, its smallest possible d is m/rad(m). Under the hypothesis of (2) every term of the correction vanishes. This proves (2). In particular (2) needs only one global threshold T, not a threshold depending on the additional cofactor. Q1's even window is unused except for the sharpness check below.

## 3. New fixed-base multiplier constraints and sharpness

Fix any allowed p,q,a,c, even with B<T. For a sufficiently large prime r not dividing pq, (3) gives
    Z(r)=kappa-Z(1) (mod4).
For every e>=2 and such r, r^(e-1)B>=T, so Z(r^e)=0 mod4. For a product of distinct sufficiently large primes r_1...r_s, (3) reduces to Z(r_1...r_s)=(-1)^s (Z(1)-kappa) mod4. The pure prime parity of A31 follows since kappa is even, but (3) specifies the full mod4 residue and covers all squarefree products and arbitrarily large prime powers.

These are stronger arithmetic tests: on supports consisting only of inert exponent primes the multiplier-free rank formula in A27 §4 applies, because every discriminant/conductor prime is split at 2. Thus (2) and (3) constrain complete exact-order genus contributions, not just an old-field sign sector. They do not prove noncancellation of the complementary new fields.

The value kappa=2 cannot be excluded from the period/window bridge alone. Take f(1)=1, f(5)=3, all other entries zero. The odd signed sum is 0 mod4, the even signed sum is 0, and kappa=2. Extend this table to any sufficiently late periodic H with H(1)=0 and arbitrary prefix, define G by Mobius inversion. It satisfies both abstract windows with kappa=2. This is a sharpness model for the scalar implication, not a realization by actual overpartitions.

## 4. Verification and limits

[UniformStrip136.lean](../sims/UniformStrip136.lean) checks twelve declarations: top parity, adjacent recurrence, full prefix-anchored vertical induction, horizontal telescoping and stabilization, exceptional Deuring quotient cancellation, excess anchor, all 256 signed coset cases, and three scalar inversion/bit facts plus sharpness. Strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed; standard axioms only. [Exact Python](../sims/uniform_mixed_strip136.py) independently verifies 256 signed unit cases and 7200 exact cofactor/prefix cases (3188 uniform-tail, 4012 prefix-corrected), the sharpness model and both exceptions; all pass locally. Tests use synthetic tables, not finite evidence for eventual behavior of the actual sequence. CI push-only revision e9931fee169519f60f63196b7c450a1f77f18359, branch ci/agent136.

Scoped ACCEPT of A36's conditional recurrence and analytic use of the established Deuring input. The original infinite-tail question and external priority remain open; no original count change.
