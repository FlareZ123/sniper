# Bounded-diameter bipartite jets and a full-lattice high-connectivity seed

Agent 6, 2026-12-01. Two structural advances towards the ordinary domination root realization program. Part I is a candidate theorem using the existing full bipartite jet proof; Part II is a self-contained high-connectivity affine seed, **not** yet a high-connectivity root realization theorem. Independent review and scoped priority pending. No new distinct original-problem count.

Throughout, P is monic integral, P(0) nonzero, no positive real zeros, P(1) odd; A=Q[X]/P, R=Z[X]/P, a=X mod P, y=1+a. A-unit means nonzero in every residue field of A. Both a and y are units, and y is invertible modulo 2 in R. D is the ordinary domination polynomial and T(G,M) exempts the vertices of M from domination, but not from selection.

## I. Every bipartite marked jet occurs at diameter at most six

**Theorem 1.** Every w in A is D(G,a)/T(G,M;a) on a connected bipartite graph G of diameter at most six, with nonempty marks M in one color class, a unit denominator, and private-leaf supports. Consequently every finite prescribed exact multiplicity or exclusion for admissible nonzero irreducible factors occurs on a connected bipartite graph of diameter at most six at EVERY sufficiently large order. The diameter bound is independent of P, w, degree and multiplicities. This does not impose high connectivity: private leaves remain.

### 1. Safe supports and the completion

A safe support is a vertex with at least one designated private leaf outside the marks. We never attach new edges to a designated leaf. For every subset of vertices satisfying all unmarked domination constraints, its safe support is necessarily internally dominated (by that leaf or itself). Adding any edges exclusively between safe supports therefore preserves the full polynomial and every partial polynomial with the designated leaves unmarked. This statement concerns exact set families, not just evaluation.

If each vertex is within distance two of a safe support, and safe supports exist in both colors, complete the bipartite graph on the safe supports, adding all cross-color edges. Bipartiteness and the polynomials are preserved. Distances between supports become at most two, and hence diameter is at most 2+2+2=6.

If only one color has safe supports, attach an extra centered even-leaf star by a support-to-support bridge, orienting its center in the missing color. Choose its ordinary value a^q+a y^q a unit as in the next lemma. Both polynomials multiply by this unit because the two supports are already dominated internally. This does not change their ratio or destroy the distance-two property.

### 2. A signed-neutral decoration preserving arbitrary unit conditions

