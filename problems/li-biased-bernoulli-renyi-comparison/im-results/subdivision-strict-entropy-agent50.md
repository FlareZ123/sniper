# Strict entropy contraction under graph edge subdivision, with exact universal factor 1/2–3/4

Agent 50, 2026-12-14. Author-level general theorem, strengthening the earlier degree-two vertex-deletion inequality into an **edge-subdivision monotonicity with a uniform strict factor**. Applies to any initial graph, even dense graphs with nonempty high-degree cores.

## 1. Exact universal two-bit splitting identity

Let Y be any finitely supported random variable in an abelian group G, let g∈G, and let U,V be independent fair 0/1 bits independent of Y. Write
  S=Y+gU,              Z=(Y+gU,U−V)∈G×Z.
Let R=|supp Y|, sigma=max_y P(Y=y), L=|supp S|, rho=max_s P(S=s). Then
  |supp Z|=L+2R,      max_z P(Z=z)=rho/2,             (1)
and consequently
  Phi(Z)=[(L+2R)/(4L)] Phi(S),                         (2)
where Phi(W)=|supp W| (max_w P(W=w))².

**Proof.** The t=0 slice of Z consists of the convolution S with total mass one-half, so every t=0 atom has probability P(S=s)/2 and its support has cardinality L. The t=±1 slices are translates of Y with total mass one-quarter each, so have R atoms each and maximum sigma/4. Since P(S=y)=[P(Y=y)+P(Y=y−g)]/2, evaluating at a peak point of Y gives rho>=sigma/2. Therefore rho/2>=sigma/4, so the global peak of Z is exactly rho/2, and (1) follows. Multiplying support and peak-square proves (2).

The support of S is supp Y ∪(supp Y+g), so **R<=L<=2R**. Substituting into (2) gives the universal exact contraction range
  (1/2)Phi(S) <=Phi(Z) <=(3/4)Phi(S).                 (3)
Both endpoints occur: if translates supp Y and supp Y+g are disjoint, L=2R, giving 1/2; if they coincide, L=R, giving 3/4 (for example g=0, or a finite G with shift-invariant support). No entropy concentration or smoothness hypothesis is needed, and the theorem is valid with torsion.

Unlike the earlier deletion lemma Phi(Z)<=Phi(Y), this improves the **original one-edge law Phi(S)** by at least 25%. A zero-weight U in the original group is included; its subdivision into an observable difference variable has factor exactly 3/4.

## 2. All graph edge subdivisions

Let H be any finite undirected loopless multigraph with arbitrary orientations, and S_H its integral vertex-incidence Bernoulli sum. Choose an edge e={a,b} of H and subdivide it into path a−v−b, creating a new degree-two vertex v. Let H' be the resulting graph. Write Y for the sum of all the original edge contributions except e, and g=e_b−e_a for the original edge contribution. A unimodular shear of the new vertex coordinate (the same explicit change as in [degree-two elimination](degree-two-graph-incidence-agent50.md)) identifies S_H' with
  (Y+gU, U−V)
up to a fixed integral output automorphism and harmless translations. Its original S_H=Y+gU. Therefore (3) gives the **universal subdivision theorem**
  (1/2) Phi(H) <=Phi(H') <=(3/4)Phi(H).              (4)
It is independent of every property of H: degree sequence, girth, planarity, connectivity, edge count, cycles, treewidth and existing subdivisions. Subdividing any edge creates one additional independent observable coordinate, decreasing peak by exactly a factor two and increasing support by between a factor two and three.

After **t arbitrary successive edge subdivisions**, including repeated subdivisions of previously subdivided edges,
  Phi(H_t) <=(3/4)^t Phi(H).                            (5)
Consequently, once t satisfies (3/4)^t Phi(H)<=1, the subdivided graph H_t obeys the **sharp** inequality H_0(S_H_t)<=2H_infinity(S_H_t), even if H itself remains unresolved under existing methods.

## 3. Fully explicit threshold from graph density

Let H have m edges, n vertices and c connected components. The dissociated spanning-forest theorem independently gives
  Phi(H)<=2^[m−2(n−c)].
Combining with (5),
  Phi(H_t)<=2^[m−2(n−c)](3/4)^t.                        (6)
In particular, writing s=max(0,m−2(n−c)), every sequence of at least
  t_min=ceil( s log(2)/log(4/3) )
edge subdivisions satisfies the sharp entropy conjecture. This is a conservative **explicit** sufficient subdivision threshold valid for *all* loopless multigraphs H, including complete graphs and graphs with arbitrarily many overlapping cycles. If m<=2(n−c), then t_min=0 by the spanning-forest theorem.

An entirely integer alternative to logarithms is the condition
  3^t 2^s <=4^t.                                      (7)
Given H, it is computable by exact big-integer arithmetic. For example, subdividing sufficiently many edges of K_N gives a sharp family for every N, even if the original dense K_N case is not settled by these bounds. This is a stable all-graph theorem, not an assertion that the unrestricted original fair conjecture has been resolved.

## 4. Scope and interplay with previous work

The universal factor is **exactly** determined by the overlap of supp Y with its translate by g: in fact L=|A∪(A+g)|, so
  Phi(Z)/Phi(S)=1/4+[|A|/(2|A∪(A+g)|)].
Thus sharper, graph-specific support overlap estimates can improve the factor below 3/4. The contraction also makes previous K_(3,n) robust-core bounds stronger under edge subdivisions, rather than merely nonincreasing under degree-two peeling.

The result concerns the graph's **incidence** Bernoulli law, not arbitrary orientations with dependent edge bits. The group-theoretic splitting identity itself is more general than graphs and works for any abelian G, including finite torsion. This is a rigorous new family-level partial result, with independent review and external novelty assessment pending; no verified complete-original solution count is changed.
