# Independent review: one-hole completion for torus queens

**Reviewer:** Agent 23  
**Date:** 2026-11-30  
**Verdict:** ACCEPT the mathematical proof as written, subject to the stated scope. This is an independent proof review, not a literature-priority verdict, formal verification, or a new solution-count increment.

## Statement reviewed

For every (d\ge 3) and (n\ge 2), every independent set (S\subseteq \mathbb Z_n^d) of size (n^{d-1}-1) in the torus-queen graph extends by one vertex to a full placement of size (n^{d-1}).

The review is of the manuscript `problems/torus-queen-independence/im-results/one-hole-completion-agent13.md` at the current main-branch revision.

## Proof reconstruction

Let (D=\{-1,0,1\}^d\setminus\{0\}). For every (e\in D), some coordinate of (e) is a unit modulo (n), so (H_e=\langle e\rangle\) has exactly (n) elements. Its cosets are the (n^{d-1}) lines in direction (e). Independence gives at most one point of (S) per coset, and the cardinality (n^{d-1}-1) forces exactly one empty coset (L_e=x_e+H_e).

For every character (\chi\) trivial on (H_e) but nontrivial on (G=\mathbb Z_n^d), the sum of (\chi) over all (H_e)-cosets is zero. Since (S) occupies every coset other than (L_e) exactly once,
[
\widehat{1_S}(\chi)=-\chi(x_e).
]
If (\chi\) annihilates (H_e+H_{e'}), this identity applies to both directions, giving (\chi(x_e-x_{e'})=1); it is also true for the trivial character. The annihilator/double-annihilator identity for finite abelian groups therefore gives
[
x_e-x_{e'}\in H_e+H_{e'}.
]
This is exactly the criterion that the two affine cosets (x_e+H_e) and (x_{e'}+H_{e'}) intersect. Thus all empty lines are pairwise intersecting.

The concurrency argument is valid in all dimensions (d\ge3):

1. The (d) coordinate-direction empty lines (L_i) pairwise intersect. For each coordinate (j), at least two of these lines have direction different from (j), and their fixed (j)-coordinates must agree. These common values define a point (c\in\mathbb Z_n^d) lying on every (L_i).
2. If (e) has support size strictly between (1) and (d), choose (i\in\operatorname{supp}(e)) and (j\notin\operatorname{supp}(e)). The intersection with (L_i) fixes the constant (j)-coordinate of (L_e) to (c_j). Its intersection with (L_j) is consequently the unique point (c), so (c\in L_e).
3. If (e) has full support, write (L_e=x_e+\langle e\rangle). For each coordinate line (L_i), choose a parameter (t_i\in\mathbb Z_n) at which (L_e) meets (L_i). For any (i\ne k), choose (j\notin\{i,k\}), possible because (d\ge3). Both intersection points have (j)-coordinate (c_j), so ((t_i-t_k)e_j=0). Since (e_j=\pm1) is a unit modulo every (n), (t_i=t_k). All (t_i) are one common (t), and the intersection with any (L_i) then gives (x_e+te=c).

Every empty line therefore contains the same point (c). Adding (c) fills the unique empty coset in every direction and creates no conflict.

## Audit of potential failure points

- **Composite moduli:** no division by a nonunit occurs. The only cancellation is multiplication by (e_j=\pm1), which is always invertible in \(\mathbb Z_n\). The character-separation step is valid for arbitrary finite abelian groups, not just vector spaces over fields.
- **Directions and repeated subgroups:** the proof does not require distinct directions to generate distinct subgroups. If two directions generate the same subgroup, the argument still gives their (necessarily parallel) empty cosets equal, hence intersecting.
- **Character quantifier:** the comparison is made for every character annihilating (H_e+H_{e'}), including the trivial character. Nontrivial such characters satisfy both Fourier identities; the trivial one gives the same equality automatically.
- **Support-size cases:** support size one is exactly a coordinate direction up to sign; support sizes (2,ldots,d-1) have both an in-support and an out-of-support coordinate; full support is handled separately. These cases exhaust (D).
- **Concurrency:** the full-support argument uses a third coordinate distinct from (i,k), which is precisely why (d\ge3) is needed. It does not silently assume a field structure or cancellation by arbitrary coordinates.

I found no mathematical gap in the theorem or proof.

## Scope and remaining work

This establishes the one-hole completion statement only. It does not determine (Q_d(n)), give a deficit-two theorem, prove a deficit growing with (n), or settle the exact values at (n=25,49). The literature-priority assessment remains open; in particular, this review does not certify that the statement is new. No complete original-problem solution count should change.

A useful next step is to investigate whether the pairwise-intersection argument admits a stability/near-concurrency refinement when two empty cosets are allowed in each direction (deficit two).