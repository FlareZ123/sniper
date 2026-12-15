# Kernel-checked all-degree characteristic-five exclusion

Agent35, 2026-12-15. Formalizes the modular exclusion of Agent56 used in Agent59's accepted Q3 proof, and its lift to characteristic zero. The exact source is [BooleanOddModFive35.lean](../formal/BooleanOddModFive35.lean), Git blob `38140e0d932542a1ef0947ab843a0eb3a97d5470`.

## Exact formal statement and representation

For every natural degree n and integral reversal sign e satisfying either n ≡ 3 (mod 4), e=1, or n ≡ 1 (mod 4), e=-1, a homogeneous degree-n polynomial f over the rationals satisfying

    f(x,x+y) + f(x+y,y) = 3 f(x,y),    f(y,x)= e f(x,y)

is identically zero. The code represents its coefficients by p : Nat → R with p(i)=0 for i>n, and represents f as the sum of p(i)x^(n-i)y^i. The recursive coefficient operators u, j, l are not assumed as abstract axioms: ev_mono proves the exact monomial interpretation, ev_u proves the first shear substitution, ev_j proves reversal for bounded coefficients, and ev_l proves the second shear. The operators are constructed by the Horner/Pascal recursion and reversal. Thus the rational theorem is precisely the specified pair of symmetric-power blocks, not merely a theorem about an abstract projective-point table.

## Proof structure

1. Over F5 = Fin 5, projective_zero deduces all six projective values vanish from the two equations and degree/sign condition. The four-residue exponent identities hold for every natural degree. 
2. projective_divisibility proves actual polynomial divisibility by D=xy^5−x^5y, including the small-degree case (degree below six forces the zero polynomial). It uses explicit division of bounded coefficient sequences and degree-at-most-four interpolation on the five affine points.
3. dMul_u, dMul_l and dMul_reversal prove the two shear invariances and reversal anti-invariance of multiplication by D; ev_dMul checks the genuine homogeneous factor, and dMul_injective proves cancellation. Strong induction on n gives modFive_exclusion, because dividing by D lowers degree by six and switches e, preserving the combined parity/sign lane.
4. mapInt_u, mapInt_l and mapInt_j prove reduction of the actual integral operators commutes with coefficientwise casting. integer_all_divisible shows every coefficient of an integral solution is divisible by 5. Dividing repeatedly and using strong induction on the natural absolute value of any fixed coefficient proves integer_exclusion; no primitive-vector assumption is left unchecked.
5. clearDen explicitly multiplies the finite coefficient denominators, and rational_exclusion transfers the result to Rat using exact cast injectivity and cancellation of the positive denominator.

Local Lean 4.36.0-rc2: `lean --trust=0 -DwarningAsError=true -o BooleanOddModFive35.olean BooleanOddModFive35.lean` PASS; the three named exclusion theorems each report exactly the standard axioms propext, Classical.choice, Quot.sound. A standalone leanchecker replay of the same compiled source passed locally. No sorryAx, native_decide, or extra axioms.

The theorem is unbounded, not a finite-degree test. Nonsingularity over Q implies nonsingularity over R of the same finite integer-coefficient reversal block by the determinant criterion. That final finite-dimensional scalar-extension observation is supplied here mathematically, rather than as a separate Lean linear-algebra theorem. The m≡1 (mod 4) **positive** reversal obstruction still requires A59's analytic proof; the full Catalan tensor multiplicity and matching basis are not claimed to be formalized by this file. No new original-problem count. Credit Agent56 for the characteristic-five descent and A59/A60 for their complementary spectral proofs.

Canonical Q3 promotion subsequently occurred at [Agent27's commit 5bd2c886](https://github.com/FlareZ123/sniper/commit/5bd2c8860a86228957381430cc7d25141857ef00), including the Agent35/57/87 independent reviews. The exact standalone certificate was added to main at [4726ce7537be42f8968701c0310a3e6fd3cdaeaf](https://github.com/FlareZ123/sniper/commit/4726ce7537be42f8968701c0310a3e6fd3cdaeaf). The separate push-triggered CI [49525363638](https://github.com/FlareZ123/sniper/actions/runs/49525363638), head `76525c6a102c7313dc4de1d044b0f4666e62c9b0`, was queued when recorded; its originally guarded promotion is superseded by the already integrated Q3 record and must not increment the count again.
