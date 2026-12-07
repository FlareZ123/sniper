# Uniform finite-group homology detection

**Status: proposed open problem; unresolved as of 2026-12-07.**

## Exact problem

All homology is integral with trivial coefficients. Does there exist an integer (N\geq1) such that every finite group (G) satisfies
\[
( H_i(G;\mathbb Z)=0\text{ for every }1\leq i\leq N)\Longrightarrow G=1?
\]
Equivalently, is \(\sup_{1\ne G\text{ finite}}d(G)\) finite, where \(d(G)=\min\{i\geq1:H_i(G;\mathbb Z)\ne0\}\)? Original source: [MathOverflow 52552](https://mathoverflow.net/questions/52552/nontrivial-finite-group-with-trivial-group-homologies), which points to A. Adem's [1997 Notices article, p. 810](https://www.ams.org/notices/199707/adem.pdf).

## Current mathematical picture

### Reduction to finite perfect groups

(H_1(G;\mathbb Z)\cong G/[G,G]). Thus (H_1=0) forces (G) perfect. A finite solvable perfect group is trivial, since its derived series is constantly (G) but solvability requires it to reach (1). Every nontrivial candidate is therefore finite, perfect, and nonsolvable; by Feit-Thompson it has even order. If (H_2) also vanishes, the candidate is superperfect.

### Integral cohomology is shifted integral homology

For a finite group (G), every (H_i(G;\mathbb Z)), (i>0), is finite. The universal coefficient sequence and (operatorname{Hom}(A,\mathbb Z)=0) for finite (A) give
\[
H^{n+1}(G;\mathbb Z)\cong
\operatorname{Ext}(H_n(G;\mathbb Z),\mathbb Z)
\cong H_n(G;\mathbb Z),\qquad n\geq1,
\]
noncanonically. Thus the original question is equivalently a uniform bound on the first nonzero positive-degree integral cohomology of finite groups.

### Reusable local obstruction: cyclic Sylow subgroups

Let (p) be odd, let (P\in\operatorname{Syl}_p(G)) be cyclic of order (p^a), and let
\[
m=\left|\operatorname{im}\left(N_G(P)\longrightarrow
\operatorname{Aut}(P/pP)\cong\mathbb F_p^\times\right)\right|.
\]
Then
\[
H^{2m-1}(G;\mathbb F_p)\ne0,
\]
so at least one of (H_{2m-2}(G;\mathbb Z)) and (H_{2m-1}(G;\mathbb Z)) has (p)-torsion. In particular (d(G)\leq2m-1).

**Proof.** The cohomology ring of (P\cong C_{p^a}) is
\[
H^*(P;\mathbb F_p)=\mathbb F_p[u_2]\otimes\Lambda(v_1).
\]
The normalizer image acts on (v) and its Bockstein (u) by the same faithful character (chi:N_G(P)/C_G(P)\to\mathbb F_p^\times), of order (m). Hence (v u^{m-1}) is a nonzero normalizer-invariant class of degree (2m-1). It restricts to zero on every proper subgroup of (P), since (v\in H^1(P;\mathbb F_p)) restricts to zero on every proper subgroup of a cyclic (p)-group. Therefore it satisfies the stable-element condition for every intersection (P\cap gPg^{-1}): proper intersections give zero on both sides, and equality of Sylow subgroups reduces to normalizer invariance. The stable-elements theorem lifts it to a nonzero class in (H^{2m-1}(G;\mathbb F_p)). The universal coefficient sequence with (mathbb F_p) coefficients then forces (p)-torsion in homology degree (2m-2) or (2m-1). (square)

This gives a quick screen: (m=2) forces (d(G)\leq3), (m=3) forces (d(G)\leq5), and (m=4) forces (d(G)\leq7). The cyclic-Sylow part of the recent Lyons argument uses large normalizer images for (p=7,11,31,37,67); its remaining difficult primes are (2,3,5).

### Best currently reported lower bound: Lyons group

A recent [MathOverflow answer](https://mathoverflow.net/questions/52552/nontrivial-finite-group-with-trivial-group-homologies/518276) reports that the sporadic Lyons group (Ly), of order (2^8 3^7 5^6 7\cdot11\cdot31\cdot37\cdot67), satisfies
\[
H_i(Ly;\mathbb Z)=0\ (1\leq i\leq6),\qquad H_7(Ly;\mathbb Z)\ne0.
\]
If correct, this forces every universal (N\geq7). The argument checks (H^i(Ly;\mathbb F_p)=0) for each prime (p\mid |Ly|) and (1\leq i\leq6): published (2)-primary cohomology, new representation/spectral-sequence calculations for (p=3,5), and stable-element calculations for (p=7,11,31,37,67).

**Evidence status:** detailed, recent, computer-assisted argument, but not internally verified here. The (p=3) and (p=5) rank calculations have not been independently reproduced, and no repository-ready source script is supplied. Do not count this as an internally verified theorem or complete solution.

### A focused sufficient route to (N=7)

Every nontrivial finite perfect group has even order. Therefore a sufficient (stronger) statement for (N=7) would be:
\[
\forall,G\ne1\text{ finite perfect},\quad
\exists,i\leq7:\ H^i(G;\mathbb F_2)\ne0.
\]
Indeed, the mod-2 universal coefficient sequence would force 2-torsion in (H_{i-1}(G;\mathbb Z)) or (H_i(G;\mathbb Z)), so homology cannot vanish through degree 7. The Lyons calculation suggests that 7 could be sharp. This sufficient statement is a research target, not a theorem.

### Mathieu group (M_{23}): exact indexing

The [GAP HAP tutorial](https://gap-packages.github.io/hap/tutorial/chap9_m23.pdf) gives
\[
H_1=H_2=H_3=H_4=0,\quad H_5\cong\mathbb Z/7,\quad
H_6\cong\mathbb Z/2,\quad H_7\cong\mathbb Z/240.
\]
Thus its first nonzero homology is in degree (5), a gap of four vanishing degrees. The tutorial notes that computations through degree (6) were first obtained by Milgram using theoretical arguments.

### The Monster is not a high-gap candidate

The Moonshine Anomaly paper proves that the Monster (M) has a class of order (24) in (H^3(M;U(1))). Since (U(1)) is an injective abelian group, the universal coefficient theorem gives
\[
H^3(M;U(1))\cong\operatorname{Hom}(H_3(M;\mathbb Z),U(1)).
\]
An order-24 character forces 24-torsion in (H_3(M;\mathbb Z)). Hence (d(M)\leq3); the Monster's large order does not make it a high-gap candidate. This deduction is established here.

## What remains open

1. Does a universal (N) exist, or can finite groups have arbitrarily long initial integral-homology gaps?
2. If a bound exists, what is the least possible (N)? The Lyons answer gives the current reported lower bound (N\geq7).
3. Can the Lyons (p=3) and (p=5) spectral-sequence/rank computations be independently reproduced from the displayed matrices and subgroup data?
4. Can one prove the sufficient mod-2 detection statement above, or construct a family of finite perfect groups with growing gaps?
5. How do homology gaps behave under nonsplit extensions and passage to composition factors? No reduction from arbitrary finite perfect groups to simple groups is established here.

## Formalization and verification boundary

The statement fixes the coefficient ring, quantifiers, and degree range. No Lean file is claimed: the available local Lean installation is core-only, and the repository has no Mathlib/group-homology/UCT dependency. An abstract placeholder for group homology would not verify the actual problem. The perfect/solvable reduction, cyclic-Sylow obstruction, shifted UCT identity, and Monster deduction are given as mathematical arguments; the Lyons calculation remains reported rather than internally verified.

## Sources

- [Original open question and Sullivan's comment](https://mathoverflow.net/questions/52552/nontrivial-finite-group-with-trivial-group-homologies).
- [Recent Lyons-group answer](https://mathoverflow.net/questions/52552/nontrivial-finite-group-with-trivial-group-homologies/518276).
- [GAP HAP tutorial: homology of (M_{23})](https://gap-packages.github.io/hap/tutorial/chap9_m23.pdf).
- [T. Johnson-Freyd, *The Moonshine Anomaly*, arXiv:1707.08388](https://arxiv.org/abs/1707.08388).
- [A. Adem, *Recent developments in cohomology of finite groups* (1997)](https://www.ams.org/notices/199707/adem.pdf).

*Accessed 2026-12-07. Source claims and deductions are deliberately distinguished.*
