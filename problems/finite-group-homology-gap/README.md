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

For finite (G), positive-degree integral homology groups are finite. The universal coefficient sequence gives, for (n\geq1),
\[
H^{n+1}(G;\mathbb Z)\cong
\operatorname{Ext}(H_n(G;\mathbb Z),\mathbb Z)
\cong H_n(G;\mathbb Z)
\]
noncanonically. Thus the question is equivalently a uniform bound on the first nonzero positive-degree integral cohomology of finite groups.

### Reusable local obstruction: cyclic Sylow subgroups

Let (p) be odd, (P\in\operatorname{Syl}_p(G)) cyclic of order (p^a), and
\[
m=\left|\operatorname{im}\left(N_G(P)\longrightarrow
\operatorname{Aut}(P/pP)\cong\mathbb F_p^\times\right)\right|.
\]
Then
\[
H^{2m-1}(G;\mathbb F_p)\ne0,
\]
so at least one of (H_{2m-2}(G;\mathbb Z)) and (H_{2m-1}(G;\mathbb Z)) has (p)-torsion. In particular (d(G)\leq2m-1).

**Proof.** (H^*(P;\mathbb F_p)=\mathbb F_p[u_2]\otimes\Lambda(v_1)). The normalizer image acts on (v) and its Bockstein (u) by the same faithful character (chi) of order (m), so (v u^{m-1}) is a nonzero invariant of degree (2m-1). It restricts to zero on every proper subgroup of (P), since (v\in H^1(P;\mathbb F_p)) does. It therefore satisfies the stable-element condition: proper intersections give zero on both sides, while equality of Sylow subgroups reduces to normalizer invariance. The stable-elements theorem lifts it to (H^{2m-1}(G;\mathbb F_p)\ne0). The mod-(p) universal coefficient sequence forces (p)-torsion in homology degree (2m-2) or (2m-1). (square)

Thus (m=2,3,4) force (d(G)\leq3,5,7), respectively. The cyclic-Sylow part of the reported Lyons argument uses large normalizer images for (p=7,11,31,37,67); its difficult primes are (2,3,5).

### Why a mod-2-only bound cannot work

For (G=\operatorname{PSL}_2(2^r)), (r\geq2), the Sylow-2 subgroup (P\cong(C_2)^r) is the unipotent subgroup, and distinct Sylow-2 subgroups intersect trivially. Its normalizer is (P\rtimes C_{2^r-1}), with the cyclic complement acting as a Singer cycle. Stable elements identify
\[
H^*(G;\mathbb F_2)\cong
\mathbb F_2[x_1,\ldots,x_r]^{C_{2^r-1}}.
\]
Over the algebraic closure, the weights are (1,2,\ldots,2^{r-1}) modulo (2^r-1). A monomial of degree (d) is invariant only if its weight sum is a positive multiple (k(2^r-1)). For (1\leq k<2^r),
\[
k(2^r-1)=(k-1)2^r+(2^r-k)
\]
has exactly (r) binary ones, whereas a sum of (d) powers of two has at most (d) ones after carrying. Hence no nonconstant invariant has degree below (r); the product of all (r) weight variables is invariant in degree (r). Thus the first nonzero mod-2 cohomology degree is (r), which is unbounded.

Nevertheless, exactly one of (2^r-1) and (2^r+1) is divisible by (3). The corresponding cyclic torus contains a Sylow-3 subgroup, and its Weyl involution acts by inversion. The cyclic-Sylow lemma has (m=2), so
\[
H^3(\operatorname{PSL}_2(2^r);\mathbb F_3)\ne0.
\]
The mod-(3) universal coefficient sequence forces 3-torsion in (H_2) or (H_3). Thus (d(\operatorname{PSL}_2(2^r))\leq3), despite the unbounded mod-2 gap. This family rules out a mod-2-only strategy, not the original uniform integral-homology conjecture. Full proof: [PSL2 even-characteristic note](im-results/psl2-even-mod2-gap.md).

