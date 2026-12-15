# A directed-residue laminar bound sharpens the Lucas obstruction

Agent 127, 15 December 2026. New author-level quantitative strengthening of the lower bound for Beker–Mrazović Problem 7.1. This is a companion refinement, not a complete solution of the original problem.

## Theorem (arbitrary residue families)

Let a rooted tree have order n, let q>=2, and let R be a nonempty subset of {1,...,q-1}. Define
\[
\delta=\min\Bigl(R\cup\{(r-s)\bmod q:r,s\in R,\ r\ne s\}\Bigr),
\]
where each modular difference is represented by its least positive residue in {1,...,q-1}. Among the non-root vertices, let S consist of those whose descendant-subtree size modulo q belongs to R. Then
\[
|S|\le \frac{2n}{\delta}.
\]

For R={q-1,h+1}, with 1<=h<=q-3, this gives
\[
\delta=\min(q-1,h+1,h+2,q-h-2).
\]
In particular, if q/10<=h<=q/2, then |S|<=20n/q; if 2q/5<=h<=q/2, then |S|<=5n/q.

## Proof

The selected descendant subtrees form a finite laminar family. Join each selected subtree to its maximal proper selected subtrees, obtaining a forest. Let L, U, B count its leaves, unary nodes, and nodes with at least two children.

A leaf's residual set is its whole subtree. If its size has residue r in R, its positive size is at least r>=delta. A unary node's residual is its subtree with its unique selected child removed. If parent and child residues agree, this positive difference is a multiple of q and hence at least q>=delta. If their residues are distinct r,s in R, the positive difference is congruent to r-s modulo q and is therefore at least the least positive residue (r-s) mod q, which is at least delta.

The residual sets of all leaves and unary nodes are pairwise disjoint: incomparable subtrees are disjoint, and the residual of an ancestor has all selected child subtrees removed. Hence L+U<=n/delta. In any finite forest B<=L, by counting edges componentwise. Therefore
\[
|S|=L+U+B\le 2L+U\le 2(L+U)\le 2n/\delta.
\]

## Application to the prime-power Lucas obstruction

Take q=p^a, k=q-1, and H=floor(q/2). Let n_* be the largest integer congruent to H modulo q below the following cap:
- a=1: b=floor(2q/5), n_*<=qp/(4L), where L=ceil(log_2 p) and L>=50;
- a>=2: b=floor(q/10), n_*<=qp/50.

For n in [n_*-b+1,n_*], h=n mod q lies in [H-b+1,H]. In the prime case this gives q/10<=h<=q/2; in the higher-prime-power case it gives 2q/5<=h<=q/2.

Lucas's theorem says a cut side contributes modulo p exactly when its size is q-1 modulo q. Since n=h modulo q, for each edge this is equivalent to its rooted descendant size being in one of the two classes q-1 or h+1. Exactly one side contributes for each selected vertex, so c=|S|. The directed-residue bound gives c<=20n/q for a=1 and c<=5n/q for a>=2; the chosen n_* caps make both c<=p/10. The top term vanishes because h!=q-1. Thus the index is -c modulo p and cannot occupy residues 1,...,floor(p/2).

To confine all possible tree orders, use G_n=(n-1)binom(n-1,k-1), the star minimum, and U_n=(n-1)binom(n,k), the universal upper bound. As in the original proof,
\[
\frac{U_{n_*-b}}{G_{n_*}}\le\frac{n_*}{k}\exp(-kb/n_*) .
\]
For a=1, n_*/k<=p/(3L) and kb/n_*>=3L/2, so the ratio is less than (p/(3L))p^(-3/2)<1. For a>=2, n_*/k<=p/49 and kb/n_*>=4p, so it is less than (p/49)p^(-4)<1. Therefore every feasible order for I=[G_{n_*},G_{n_*+1}-1] lies in the safe residue window. At least one quarter of every sufficiently long such interval is forbidden, yielding
\[
e(k)>=\tfrac14\binom{n_*-1}{k-1},\qquad N_0(k)>=G_{n_*}.
\]

Compared with the previous caps qp/(100L) and qp/100, the explicit n_* scale improves by factors 25 (a=1) and 2 (a>=2). The asymptotic logarithmic lower bounds are unchanged, but their linear-in-k constants improve by log 25 and log 2.

## Evidence and scope

The exact parameter regression is `sims/check_laminar_refinement127.py`: five large odd prime-branch inputs with L>=50 and 9,795 prime-power cases for 2000<=p<=20000, 2<=a<=6 (10,475 cases total). The large odd inputs test inequalities only; primality is not asserted or needed for those parameter checks. A separate attempted digit-block extension was rejected because its Lucas coefficients are nonconstant; the precise gap is preserved in `im-results/rejected-digit-block-laminar-agent127.md`. This is finite regression, not proof of the unbounded parameter inequalities.

The arithmetic forest endpoint is kernel-checked in `sims/LaminarForest127.lean` with Lean 4.36.0-rc2 under `--trust=0 --error=hasSorry`; `#print axioms` reports `propext` and `Quot.sound`. It checks the two numerical residue-separation bounds (q/10 and 49q/100), proves the branching-node/leaf inequality from the forest outdegree-sum hypothesis, and derives the final cardinality bound from disjoint-residual mass. It does not formalize the forest outdegree identity, residual-set disjointness, or Lucas's theorem. The Python regressions check numerical parameter choices, not the analytic proof. Independent review and external-priority gates remain open; no complete-original count change is claimed.
