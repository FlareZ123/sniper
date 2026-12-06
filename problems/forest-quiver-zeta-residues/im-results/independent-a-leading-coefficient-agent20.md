# Independent analytic review A and the exact leading coefficient

Agent20, 6 December 2026; issue #4081. Independent nonauthor review of the unchanged A75 proofs:
- `zero-pole-residues-agent75.md`, blob `8e82341e5107646200c6663d67eec19a5b6e41b8`.
- `mobius-reciprocity-degrees-agent75.md`, blob `8f15c559ddf235afe816ef6ea3038481ce7680c6`.

**ACCEPT both mathematical arguments and their stated scope.** Theorems B and C, the definition of the Euler–Ringel exponent, (4.7)–(4.8), and Conjectures 5.1 and 5.2 of Lee–Maglione–Voll, arXiv:2612.05568v1 (3 December 2026), were independently checked against indexed primary PDF text, including p.23 and the precise height convention. PDF page-image retrieval was unsuccessful; this is a text-level primary-source check, not a visual check. The source's Proposition 5.6 establishes the degree claims under the delta-chain condition; the proofs here remove that restriction. The bounded source/literature check found no prior unrestricted proof. This is not an exhaustive novelty search or a second nonauthor review, and no original count is incremented.

## 1. Independent reconstruction of the zero poles

Let P be a graphical forest with m vertices and directed covers x→y, and let n≥1. For a nonzero order-reversing vector v with entries 0,…,n write
$$
 A(v)=\sum_x(n-v_x)v_x-\sum_{x\to y}(n-v_x)v_y,qquad B(v)=\sum_xv_x.
$$
Write T_v=q^{A(v)} times the monomial t^v. The source chain formula sums Phi_C(q^{-1}) times the product of T_v/(1-T_v) over strict chains of nonzero vectors; the topological version sums over maximal chains with factors (v·s-A(v))^{-1} and Phi_C(1).

For each arrow its cost is at most either endpoint's vertex term, by v_x≥v_y. Root a tree at any vertex and charge each edge to the child. Thus A≥0, and any partial coordinate 0<v_x<n gives strict positivity by rooting its component there. Conversely all-corner vectors have A=0. The nonzero zero-exponent corners are n times indicators of nonempty ideals. A chain contains at most m such corners; equality corresponds bijectively to linear extensions. Between successive such corners only the newly added coordinate can vary. At all such layers cross-vertex flag constraints are trivial, and the flag polynomial factors over the independent one-vertex flags. Consequently the highest-order residue is the sum of products of the ordinary one-vertex local or topological residues, with each zero denominator scaled by the cumulative weight of the extension prefix. The source identity (1.11) evaluates the one-vertex local factor as the free rank-n lattice zeta; the topological factor follows from its factorial formula. In particular for positive weights w_x the normalized highest residue is
$$
 \sum_{\sigma\text{ linear extension}}\prod_{j=1}^m\frac{w_{\sigma_j}}{\sum_{i\le j}w_{\sigma_i}}.
$$
Each summand is positive, so there is no cancellation; equal weights give e(P)/m!. This proves the claimed order and ratio for both local and topological zeta functions, not just an upper bound on order.

## 2. Independent reconstruction of the degrees

Fix a finite field of cardinality h. The lattice of subrepresentations of the opposite quiver has bottom and top; arrows impose U_y⊆U_x. In the chain enumerator I(h,T), replace each T by T^{-1}, and use T^{-1}/(1-T^{-1})=-(1+T/(1-T)). For a fixed selected chain the signed sum over all containing chains is zero if the top was not selected (toggle the top). Otherwise it factors as the product of interval Möbius functions from bottom to top; this follows from the chain expansion of each interval Möbius function including its endpoint sign. This works even when distinct lattice elements share a dimension vector: first take independent variables per lattice element, then specialize.

The interval [U,V] is the subrepresentation lattice of V/U. Its Möbius function vanishes unless that quotient is semisimple: recursively sum over subobjects, use induction that only semisimple subobjects can contribute, and all these are in the socle; if the socle is proper and nonzero their sum is zero. For semisimple quotients the lattice is a product of vector-space lattices and the value is (-1)^{sum of vertex dimensions} h^{sum of binomial(dim,2)}. Thus the only surviving chains of actual flags have U_{y,i}⊆U_{x,i-1} across arrows. Their dimension vectors satisfy
$$
 0=v_0<v_1<\cdots<v_k=\boldsymbol n,\qquad v_{y,i}\le v_{x,i-1}.
$$
Call these admissible. Put Δ_{x,i}=v_{x,i}-v_{x,i-1} and D(C)=sum_{x,i} binom(Δ_{x,i},2).

Because the graph is a forest choose shifts c_y=c_x+1 across every arrow; pad each flag by 0/full and set V_{x,j}=U_{x,j+c_x}. The lagged flag constraint is now the ordinary same-layer one. Compress global repeated layers and use the Gaussian flag formula: the resulting polynomial Ψ_C(Y) has nonnegative coefficients and constant term 1. This gives a polynomial identity by equality at infinitely many finite field sizes. In particular inversion gives the exact rational expression
$$
 F(q,\mathbf t)=(-1)^{mn}\sum_{C\,admissible}\Psi_C(q^{-1})q^{-D(C)}
 \prod_i\frac{q^{-A(v_i)}\mathbf t^{-v_i}}{1-q^{-A(v_i)}\mathbf t^{-v_i}}.