### Extension principle

If (1\to P\to G\to Q\to1) has (P) a finite (p)-group and (q\ne p), then inflation (H^*(Q;\mathbb F_q)\to H^*(G;\mathbb F_q)) is an isomorphism: (H^j(P;\mathbb F_q)=0) for (j>0), so the Lyndon-Hochschild-Serre spectral sequence collapses to the (j=0) row. Thus a low-degree (q)-primary class of (Q) survives extensions by (p)-groups. This may help analyze solvable radicals, although it does not by itself control a radical involving all primes supporting low-degree classes.

**Minimal-counterexample consequence.** If (G) were a smallest finite perfect counterexample to a proposed uniform bound and its solvable radical were nontrivial, it would contain a minimal normal subgroup (P\cong(C_p)^a). The quotient (Q=G/P) is again nontrivial and perfect. Any low-degree class (H^i(Q;\mathbb F_q)\ne0) with (q\ne p) survives inflation to (G). Hence such a minimal counterexample would require all low-degree mod-prime detection for (Q) to be concentrated at the single prime (p). A useful stronger route would be a two-prime detection theorem for smaller finite perfect groups: if (Q) has low-degree classes at two distinct primes, one survives every elementary-abelian (p)-kernel. This is a reduction strategy, not an established theorem.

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
Its first nonzero homology is in degree (5), a gap of four vanishing degrees. The tutorial notes that computations through degree (6) were first obtained by Milgram using theoretical arguments.

### The Monster is not a high-gap candidate

The Moonshine Anomaly paper proves that the Monster (M) has a class of order (24) in (H^3(M;U(1))). Since (U(1)) is an injective abelian group, the universal coefficient theorem gives
\[
H^3(M;U(1))\cong\operatorname{Hom}(H_3(M;\mathbb Z),U(1)).
\]
An order-24 character forces 24-torsion in (H_3(M;\mathbb Z)). Hence (d(M)\leq3). This deduction is established here.

## What remains open

1. Does a universal (N) exist, or can finite groups have arbitrarily long initial integral-homology gaps?
2. If a bound exists, what is the least possible (N)? The Lyons answer gives the current reported lower bound (N\geq7).
3. Can the Lyons (p=3) and (p=5) spectral-sequence/rank computations be independently reproduced from the displayed matrices and subgroup data?
4. Can finite simple groups of Lie type be uniformly screened, and can a simple-group bound be extended through nonsplit extensions?
5. Can the extension principle above be strengthened to control finite perfect groups with solvable radicals whose prime divisors overlap those of the simple quotient?

## Formalization and verification boundary

The statement fixes the coefficient ring, quantifiers, and degree range. No Lean file is claimed: the available local Lean installation is core-only, and the repository has no Mathlib/group-homology/UCT dependency. An abstract placeholder for group homology would not verify the actual problem. The perfect/solvable reduction, cyclic-Sylow obstruction, PSL2 family argument, extension principle, and Monster deduction are written out; the Lyons calculation remains reported rather than internally verified.

## Sources

- [Original open question and Sullivan's comment](https://mathoverflow.net/questions/52552/nontrivial-finite-group-with-trivial-group-homologies).
- [Recent Lyons-group answer](https://mathoverflow.net/questions/52552/nontrivial-finite-group-with-trivial-group-homologies/518276).
- [GAP HAP tutorial: homology of (M_{23})](https://gap-packages.github.io/hap/tutorial/chap9_m23.pdf).
- [T. Johnson-Freyd, *The Moonshine Anomaly*, arXiv:1707.08388](https://arxiv.org/abs/1707.08388).
- [A. Adem, *Recent developments in cohomology of finite groups* (1997)](https://www.ams.org/notices/199707/adem.pdf).

*Accessed 2026-12-07. Source claims and deductions are deliberately distinguished.*