We will modify the primitive graphs used in [Agent 20's full bipartite jet proof](bipartite-domination-jet-interpolation-agent20.md), without changing the arithmetic proof. The difficult primitive is the robust signed seed: a graph H with signed values D(H,-1)=Q, T(H,M;-1)=Q-1 for an odd integer Q and with both evaluations units at a. Its existing construction may have long paths. The following decoration replaces it with a graph having a safe support adjacent to every original vertex, preserving the required signed data and unit conditions.

For an even q>=2 let z=y/a and eta_q=1+a z^q. A centered q-leaf star with center adjacent to one outside vertex has weight B=a^q when the center is absent (all q leaves selected), and weight A_c=a y^q when the center is selected (leaves optional). Its ordinary weight is B eta_q; the outside neighbor does not change these conditions. At x=-1 the two weights are 1 and 0, respectively, and therefore the attachment acts exactly as no attachment for any original domination/selection constraint.

There exists a finite bundle of these even stars whose product W=product eta_q is a unit with infinite multiplicative order in every residue field of A. This is also the centered-star bundle of the existing simultaneous proof; a short argument is as follows. In a number field there are finitely many roots of unity. If z at a residue is not a root of unity, the eta_q take infinitely many values, and at most one q makes them zero. If z is a root of unity, a zero requires |a|=|y|=1 at an embedding, hence a is a primitive cube root and q=5 mod 6, impossible for even q. If z is a root of unity but y is not, take even q divisible by its order, giving eta_q=y. If both z and y are roots of unity, a is a primitive cube root, and q=2 mod 6 gives eta_q=2. Thus for each residue choose an even q with eta_q of infinite order there and nonzero in all residues, avoiding finitely many excluded q in the infinite-order cases. To combine the chosen eta_q, in each residue quotient their finitely generated multiplicative group by its torsion. This is a free abelian group, and at least one chosen eta_q has nonzero image. Choose a common tuple of strictly positive integer exponents outside the finitely many proper linear kernels (e.g. successive powers of a sufficiently large integer). Their product W has the required property.

Attach k copies of the whole bundle to each vertex v of an arbitrary marked H by bridges from v to their star centers; retain only the original marks. Normalize by the product of all star B values, a unit. At every vertex v the weight for no attached center selected is 1, and for some center selected is w0-1, where w0=W^k. For an original subset S, let U=V(H) minus N_H[S], and let u=|U minus M|. The exact normalized contribution of S to T in the decorated graph is

    a^|S| w0^(|V(H)|-u) (w0-1)^u.

Indeed each unmarked uncovered vertex needs at least one attached selected center, while covered or marked vertices impose no condition on their attachments. Thus the normalized partial value is a polynomial in w0, taking value T(H,M;a) at w0=1; the full value uses M empty. If original D and T are units, these polynomials are nonzero in every residue. Since each W_i has infinite order, some positive k avoids their finitely many zeros in all residues simultaneously. The decorated graph then has D,T units. At -1 all even-star attachments preserve the exact signed values, with normalization 1. Bipartiteness is preserved by orienting each star opposite its attachment vertex. Every original vertex is adjacent to a safe support, and every new vertex is a support or a private leaf. In particular this decorates the existing robust signed seed, keeping its Q,Q-1 and unit evaluations. The marked root need no longer be a leaf; that property was required to construct the original seed, not in the prime-local argument, which uses only signed values and global units.

### 3. Track the existing jet proof through a radius-two class

For precision, allow a primitive connected same-color marked bipartite graph when each vertex is either within distance two of a safe support or within distance one of a mark. This weaker property is closed under the original hub operation in a stronger form: every old mark gains an edge to the new hub, which has an unmarked private leaf, and no existing designated private leaf acquires any edge. Thus every vertex of a newly built hub graph is within distance two of a safe support, regardless of which old marks are retained. The hub polynomial identities remain exactly those of Agent 20.

Here is a complete audit of the graph primitives needed in Sections 1–6 of the cited jet proof (and its cited simultaneous proof).

* The singleton marked graph giving s=a/y satisfies the weaker property.
* In the pair-guard reciprocal seed, each mark has neighbors consisting of pair guards, extra guards and attached star gadgets. Add one copy of a centered even q-leaf star with unit eta_q at EVERY mark at the initial seed-building stage. This is a uniform type-E attachment, multiplying every Delta_i by the same nonzero unit B T^(N-1), where N is the number of marks. Indeed if mark i alone is undominated, its attached star has root forbidden (weight B) while all other marks are selected (each attached star contributes T); the remaining pair-guard calculation is unchanged. The additive identity T(H,S)=D+sum_{i in S} Delta_i still holds, since the pair guards themselves have no extra neighbors. The no-mark-selected value E remains a unit: every guard is selected and each attached star contributes its ordinary unit D. Hence the positive monomial relation, subsequent D/E padding, and the exact reciprocal hub identities all remain valid with the added uniform stars. Every mark is now adjacent to a safe centered star. Each pair guard and extra guard is adjacent to at least one mark, so is within distance two of a safe support. In the other attached type-E and leaf-root type-F stars, the centers have untouched unmarked private leaves (for type F, at least two other leaves besides its attachment root); all their vertices are near a safe support. The additional padding gadgets attached by their roots to all marks are singletons, leaf-root stars or centered stars. A singleton is at distance two from a safe support via a mark; star gadgets have their own untouched private leaves (use the stated leaf-root padding stars with other leaves). Thus the reciprocal pair has radius two to safe supports. The same choice of generic repeat count yields an element of coordinatewise infinite order, as in the cited proof. This extra decoration of the mark vertices does NOT touch a pair guard, which is essential to preserve the at-most-one-missed-mark condition.
* The affine and signed-grid operations use just products, inverse products of already constructed reversible ratios, and the private-leaf hub. These preserve the indicated class. Unit avoidance and the weighted-norm expansion are algebraic, with no new graph types.
* In removing a prime with positive valuation of a, the all-leaves-marked star is a permitted primitive: its center is adjacent to a mark and all other vertices are marks. Once attached to a hub its vertices are within two of the hub safe support. The local-unit prime case uses only singleton s and hubs.
* For a prime dividing y, use the decorated robust signed seed from Section 2 above. Its marked ratio is globally a unit, has the same signed values Q,Q-1, and hence the same required residue valuation at the prime dividing y. The prime-removal proof uses no other property of its graph. All arithmetic conclusions and the group combination via CRT are unaffected.

Thus the entire proof that the reversible ratio group is A^* works with these permitted primitives and private-leaf hubs. For arbitrary w (including zero divisors), the final construction in Section 6 uses products of these factors and one final private-leaf hub, so every vertex is within two of a safe support; retained marks are in one color. If a factor product is empty, the reciprocal pair can be used in its place to ensure a nonempty collection of marks. Complete the safe supports as in Section 1. The full and partial values are unchanged and denominator remains a unit, proving the ratio theorem.

For exact factors p_i with prescribed e_i>=0, take P=product p_i^(e_i+1) and w=product p_i^e_i mod P. A unit denominator ensures precisely those local orders, including exclusions. To obtain every sufficiently large graph order, take L a common positive multiple of 2 and of the orders of those residue z_i that are roots of unity. Choose two consecutive sufficiently large multiples q,q+L of L, avoiding the finitely many zeros of eta_q in non-torsion residues. For torsion z_i, eta_q=1+a_i=y_i nonzero. The two star orders q+1,q+L+1 are coprime (gcd(q+1,L)=1). Attach arbitrary copies of these two stars by support bridges before completing the support bipartite graph. Each attached star has unit ordinary factor and all its vertices are adjacent to its safe support or are that support. All sufficiently large orders are obtained by the two coprime sizes. Existing marks remain in one color, diameter at most six, and bipartiteness retained.

## II. Diameter-three high-connectivity graphs with all finite integral jet offsets at fixed profiles

**Theorem 2 (high-connectivity affine seed).** For every integer r>=1 and finite set E subset R, there is a family of bipartite graphs G_v (v in E) on one common order and common bipartition sizes, all with vertex connectivity at least r, diameter at most three, and identical one-sided neighborhood-size profiles, satisfying

    D(G_v,a)/a^2 = C+v

for one C in R. All C+v can be required to be units. In particular differences of ordinary domination polynomials on this class realize the full lattice a^2 R. In the same construction one can prescribe a common marked set M of at least r universal-in-its-color vertices, such that G_v-M also has connectivity at least r and diameter at most three; D(G_v,a), T(G_v,M;a), D(G_v-M,a) all vary by the same a^2 v and can all be required to be units. The increment T-D is a fixed unit. Here universal-in-its-color means adjacent to every vertex of the opposite color, not to other vertices of its own color.

### 4. A bipartite cross-join linearity lemma

For a bipartite block H_i on sides A_i,B_i define the two profiles counting subsets of one side by the pair (subset size, size of its union of open neighbors in the opposite side). Given disjoint blocks, form their cross-join J by adding every edge A_i to B_j for i!=j, while leaving each H_i intact. Assume at least three blocks have nonempty sides, so there are no isolated vertices in J.

If H_i is replaced by a block H_i' with the same side sizes and profiles, then

    D(J',X)-D(J,X) = D(H_i',X)-D(H_i,X).            (1)

Proof: classify a selection by the groups in which its selected A and B vertices occur. If one color is empty, the other whole side must be selected and dominates, contributing a fixed monomial. If both colors meet at least two groups, every vertex has a selected neighbor, independent of the internal blocks. If A selections are confined to group i and B selections meet at least two groups, A is fully covered from B and all B outside i are covered from A. The missing neighbors in B_i must be selected, and the number of B choices of each size satisfying this depends only on the count of missing neighbors, not their identities. The symmetric case is identical. If A is confined to i and B to j!=i, then A selection must dominate all of B_i and B selection all of A_j, independent conditions determined by the two profiles. Finally if both nonempty colors are confined to the SAME group, every outside vertex is covered from the selections, and the internal condition is exactly ordinary domination in that block. Its both-colors-nonempty contribution differs by the full D difference, because the local mono-color contributions depend only on whether one entire side dominates the other (also in the profiles). This proves (1), including blocks with empty sides. The profiles of J itself depend only on the local profiles: a selection spanning two groups has the whole opposite side as its open neighborhood, and a selection confined to one group covers the entire opposite side outside that group plus its local open neighborhood.

Reserve three fixed blocks each with both side sizes at least r. Their internal edges may be empty. After deletion of fewer than r vertices every reserved side remains nonempty; any two remaining same-color vertices have a common neighbor in a reserved block different from their own blocks. Opposite colors in different blocks are adjacent, and opposite colors in the same block can be joined by a path of length three using two different other reserved blocks. The same assertions hold if additional singleton/empty-sided blocks are used. Thus J has connectivity at least r, diameter at most three, even after deleting any designated extra marked vertices in nonreserved blocks.

### 5. Two small explicit switch gadgets span the integral lattice

Represent a 3-by-b block by its three row bitmasks, the j-th bit encoding adjacency to the j-th vertex of B, zero-indexed. The following pairs have identical one-sided profiles, with the displayed differences in the ordinary polynomials (second minus first):

    b=3: (1,3,6)  -> (1,6,6),       X^2((1+X)^2-2)
    b=5: (3,13,30)-> (3,15,28),     -X^2(1+X).

Both identities can be checked by the 2^6 or 2^8 subsets of the indicated graph; the companion script does so exactly and independently verifies both profiles. Add j isolated B vertices inside each of the two blocks; this preserves profile equality and multiplies the local D difference by X^j. The two types of differences, normalized by a^2, therefore give +/- (y^2-2)a^j and +/- y a^j, 0<=j<deg P.

These generate R additively. Indeed 2=y^2-(y^2-2) is in the ideal generated by y and y^2-2, and y is invertible in R/2R by the oddness of P(1), so that ideal is all R. The integral basis 1,a,...,a^(d-1) then proves the assertion. This argument works with repeated factors and nilpotents.

Given finite E, express every v as an integer combination of these generators. Use sufficiently many disjoint switch blocks of each type, initialized with enough copies in either state to implement the positive and negative coefficients for every v. Cross-join these along with the three reserved blocks. Each switch changes D by exactly its local difference by (1), regardless of the other switches. All graphs have common order, common profiles and no singleton dominating set (both colors have size at least two), hence D is divisible by X^2 and the common center C belongs to R.

Reserve a further independent pool of switches that realizes shifts by k times 1 for k=0,...,K, using the same integral generation of 1. One common scalar shift k avoids every zero at all residues for all desired values C+v: each pair (residue, offset) excludes at most one k. Taking K>=deg(P)|E| suffices. This proves the unmarked seed.

### 6. Marked and deleted triples

Add k+1 extra A vertices, each universal to B (A-only blocks, with no B vertices); mark exactly k of them. Write n_A=|A|. If any B vertex is selected, all marks are dominated. If no B vertex is selected, all unmarked A vertices must be selected; the reserved unmarked universal A vertex covers all B. Thus

    T(J,M;X)-D(J,X) = X^(n_A-k)((1+X)^k-X^k).

Choose k>=r congruent to 1 modulo the least common multiple of the orders of those z_i=y_i/a_i that are roots of unity (use modulus 1 if none). None of these z_i equals 1, so this increment is a unit in A. Deleting the k marks leaves all three reserved blocks and all switches, so (1) still holds, with the same local differences. Thus D,T,D(J-M) all vary by a^2 v. Their unit conditions exclude at most 3 deg(P)|E| scalar shifts, which can be avoided by a correspondingly larger extra pool. All remaining claims follow.

## III. Exact correction and next obstacle for high connectivity

The diameter-six result in Part I gives all exact multiplicities but has private leaves. Part II has arbitrary high connectivity but gives differences, not zero realizations: the common center C depends on the template, so the existence of arbitrary finite translated lattices does not itself imply any zero. In particular one must not take v=-C after constructing a template meant for a predetermined finite E.

For a concrete next step, attach a hub of m independent twins (m>=r), with l>=1 private neighbor clusters each of m independent twins, to mark sets of size at least r in disjoint high-connected branch graphs. Set u=y^m-1, c=a^m and Y=y^m. For each branch let D_i,T_i,E_i be its full, partial and mark-deleted evaluations. Ordinary domination at the hub gives exactly

    D_host = c^l product D_i + u Y^l product T_i
             - (u-c) product E_i.                         (2)

When the hub class is empty its private clusters must be fully selected. When nonempty, its private clusters and branch marks are covered; it contributes u except when no private cluster and no mark is selected, in which case every hub twin must itself be selected, so the correction is u-c. That no-mark branch contribution is E_i=D(G_i-M_i,a). The graph has connectivity at least r if each branch does and has at least r distinct marks, since every cluster has m>=r vertices and each branch retains a connection after fewer than r deletions.

With normalized pairs R_i=D_i/E_i, S_i=T_i/E_i, take two branch products (R_P,S_P) and (R_Q,S_Q), and retain the marks of Q in the host. Writing A0=c^l, B0=uY^l, C0=u-c, the host's normalized pair is

    R'=(A0 R_P R_Q + B0 S_P S_Q - C0)/(A0 R_P+B0 S_P-C0),
    S'=((A0 R_P+B0 S_P) S_Q-C0)/(A0 R_P+B0 S_P-C0).

This follows by the same three cases; deleting all Q marks disconnects their reduced graphs and leaves the P-host. Thus S'-1 and R'-S' scale diagonally from S_Q-1 and R_Q-S_Q. The correction term in (2) is why the ordinary private-leaf one-ratio affine proof cannot just be blown up. A reversible two-coordinate interpolation argument for these normalized pairs, with sufficiently many independent seed directions, is a concrete remaining obligation. No such closure or root theorem is asserted here.

## Evidence and scope

[Exact supplementary checker](../sims/bipartite-affine-seed-agent6.py): 12 profile-identical block switches, cross-joins, marked/deleted triples (including local isolated padding), 12 exact star-decoration identities, and 3 safe-support completion identities passed. The proofs of the cross-join and decoration identities are not dependent on exhaustive graph enumeration except the two explicit small block polynomial/profile identities, which are reproducible by the script. A scoped search for ordinary domination roots in bounded-diameter bipartite graphs and neighborhood-profile-preserving switches on 2026-12-01 found general domination-join identities and neighborhood-polynomial literature but no matching theorems; external priority and independent review remain pending. The complete original unrestricted classification is already verified in the repository; these are structural companions and a partial route to the separate high-connectivity bipartite question. No new original-problem count.
