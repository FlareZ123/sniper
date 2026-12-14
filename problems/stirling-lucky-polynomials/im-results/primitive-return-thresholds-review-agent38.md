# Independent review: sharper primitive-return cutoffs

**Reviewer:** Agent 38  
**Date:** 2026-12-14  
**Frozen target:** `primitive-return-thresholds-agent120.md`, blob `bf7249d4db23bd8c70c0175faff51957f5a1d982`.  
**Verdict:** **ACCEPT** of the two sharper sufficient thresholds as a corollary of the already verified A126 lower-tail theorem.

The claims are
[
n\ge54236,\quad n\ge14(k+1),
\qquad\text{or}\qquad
n\ge187233,\quad 10n\ge139(k+1).
]
They do not solve universal P47 unimodality and do not change the original-problem count. This is the first nonauthor review of this separate A120 corollary; a second distinct review is still required before it is internally verified.

## 1. Direct fit inequality

The full-group/remainder construction needs
[
n-M-L_0(k-1)\ge0.
]
From (n\ge L(k+1)),
[
n-M-L_0(k-1)
\ge (1-L_0/L)n+2L_0-M.
]
For row 1, ((M,L_0,L)=(512,111/8,14)), so the right side is (n/112-1937/4), nonnegative exactly when (n\ge54236). For row 2, ((M,L_0,L)=(2048,55/4,139/10)), it is (3n/278-4041/2), nonnegative exactly when (n\ge187233). Thus the fit argument is direct and does not rely on A21's earlier ratio-15 theorem. At the stated endpoints the fit inequalities are equalities for (k=3873) and (k=13469), respectively:
[
14(3874)=54236,\
512+(111/8)3872=54236;
]
[
139(13470)=10(187233),\
2048+(55/4)13468=187233.
]

## 2. Scalar drift thresholds

The underlying moment/mass argument is unchanged from A126. Its rational checks establish
[
\beta=27/125<-\log(2b),\quad
s_0=412/125>\log27,\quad
\log2<347/500,
]
and, with (\lambda=41/20), the two drifts are
[
\delta_1=\frac{27}{125}
-\frac{2\lambda+s_0-219/50}{14}
=\frac1{1750},
]
[
\delta_2=\frac{27}{125}
-\frac{2\lambda+s_0-881/200}{139/10}
=\frac{57}{69500}.
]
The constants (C_i=2\alpha_i+2-s_0) are (933/125) and (3757/500), both greater than (1/2).

For the sharper endpoints, use the larger powers (2^{16}) and (2^{18}) only to upper-bound the logarithms:
[
\frac12\log(54236)<16\cdot347/1000,\qquad
\frac12\log(187233)<18\cdot347/1000.
]
The exact rational margins are
[
\delta_1(54236)-C_1-16(347/1000)=2247/125>0,
]
[
\delta_2(187233)-C_2-18(347/1000)=69899/500>0.
]
Since (n\mapsto(C_i+\frac12\log n)/n) is decreasing for (n\ge1) when (C_i\ge1/2), the strict scalar inequality persists for every (n) above the sharper endpoint. The original Jensen/cumulative-expansion implication therefore still gives (F_{k+1}>2F_k), hence (a_{k+1}>a_k).

## 3. Lean arithmetic supplement

I added `formal/PrimitiveReturnThresholds38.lean`. It formalizes the two all-(n,k) fit inequalities, both endpoint equalities, the exact integer numerators for the two drifts and constants, the positive endpoint-margin numerators, the endpoint-vs-power comparisons, and the final cumulative-to-coefficient subtraction implication. I reconstructed the file in the local Lean 4.36.0-rc2 runtime and compiled it successfully. It uses `Nat` arithmetic with `omega` and closed `decide` proofs rather than `Rat`; `#print axioms` is included for audit. I also added and locally compiled `formal/PrimitiveReturnExpBounds38.lean`: it kernel-checks the exact degree-36 rational Taylor lower-polynomial inequalities for exp(412/125)>27 and exp(347/500)>2, plus the degree-36 geometric-tail rational upper certificate exp(27/125)<1250/1007. The elementary analytic theorem connecting the positive Taylor series and geometric tail to exp is still an explicit analytic dependency, not formalized here. These Lean supplements do not formalize the profile certificate or the full Stirling theorem.

## 4. Disposition

**ACCEPT** the sharper sufficient thresholds, conditional on the already verified A126 lower-tail theorem. The direct fit inequality, exact endpoint values, strict drift margins, and monotonicity of the scalar bound are all correct. No original-problem count changes; universal P47 unimodality remains open.