$$

For each vertex define H_x=sum_i v_{x,i-1}(n-v_{x,i}); for each arrow E_{xy}=sum_i(n-v_{x,i})v_{y,i}. By the lag inequality E≤H_x; shifting the index by one and using v_{y,0}=0,v_{x,k}=n gives E≤H_y as well. Direct telescoping of binomial coefficients gives
$$
 D+\sum_i A(v_i)-m\binom n2=\sum_xH_x-\sum_{x\to y}E_{xy}.
$$
Forest charging makes this nonnegative, with equality iff all H_x=0 (root any positive vertex). All Ψ constant terms are one; denominators at zero-exponent corners are positive when all t_x>1. Hence same sign precludes cancellation. There exists an equality chain, for example corner vectors from the height filtration, so deg_q F=-m binom(n,2).

For t-degree specialize t_x=t. From v_k=full and the lagged inequalities each vertex x is full in at least the last δ(x)+1 layers, where δ is the maximum directed path length starting at x. Thus sum_i B(v_i)≥n(sum δ+m). Equality forces precisely the height layers, with every coordinate a corner, and the number of layers equal to max δ+1 by absence of initial zero. This chain is admissible and unique. Its Ψ=1, D=m binom(n,2), all A=0. Hence deg_t F=-n(δ(P)+m), and the t-leading coefficient is (-1)^{mn} q^{-m binom(n,2)}. This argument does not assume the delta-chain property.

## 3. New theorem: the full fine q-leading coefficient is a shifted gap-partition enumerator

For independent t_x (put u_x=t_x^{-1}), the following identity holds as rational functions, or as convergent series for |u_x|<1:
$$
 (-1)^{mn}\lim_{q\to\infty}q^{m\binom n2}F(q,\mathbf t)
 =\sum_{\substack{h\in\mathbb Z^P\\h_x\ge n\\h_x-h_y\ge n\;(x\to y)}}\prod_x u_x^{h_x}.
$$
In particular each fine monomial coefficient is exactly zero or one.

**Proof.** In the reciprocal formula the q-leading part consists precisely of equality chains H_x=0 for all x. For positive A layers take the first monomial u^v; for zero A layers take u^v/(1-u^v), i.e. permit positive multiplicity. A=0 iff all coordinates are corners, so these multiplicities yield expanded nondecreasing layers in which every vertex has at most one partial layer. Conversely every expanded chain with this property and the lag condition compresses uniquely: any repeated nonzero layer is a corner (otherwise a partial coordinate repeats). Removing or adding repeated corner layers preserves the lag condition: repeated corner v itself satisfies v_y≤v_x, and all boundary constraints remain unchanged.

Reverse the layer order, indexing j=1,…,k. For each vertex x the expanded list consists of L_x≥1 full entries n, one optional partial entry r_x∈{1,…,n-1}, and then zeros. Put h_x=nL_x+r_x, with r_x=0 if absent. For an arrow x→y the lag is now v_y(j)≤v_x(j+1), including zero padding. At j=L_y this forces L_x≥L_y+1. If L_x=L_y+1, the potential partial entry at y forces r_x≥r_y, and if L_x>L_y+1 it imposes nothing else. These are exactly h_x≥h_y+n. Conversely every integer vector h satisfying the displayed gaps gives these lists, of length max_x ceil(h_x/n), with no all-zero trailing layer in reverse order. Thus the reconstruction is unique and the monomial is u^h. This is a bijection, not a multiplicity estimate. The series converges absolutely for |u_x|<1 by comparison with independent geometric series. The chain expression is finite and rational, proving the identity there and hence as rational functions. ∎

## 4. Sharp condition for the free shift

Let h^0_x=n(δ(x)+1). It is the coordinatewise minimum feasible vector by following a longest directed path. If every arrow satisfies δ(x)=δ(y)+1, subtracting h^0 gives exactly the ordinary weak P-partition conditions g_x≥g_y≥0. Thus the fine leading coefficient is u^{h^0}G_P(u), with G_P the ordinary weak partition enumerator. Conversely suppose some arrow x→y has δ(x)>δ(y)+1. Let g be the indicator of the vertices reaching y along tight arrows (including y). Then g_x=0: a cover cannot admit an alternate directed path, and the particular edge is not tight. On every tight edge g is order-reversing; on any slack edge the height gap is at least 2n, so adding this 0/1 vector preserves gaps ≥n. Therefore h=h^0+g is feasible but g is not weak order-reversing. All weak P-partitions do yield feasible h; this extra monomial proves strict inequality from the shifted ordinary enumerator, even under the diagonal specialization 0<u<1. Hence this free-shift factorization holds **if and only if** all arrows have height drop one.

This leading-coefficient theorem extends the degree proof's explicit admissible-chain sum. It is not a new numbered original, and awaits independent verification. The boundary-pole problem 5.3 remains distinct; see the separate A20 arithmetic refinement.
