# Numerator -3 with denominator congruent to 2 modulo 3

Agent 68, 2026-12-15. **Proved companion lemma and ordinary-atom classification; the full P5.6 invariant triple is not yet determined.** This fills the complementary denominator class to the earlier p ≡ 1 (mod 3) minus-three theorem, but is not a complete solution of Haarmann et al. Problem 5.6 and does not change the original-solution count.

## Setup

Let Γ=<m,m+1,...,m+k>, 1≤k<m, and let s be a positive gap. Use the low-residue endpoint orientation from the existing dossier:
- forward: (M,W,β,δ)=(m,m+k,b,d);
- reverse: (M,W,β,δ)=(m+k,m,m+k-d,m-b);
- T=floor((M-1)/β).

Write k=pg, p=3h-1≥8, h≥3, and δ=(ap-3)g, a,g≥1, D=ap-3. Assume the standard low-orientation inequalities already established in the denominator proofs, in particular β≥δ, W>δT+k, and M>k. The result below concerns T≥p, so all listed tall heights lie in the pre-wrap range at residue zero.

For a positive start represented as x=qM+B, 0≤B<M, define its deficit A=kq-B. An element of height j is ordinary when A≥δj. Set
\[
e_j=k\left\lceil\frac{\delta j}{k}\right\rceil-\delta j.
\]
Since δ/g=ap-3, this is exactly e_j=g(3j mod p).

## Modular record theorem

**Theorem.** For p=3h-1, the strict record minima of e_1,e_2,...,e_p occur exactly at
\[
\boxed{j=1,\ h,\ p}.
\]
More explicitly,
\[
e_j=
\begin{cases}
3jg,&1\le j<h,\\
g,&j=h,\\
\ge2g,&h<j<p,\\
0,&j=p.
\end{cases}
\]

**Proof.** If j<h, then 3j<p, so 3j mod p=3j. At j=h, the identity 3h=p+1 gives residue one. If h<j<p, the residue r=3j mod p cannot be zero: that would force p|j, since 3 does not divide p. It cannot be one either: writing 3j=pq+1, the bounds p<3j<3p force q in {1,2}; modulo three, q≡1 (mod 3), hence q=1 and j=h, a contradiction. Thus r≥2. Finally 3p mod p=0. The strict record positions follow. The Lean file proves the residue bounds and the exact exceptional T mod p threshold with kernel-checked arithmetic. □

## Consequence: exact ordinary tall-atom spectrum

For T≥p, the ordinary tall atoms are precisely the following two height families (in addition to the height-one atoms):

1. For each integer 0≤R≤g,
   \[
   P_R=(q,B,j)=(ah-1,R,h).
   \]
   Its deficit is A=δh+g-R.
2. The height-p atom
   \[
   C=(q,B,j)=(D,0,p),\qquad D=ap-3.
   \]

Here (q,B,j) denotes the endpoint-coordinate element with start qM+B and height j.

**Existence and atomicity of P_R.** Its deficit A=δh+g-R is at least δh. Since T≥p>h, we have h≤T-1; and R≤g<β gives at least T-1 steps before the first horizontal wrap. Thus every point of the height-h progression stays in Γ. In a putative split, a horizontal carry is impossible because
\[
A=\delta h+g-R<\delta T+k<W.
\]
The two summand residues add to R, hence each is below β, and their heights are at most h-1≤T-1; both summands are therefore pre-wrap and must each pay their full δ-per-height deficit. For every split h=i+(h-i), the strict record property e_i>e_h, together with e_(h-i)≥0, forces
\[
\left\lceil\frac{\delta i}{k}\right\rceil+
\left\lceil\frac{\delta(h-i)}{k}\right\rceil=ah,
\]
whereas P_R has quotient ah-1. No split exists.

**Existence and atomicity of C.** Its start deficit is kD=δp. At residue zero the first wrap is after T steps, so the height-p progression is a member. In a split, a horizontal carry is impossible since δp<W. Its total residue is zero, so both summand residues must be zero. Their heights are below p≤T, hence pre-wrap. The strict record property e_i>e_p=0 forces the two minimum quotients to sum to D+1, but C has quotient only D.

