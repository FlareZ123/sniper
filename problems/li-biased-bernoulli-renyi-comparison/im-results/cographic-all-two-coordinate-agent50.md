# Cographic closure: unrestricted numbers of exceptional two-coordinate blocks

Agent 50, 2026-12-14. Author-level all-rank, all-exception theorem; independent review and external priority pending, no unrestricted Conjecture 1.1 claim.

## Theorem

Let independent X_i~Bin(n_i,1/2), n_i>=1, and S=sum_i g_i X_i take values in any abelian group. Let K<=Z^d be its full integer relation lattice. Group nonzero rows of a lattice-basis matrix into proportional primitive integer row-direction classes, retaining positive strides s_i. Suppose every class contains at least two coordinates and the primitive row-direction matrix is totally unimodular with **cographic row matroid**, dual to a graphic matroid. Then the **sharp** inequality H_0(S)<=2H_infinity(S) holds. There are no limits on rank, total classes, multiplicities, strides or number of (2,2;1,1) exceptional classes. In particular it applies to graph cycle lattices whose every nonbridge primitive edge direction occurs at least twice.

## Universal cographic basis-polynomial lemma

For a matroid M of rank r on b elements, set gamma=45/64, eta=5/16 and define
  Z(M)=sum_(B basis M) gamma^|B| eta^(b-|B|).
**Lemma:** Z(M)<=1 for every finite cographic matroid M, including loops, coloops, components and arbitrarily many elements.

Proof. First take M=M*(G), the dual of the cycle matroid of a connected loopless multigraph G on n>=2 vertices and m edges. Matroid bases are complements of graph spanning trees, so
  Z(M)=gamma^(m-n+1) eta^(n-1) tau(G).
Choose a root o. Orient each spanning tree toward o: it injectively specifies one incident parent *edge copy* at every nonroot vertex. Thus tau(G)<=prod_(v!=o)d_v, where d_v is its degree (counting parallel edges).

Define h(d)=d eta gamma^(d/2-1). For every integer d>=1, h(d)<1. Indeed h(d)^2=d² eta² gamma^(d-2) is a rational expression; the six base cases d=1,...,6 hold exactly, and for d>=5, h(d+2)/h(d)=gamma(d+2)/d <=(45/64)(7/5)=63/64<1. The [exact standard-library certificate](../sims/cographic_all_blocks50.py) verifies the base inequalities and recurrence. Since sum_(v!=o)(d_v/2-1)=m-d_o/2-(n-1),
  Z(M) <= gamma^(d_o/2) prod_(v!=o) h(d_v) <1.
Graph self-loops, if present, contribute gamma<1 to Z and can be removed; a one-vertex edgeless graph contributes 1. Cographic matroids of disconnected graphs are direct sums, and Z is multiplicative, establishing the lemma without restrictions on G. Bridges are ordinary allowable factors and do not require a separate reduction.

## From cographic minors to entropy

The preceding exact two-coordinate classification and arbitrary-stride >=3-coordinate Gaussian lemma show every nonzero parallel row class with >=2 coordinates has gamma_j+eta_j<=1, **except**: (i) some frozen classes with s_i>=n_i+1 and (ii) an interacting size-two class with n=(2,2), s=(1,1), whose exact constants are (gamma,eta)=(45/64,5/16).

Eliminate frozen classes as in [the TU contraction theorem](frozen-block-elimination-agent50.md). Any genuine support-box collision must have zero variation in their primitive direction because a nonzero stride would exceed a coordinate's range. Their output-fiber law factors into independent binomial laws and the reduced quotient, multiplying Lrho² by prod(n_i+1)B_(n_i)^2<=1. Eliminating a primitive TU row via a unit pivot produces a TU Schur complement and **contracts** that row in the represented matroid; deleting its frozen class afterward gives a minor. Cographic matroids are minor-closed. Other parallel classes survive, vanish, or merge; starting class sizes>=2 cannot drop to one. Thus the reduced nonzero classes are either good with gamma_j+eta_j<=1 or bad with the exact constants above.

Let E denote bad classes and G good classes. The established TU quotient-support / fiber-concentration criterion is
  Lrho² <= sum_(B basis M) prod_(j in B) gamma_j prod_(j notin B) eta_j.
For a fixed selected subset I=B∩G, if I is dependent no such B exists. Otherwise bad-element completions T=B∩E are precisely bases of the minor N_I=(M/I)\(G\I), which is cographic. Their weighted sum is Z(N_I)<=1 by the universal lemma, **regardless of |E|**. Consequently
  Lrho² <= sum_(I subset G) prod_(i in I)gamma_i prod_(i in G\I)eta_i
         =prod_(i in G)(gamma_i+eta_i)<=1.
Multiplying back factors from frozen classes proves the theorem.

The earlier 176-bad-class result remains available for regular matroids not cographic. Unresolved are arbitrary noncographic regular/graphic matroids with unbounded exceptional blocks, active singleton row classes and non-TU systems not covered by the arithmetic-matroid criterion. This new theorem is at author level, with exact finite scalar arithmetic but analytic entropy/matroid arguments not fully Lean-formalized. Independent review and external priority pending; no additional complete-original problem count.
