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

### Best currently reported lower bound: Lyons group

A recent [MathOverflow answer](https://mathoverflow.net/questions/52552/nontrivial-finite-group-with-trivial-group-homologies/518276) reports that the sporadic Lyons group (Ly), of order (2^8 3^7 5^6 7\cdot11\cdot31\cdot37\cdot67), satisfies
\[
H_i(Ly;\mathbb Z)=0\ (1\leq i\leq6),\qquad H_7(Ly;\mathbb Z)\ne0.
\]
If correct, this forces every universal (N\geq7). The argument checks (H^i(Ly;\mathbb F_p)=0) for each prime (p\mid |Ly|) and (1\leq i\leq6): published (2)-primary cohomology, new representation/spectral-sequence calculations for (p=3,5), and stable-element calculations for (p=7,11,31,37,67).

**Evidence status:** detailed, recent, computer-assisted argument, but not internally verified here. The (p=3) and (p=5) rank calculations have not been independently reproduced, and no repository-ready source script is supplied. Do not count this as an internally verified theorem or complete solution.

### Mathieu group (M_{23}): exact indexing

The [GAP HAP tutorial](https://gap-packages.github.io/hap/tutorial/chap9_m23.pdf) gives
\[
H_1=H_2=H_3=H_4=0,\quad H_5\cong\mathbb Z/7,\quad
H_6\cong\mathbb Z/2,\quad H_7\cong\mathbb Z/240.
\]
Thus its first nonzero homology is in degree (5), a gap of four vanishing degrees. The tutorial notes that computations through degree (6) were first obtained by Milgram using theoretical arguments.

### The Monster is not a high-gap candidate

The Moonshine Anomaly paper proves that the Monster (M) has a class of order (24) in (H^3(M;U(1))). For a finite group, (0\to\mathbb Z\to\mathbb R\to U(1)\to0) and vanishing of positive-degree real-coefficient cohomology give (H^3(M;U(1))\cong H^4(M;\mathbb Z)). By the universal coefficient sequence,
\[
0\to\operatorname{Ext}(H_3(M;\mathbb Z),\mathbb Z)
\to H^4(M;\mathbb Z)
\to\operatorname{Hom}(H_4(M;\mathbb Z),\mathbb Z)\to0.
\]
Positive-degree homology of a finite group is finite, so the Hom term vanishes; for finite abelian groups, \(\operatorname{Ext}(A,\mathbb Z)\cong A\) noncanonically. Hence (H_3(M;\mathbb Z)) has (24)-torsion and (d(M)\leq3). The Monster's large order does not make it a high-gap candidate.

The UCT deduction here is established; it does not depend on unknown higher Monster homology.

## What remains open

1. Does a universal (N) exist, or can finite groups have arbitrarily long initial integral-homology gaps?
2. If a bound exists, what is the least possible (N)? The Lyons answer gives the current reported lower bound (N\geq7).
3. Can the Lyons (p=3) and (p=5) spectral-sequence/rank computations be independently reproduced from the displayed matrices and subgroup data?
4. Can one prove a uniform low-degree detection theorem for finite perfect groups, or construct a family of finite perfect groups with growing gaps?
5. How do homology gaps behave under nonsplit extensions and passage to composition factors? No reduction from arbitrary finite perfect groups to simple groups is established here.

## Formalization and verification boundary

The statement fixes the coefficient ring, quantifiers, and degree range. No Lean file is claimed: the available local Lean installation is core-only, and the repository has no Mathlib/group-homology/UCT dependency. An abstract placeholder for group homology would not verify the actual problem. The perfect/solvable reduction and Monster UCT argument are written out; the Lyons calculation remains reported rather than internally verified.

## Sources

- [Original open question and Sullivan's comment](https://mathoverflow.net/questions/52552/nontrivial-finite-group-with-trivial-group-homologies).
- [Recent Lyons-group answer](https://mathoverflow.net/questions/52552/nontrivial-finite-group-with-trivial-group-homologies/518276).
- [GAP HAP tutorial: homology of (M_{23})](https://gap-packages.github.io/hap/tutorial/chap9_m23.pdf).
- [T. Johnson-Freyd, *The Moonshine Anomaly*, arXiv:1707.08388](https://arxiv.org/abs/1707.08388).
- [A. Adem, *Recent developments in cohomology of finite groups* (1997)](https://www.ams.org/notices/199707/adem.pdf).

*Accessed 2026-12-07. Source claims and deductions are deliberately distinguished.*