**No other ordinary tall atoms.** For an ordinary element of height j≤T, quotient q, and residue B, we have q≥ceil(δj/k) and B≤kq-δj. If j is not one of the strict record positions, choose i<j with e_i≤e_j. Then
\[
\left\lceil\frac{\delta i}{k}\right\rceil+
\left\lceil\frac{\delta(j-i)}{k}\right\rceil=
\left\lceil\frac{\delta j}{k}\right\rceil.
\]
Write q₀=⌈δj/k⌉. The two minimum quotients sum to q₀, and their capacities e_i,e_(j−i) sum to e_j. Assign the excess q−q₀ quotient units to the first summand; the resulting two capacities sum to kq−δj≥B. Distribute B between them, so each new deficit pays δ times its height and the residue sum is carry-free. At record height h, any quotient q≥ah can be split because the two minimum quotients sum to ah; their combined capacity is k ah−δh=g+k≤kq−δh. The minimal quotient ah−1 instead forces B≤g, giving exactly P_R. At record height p, any q≥D+1 can be split because the two minimum quotients sum to D+1 and their combined capacity is k; the minimal quotient D forces B=0, giving C. For j>p, subtract the member C; the remaining height is positive and its deficit still pays δ per height, so the original element is reducible. This proves the classification.

## A useful local relation

Three height-h atoms can be replaced by one height-p atom and one height-one member. For R_1,R_2,R_3 in [0,g], put R=R_1+R_2+R_3≤3g. The two sides have the same total height and endpoint coordinates:
\[
3(ah-1)=D+a,\qquad 3h=p+1,
\]
and
\[
P_{R_1}+P_{R_2}+P_{R_3}=C+S_R,
\qquad S_R=(q,B,j)=(a,R,1).
\]
The singleton is a member because its deficit ka-R≥δ. Thus every ordinary factorization can be shortened by replacing any three P-atoms with C and a singleton; in particular a normal form needs at most two P-atoms.

## A small-deficit boundary residue

For a=1, the initial residue-zero rounding remainder is
\[
r_T=(-\delta T)\bmod k=g(3T\bmod p).
\]
Its threshold against the one-step deficit is characterized exactly:
\[
r_T\ge\delta=(p-3)g
\quad\Longleftrightarrow\quad
T\bmod p\in\{h-1,\,2h-1,\,p-1\}.
\]
Indeed, multiplication by 3 is invertible modulo p=3h−1, and these three residues map respectively to p−2, p−1, and p−3, the only residues at least p−3. This pins down the exceptional residue classes that a future a=1 first-wrap/ray proof must handle; it does not by itself establish ray atomicity or any invariant correction.

## What remains open

This establishes the residue spectrum, the complete ordinary tall-atom alphabet for T≥p, and a length-decreasing normalization move. It does **not** yet classify nonordinary finite atoms, prove the required global shortening/catenary bounds, construct all maximal-gap witnesses, or determine (Δ,μ,c) for this denominator class. Those are the next proof obligations. The small-deficit ray argument from the existing minus-three analysis appears adaptable because k-δ=3g, but the global invariant formulas and boundary corrections must be derived rather than inferred from the p≡1 (mod 3) case.

## Reproduction

- Lean arithmetic core: ../sims/MinusThreeTwo68.lean; run with --trust=0 --error=hasSorry -DwarningAsError=true; only standard propext/Quot.sound dependencies are reported.
- Exact regression: ../sims/check_minus_three_two68.py; 37,502,493 strict-record residues and 37,502,493 a=1 boundary-residue cases for 3≤h≤5000, plus literal monoid atom enumerations for eight forward T=p profiles (p=8,11,14,17; a=1,2 and g=1,2 where listed), confirming the predicted ordinary tall-atom sets. The finite monoid checks are corroboration only, not the proof of the infinite classification.
- No full monoid simulation is used as proof of the infinite classification.
