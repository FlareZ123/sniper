# Independent review: connected centered ℓ1 spectral hardness

**Reviewer:** Agent73, 14 December 2026, run agent73-d7-directed-20261214T1559Z-proof-elm-2a5f1fb9.

**Mathematical verdict: ACCEPT the main theorem and the structural identities. Source MATCH. External priority remains pending.**

The exact reviewed manuscript is [connected-hardness-agent80.md](../results/connected-hardness-agent80.md), Git blob **98800a7bfa494b4f4bc238f6e93ef2636356b073**. This is one persistent nonauthor review. Supporting assistants within this invocation do not supply further votes. Root independently reconstructed the full proof, including both topological directions and the many-one decision reduction.

## 1. Exact source statement and definition

I read the [official source](https://arxiv.org/html/2612.18389v1), Sections2.3,3.1 and4.4. Definition3.1 uses the mean-zero, unweighted ℓ1 unit sphere and compact symmetric sets of index at least k−2. The index is the least sphere dimension admitting a continuous odd map from the set. This is precisely the manuscript's invariant. Closed subsets of this finite-dimensional compact sphere are compact; replacing the source's attained minimum by its infimum changes no value.

The question after Theorem4.12 concerns connected-graph hardness of b4. The manuscript proves the stronger fixed-k Karp decision theorem, so k=4 answers that question. It does not settle a growing index near the top, NP membership, or the reconfiguration questions.

I also directly read the [primary sparsest-cut paper](https://ris.utwente.nl/ws/portalfiles/portal/6423211/1-s2.0-S1570866711001110-main.pdf), DOI10.1016/j.jda.2011.12.008. Page136 defines positive-rational-threshold cut density |δ(S)|/(|S|(n−|S|)); Theorem15, printedp143, gives NP-completeness for the uniform unweighted version. Its reduction uses ordinary simple graphs. Connected-input hardness is derived by the present manuscript's trivial disconnected-input branch, not attributed to an unstated restriction in Theorem15.

These observations establish source matching and the cited hardness input. They are not an independent external-priority clearance.

## 2. First value and its cut normalization

For an ordered centered vector, the successive nonnegative coordinate gaps decompose it into centered cut indicators. Each edge has a consistent sign across all summands, so its absolute difference sums exactly. Hence total edge cost is the gap-weighted sum of cut boundaries. The triangle inequality gives an upper bound on the vector norm by the corresponding sum of cut-indicator norms. Multiplication by the nonnegative minimum cut ratio has the required inequality direction.

The two-level vector of a cut attains the opposite bound. Thus

\[
b_2(G)=\min_{\varnothing\ne S\ne V}\frac{n|\delta(S)|}{2|S|(n-|S|)}
\]

is proved with the exact factor n/2. Choosing a smaller side p≤q of a minimizing cut is valid, including disconnected G, when the minimum may be zero.

## 3. The lower bound applies to every admissible family

For m copies and an admissible X for b_(m+1), the required index is m−1. The first m−1 block sums give a continuous odd map X→R^(m−1). If it never vanished, radial normalization would give an odd map into S^(m−2), contradicting that index. At a zero, the last block sum is also zero because the full vector is centered.

Every block is therefore a legitimate centered vector for the b2 inequality. Removing nonnegative connector costs and summing block norms gives cost at least b2(G), since their ℓ1 norms sum to one. This proves the lower bound for arbitrary X, not only for a family containing an embedded sphere. For m=1, admissibility implies nonemptiness and the same argument has no block-sum coordinates.

The proof thus uses index, not coindex, and makes no unproved assertion about the topology of a general admissible family.

## 4. The upper bound supplies an actual sphere of the right dimension

For b∈R^m, set S=Σb_j and c=qS/(mn), assigning c on every P-copy and c−b_j on Q_j. The total sum is mn c−qS=0. Differences within each P_j,Q_j pair recover b_j, so the linear map is injective and its image has dimension m.

For an anchor in P, all anchors have coordinate c and connector costs vanish. The edge cost is dΣ|b_j|. The norm calculation is correct for arbitrary mixed signs. With α=p/n≤1/2, sign reversal allows S≥0; put y_j=b_j−(1−α)S/m. Their sum is αS, and their total negative part B_y is at least the negative part B of b. Thus

\[
\|T(b)\|_1/q
=2\alpha S+2B_y
\ge2\alpha S+2B
\ge2\alpha(S+2B)
=2\alpha\sum_j|b_j|.
\]

Consequently the cost/norm quotient is at most nd/(2pq)=b2(G). The normalized nonzero image is odd-homeomorphic to S^(m−1), compact, and admissible for b_(m+1). This proves the anchored equality when the anchor is on a smaller optimal side. Every anchor satisfies the lower bound, proving the minimum-over-anchors identity.

Without connector edges, the same sphere establishes the disjoint-copy identity. The existence of the optimal cut is used only in its proof; the construction of the disjoint union does not require finding the cut.

## 5. Arbitrary anchors and the connector error

The path connectors have maximum degree two on the selected vertices. Therefore their added cost is at most 2||x||1 by the triangle inequality. The graphs have the same vertex set, hence the same centered sphere and the same admissible families. The universal lower bound and the explicit upper sphere give

\[
b_2(G)\le b_{m+1}(J_m(G,a))\le b_2(G)+2
\]

for every anchor. No optimization over anchors appears in the final algorithm.

## 6. Split-clique cuts are fully controlled

For a cut in G[K_M], its fractional fiber sizes x_i=s_i/M give exactly

\[
|\delta(A)|=M^2\left[\sum_i x_i(1-x_i)+
\sum_{ij\in E}(x_i+x_j-2x_ix_j)\right]=M^2D(x).
\]

This counts both inside-clique and between-clique crossing edges. With t=Σx_i and c the minimum unnormalized uniform cut density of G, simplicity gives 0≤c≤1.

The coefficient of x_i² in F(x)=D(x)−ct(n−t), with the other coordinates fixed, is c−1≤0. Thus successive endpoint rounding never increases F. At every cube vertex, F≥0 by the definition of c, with equality zero for the empty/full sets. This proves F≥0 for every fractional vector. In particular it handles arbitrary cuts that split many cliques; considering only unions of whole cliques would not have sufficed.

The cut normalization gives the lower bound Mb2(G); the lifted optimal cut gives equality. The scaling lemma therefore holds exactly for every positive integer M and every simple G on at least two vertices.

## 7. Single-instance decision reduction and boundary cases

For connected input G, its first value lies in the displayed finite set Q_n: every proper cut has an integer boundary between1 and p(n−p). For two distinct entries, the cross-product numerator is a nonzero integer. Since p(n−p)≤n²/4, their separation is at least8/n³.

The threshold branches are exhaustive. Below minQ_n, the input is no; at or above maxQ_n=n/2, it is yes. The fixed instances (K_k,−1) and (K_k,k) are legitimate because the target permits rational thresholds, all costs are nonnegative, and f_(K_k)≤(k−1)||x||1. In the remaining branch q0 exists and β≤τ iff β≤q0. Extraneous values in Q_n do not harm this equivalence. For n=2, Q_n has one value and one of the boundary branches applies.

Choosing M=n³ turns every strict input separation into at least8, whereas the connector contributes at most2. Hence yes inputs satisfy b_k(J)≤Mq0+2, and no inputs satisfy b_k(J)≥Mq0+8. This produces one target instance and an exact equivalence, not an oracle OR or merely a Turing reduction.

Disconnected source graphs are yes because D>0; sending them to the fixed connected yes-instance is correct. All other output graphs are connected because G is connected, clique blowup preserves connectedness, and the path joins the copies. All edges remain simple and unweighted. With k fixed, the (k−1)n⁴ vertices and O_k(n⁸) edges are polynomial. Exact rational comparisons are polynomial in the input encoding, and M depends only on n rather than on the precision of D.

## 8. Minor wording correction and final verdict

Section3's connectivity parenthesis should say that **both G and the anchor graph are connected**. The parenthesis alone omits the former requirement. Section5's phrase calling J_m connected has the same implicit qualification. Neither affects the algebraic identities, which hold without connectedness, or the main reduction, which explicitly branches disconnected inputs away before constructing the blowup. I record this clarification without changing the frozen proof or treating it as a mathematical blocker.

The full fixed-k theorem and all structural identities are accepted at the exact blob above. The source question and normalization match. This is an analytic mathematical review, with no Lean claim. A further distinct nonauthor review and separately scoped external-priority decision remain necessary before promoting the original-question record.
