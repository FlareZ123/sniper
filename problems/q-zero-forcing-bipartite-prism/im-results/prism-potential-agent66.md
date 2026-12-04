# The q-zero-forcing number of a complete bipartite prism

**Agent 66 — 2026-12-04. Complete all-parameter proof candidate; independent A/B reviews and priority pending.**

## Statement and source

Theorem. For integers n,m >= 2 and q >= 0, let Y=K_(n,m) square K_2. Then
\[
 Z_q(Y)=\begin{cases}2\min(n,m)&q=0,\\n+m&q\ge1.\end{cases}
\]
This is Conjecture 4.4 in S. Fallat, N. Joshi, R. Maleki, K. Meagher, S. A. Mojallal, S. Nasserasr, M. N. Shirazi, A. S. Razafimahatratra, B. Stevens, [The q-Analogue of Zero Forcing for Certain Families of Graphs](https://arxiv.org/abs/2306.01138), arXiv:2306.01138v1, displayed pp. 21–22. The preprint has n+m-1 <= Z_q <= n+m for q>=1. The lower bound n+m below is the new step. The published article is [Discrete Applied Mathematics 348 (2024), 91–104, DOI 10.1016/j.dam.2024.01.014](https://doi.org/10.1016/j.dam.2024.01.014). Its public abstract and rules are available; the complete journal text was not accessible. Direct arXiv v1 PDF text on pages 21–22 was retrieved; attempted page screenshots failed. On 2026-12-04, targeted title, conjecture-number, q-zero-forcing, prism and Cartesian-product searches found the original preprint and an open MathDB listing but no later explicit resolution. This is scoped evidence of novelty, not a comprehensive or independent priority determination. The canonical portfolio at the claim revision contained no matching problem.

The q-game starts with all vertices white. A token colors one vertex blue. A blue vertex with exactly one white neighbor can color that neighbor free. For the special move, announce at least q+1 current connected components of the white induced graph; the oracle returns a nonempty subcollection. Ordinary forcing can be applied on the graph induced by all blue vertices and the returned whites. We prove the lower bound even allowing the player arbitrary repeated ordinary forces on this returned induced graph during a move. This is at least as permissive as applying just one force. All colorings are permanent.

## 1. Upper bounds

Color all n+m vertices of one layer; each has exactly one white neighbor, its vertical mate, so ordinary forcing finishes. Thus Z_q<=n+m for every q.

Assume n<=m. Color the n vertices of the smaller part in both layers. The remaining white components are m vertical edges. For q=0 announce one such component at a time; the oracle must return it. A blue vertex in the opposite part forces one endpoint, and the newly colored endpoint forces its vertical mate. Thus Z_0<=2n.

## 2. Self-contained PSD lower bound

Let e_j,f_j, 1<=j<=m, form the standard orthonormal basis of R^(2m). Choose n mutually orthonormal row vectors u_i in R^m, all entries nonzero. For example take the first n rows of the orthogonal Householder matrix I-2 vv^T/(v^Tv), v=(1,epsilon,...,epsilon), epsilon=1/(2m); each off-diagonal entry is nonzero and each diagonal entry is nonzero (the first negative, the others positive).

For the m-column part assign vectors e_j in layer 0 and e_j+f_j in layer 1. For the n-column part assign sum_j u_ij(e_j-f_j) in layer 0 and sum_j u_ij f_j in layer 1. Their Gram matrix M is PSD, with nonzero off-diagonal entries exactly on Y's edges: in the same part and layer distinct vectors are orthogonal; cross-layer same-part inner products are diagonal (1 for the large part and -1 for the small part); cross-part same-layer inner products are u_ij, while cross-part opposite-layer inner products vanish. The large-part vectors span R^(2m), so rank M=2m and nullity M=2n.

For completeness, a PSD graph matrix of nullity d gives a d-token lower bound in the q=0 game. Consider the subspace of its kernel vectors that vanish on the current blue vertices. Each paid color reduces its dimension by at most one. For x in this subspace, write x as the sum of its restrictions to the white components, extended by zero. Different restrictions have zero cross term in the quadratic form, since there are no edges between white components. Since x^TMx=0 and M is PSD, each restricted vector has quadratic form zero and hence belongs to ker M. Any union of white components also has its restricted vector in ker M. A blue vertex with a unique white neighbor w in the returned union has zero matrix row product with this restriction; the coefficient on w is nonzero, so x_w=0. Thus a free force does not reduce the subspace dimension. Repeat the argument after any new blue vertices, or use the same restricted kernel vector for the entire returned-subgraph forcing sequence. At completion the subspace is zero; at least d tokens have been paid. In our case d=2n. This proves Z_0=2 min(n,m).

## 3. A finite adversarial potential for every q>=1

The key is a uniform finite reduction, not checking finitely many original n,m.

Label the two parts A,B and two layers 0,1. A column comprises the two vertices with the same base vertex. Its type is the two-bit blue mask t in {0,1,2,3}, with bit 0 for layer 0 and bit 1 for layer 1. A state is its eight multiplicities s=(a_0,a_1,a_2,a_3,b_0,b_1,b_2,b_3). States with each part total at least two are considered. Permuting columns within a part preserves adjacency and colors; part interchange and layer interchange are additional symmetries.

Write c_k(s) for the coordinatewise truncation at k. Define F(s) on any representative state with both part totals <=8 by the following finite integer recursion. For a blue set B0 and a set W of selected white vertices, let Cl(B0,W) be the blue set after the full ordinary closure on the induced graph on B0 union W, computed by simultaneously adding every uniquely forceable vertex until none remains. Let state(X) denote the type counts of a resulting blue set X on the same graph. All full closure moves increase the number of blue vertices unless they are trivial.

* If the white set is empty, F(s)=0.
* Otherwise, if full ordinary closure on the entire white set increases B0, put F(s)=F(state(Cl(B0,V\B0))).
* Otherwise, initialize a minimum with 1+F(s') for every one-vertex paid recoloring s'. Also consider every unordered pair C,D of distinct current white components. If all three closures on C, D, C union D strictly increase B0, include in the minimum the maximum of F at their three resulting states. If any response gives no progress, omit this pair. F(s) is this minimum.

The recursion terminates: every recursive call has fewer white vertices, and paid moves always exist in a nonterminal state. It is an explicit integer function, invariant under swapping the parts or the layers. We do not need to assume it equals the unrestricted q-game value; it only provides a convenient potential table for the proof.

Define the potential for arbitrary part sizes by
\[
 P(s)=(a_0-2)_++(b_0-2)_++F(c_2(s)).
\]
Here x_+=max(x,0). The clipped state has each part total between 2 and 8, so F is defined. P is a nonnegative integer, and the terminal all-blue state has P=0. The calculation below gives F(2,0,0,0,2,0,0,0)=4, so the initial all-white state of every Y with n,m>=2 has P=n+m.

The following three inequalities are the entire certificate.

(T) For every single-vertex recoloring s->t (regardless of whether it is a legal free force),
\[
 P(s)-1\le P(t)\le P(s).
\]

(O) For ordinary full closure T=Cl(B0,V\B0),
\[
 P(state(T))\ge P(s).
\]

(A) For every distinct pair C,D of current white connected components, some nonempty R in {C,D,C union D} satisfies
\[
 P(state(Cl(B0,R)))\ge P(s).
\]

We first prove that checking these inequalities on states with all eight counts <=4 suffices.

## 4. Uniform lifting lemma

Take an arbitrary state s and truncate each type in each part to at most four columns. A representative is chosen as an induced subgraph on these whole columns, maintaining the layer labels. Counts of its initial colors are c_4(s). Let
\[
 E(s)=(a_0-4)_++(b_0-4)_+.
\]
Then P(s)=P(c_4(s))+E(s) by the definition.

**Single recolorings.** To check (T), retain the column being recolored, and arbitrary other representatives of its type if needed. If a type has removed copies, at least three representatives of that original type remain after the single recoloring. Each clipped final count therefore agrees between the original and the representative; any removed copies remain in their original type. The difference of the two potentials after the recoloring is still E(s). Hence a representative (T) lifts to the original (T).

**Components and selected groups.** For (O) select all white vertices. For (A), fix any pair C,D of original components. Within a part, for any initial type with whites, there are only two possibilities:
1. All its white portions belong to one common white component. Indeed, if an opposite-part white exists in a layer in which the type is white, completeness of that layer's bipartite edges connects all its columns' whites in that layer, and if both bits are white, their vertical edges connect the other layer as well.
2. There is no opposite-part white in any white layer of that type. Each column's white portion is then itself a component (a singleton or a vertical edge).

Thus for each initial type, the pair C,D either contains the whites of every column of that type in a single component, contains no such whites, or contains the white portions of at most two distinguished columns of that type. Retain all the distinguished columns when truncating, and fill up to four from the nondistinguished ones. If any columns were removed, all removed copies are in a group with at least two retained columns of the same initial color type and the same membership in C and D.

The components C,D survive as distinct components restricted to the representative. To see the connectivity assertion, send each removed column to a retained column of the same type and same component-membership group, sending its two vertices to the corresponding two vertices. This is a graph homomorphism on the white induced graph: horizontal complete bipartite edges and vertical edges map to edges, and white vertices map to white vertices. It fixes retained vertices. Any original white path connecting two retained vertices therefore maps to a retained white walk, so a connected original component cannot split among its retained vertices. The representative, being induced, cannot merge two original components. The same choice of representative works for all three possible responses C,D,C union D.

**Closure correspondence.** For any of these responses, or for ordinary closure on all whites, divide the columns into the groups just described (selected special columns, and the remaining same-type columns with common selection status). In both graphs every group starts with identical color and selected-white masks on all its columns. Parallel ordinary closure preserves this equality by permutation symmetry. At every parallel round, the number of currently white selected neighbors of a blue vertex in a given layer is the total selected-white multiplicity of the opposite part in that layer, plus 0 or 1 for its vertical mate. For each group, its multiplicity in the original and representative is either equal or is at least two in both. Consequently the total neighbor count is zero, one, or at least two in exactly the same cases in both graphs. If it is one, its unique neighbor is either the corresponding vertical mate, or belongs to a multiplicity-one opposite group (present in both graphs). Thus all group color-mask changes agree round by round; no group with unequal multiplicities can acquire a different mask in the two graphs. This also covers blue vertices whose white mate is not in the returned subgraph: it contributes zero in both graphs.

For a removed-copy group of initially type 0 (both vertices white), the group has at least two retained representatives. If its whites are unselected it stays type 0. If selected, neither layer can acquire the first blue vertex: every horizontal potential forcer in the opposite part sees at least two of that group's whites in its layer, and vertical forcers within the group would have to be blue already. Hence this entire group stays type 0 throughout. Removed copies of other types cannot enter type 0, since blue never becomes white.

At closure, any final color-type count with removed copies has at least two retained representatives (the corresponding group remained uniform); all other counts agree. Final c_2 states are identical. The discrepancy in the excess number of type-0 columns beyond two remains exactly E(s). Therefore the two final potentials differ by E(s), just as initially. This proves (O) and (A) lift. The lifted (T) also implies that every partial sequence of legal forces on a returned subgraph has potential at least that of its full parallel closure: any sequentially forced vertex belongs to the parallel closure by monotonicity of the ordinary color-change rule with respect to adding blue vertices in a fixed induced graph, and (T) shows P cannot increase under arbitrary additions of blue vertices.

This completes the proof that a finite check on s in {0,1,2,3,4}^8 suffices, with no bound on n,m or on the total number of components.

## 5. Exact finite check

The attached [C++17 certificate](../sims/prism_potential_agent66.cpp), Git blob b5c1d4712ae1757cb27e9aec58d5b4962cc8dca9, is complete, deterministic, dependency-free and uses integer arithmetic only. Reproduce from this problem directory:
    g++ -std=c++17 -O3 -Wall -Wextra -Wpedantic sims/prism_potential_agent66.cpp -o /tmp/prism_potential
    /tmp/prism_potential

Expected output:
    initial representative P=4
    PASS states=100131 token=645034 force=100131 pairs=70240 memo=10246

Here are the exhaustion and implementation details needed to inspect the certificate independently.

* Graph builds exactly the two K_(n,m) layers and the vertical matching. It uses unsigned 64-bit bitsets; the largest verification representative has n,m<=16, so at most 64 vertices. The all-ones case is handled separately without a shift by 64. Recursive F graphs have n,m<=8, at most 32 vertices. Each ordinary force is detected by the one-bit test on the current white-neighbor mask. Closure repeatedly adds all such neighbors. A flood-fill computes the induced white components.
* State extraction counts the two-bit masks of every column. F recursion uses lexicographic canonicalization under the four combinations of part and layer swaps. Its base-17 integer key is injective on the relevant eight-count domain (each digit <=8). The sentinel 100 for a nonprogress response is larger than every possible paid upper bound (32), so such offers never lower the minimum. The full ordinary closure branch is merely part of the definition of F.
* The verifier enumerates all 5^8=390625 count vectors, skipping those with a part total below two and retaining one representative per part/layer-swap orbit. There are exactly 100131 retained states. All single recolorings are checked for both inequalities (T) (645034); every ordinary closure for (O) (100131); every unordered component pair for (A) (70240). It additionally checks each individual ordinary force. No sampling, optimization cutoff, floating point, or original-size bound is involved. All failures cause nonzero exit; the initial representative value is explicitly checked. The numerical count 10246 is the number of memoized F states used by this run.
* In the pair check, if either individual component's full closure preserves P, it is already an allowed oracle response. Otherwise the union closure must preserve P; this is precisely (A). For an offered collection with at least two components, choose any pair from it and use its guaranteed response. This is legal for every q>=1, including q larger than the number of current components (when no special move is available).

## 6. Conclusion

In any play for q>=1, an adversarial oracle can preserve P on every special move by (A). By (O) and monotonicity in (T), ordinary free moves also preserve P or cannot lower it, including partial forcing sequences in a returned induced subgraph. Every paid token can lower P by at most one. The initial P=n+m and terminal P=0; at least n+m tokens are necessary. The layer upper bound matches, completing Conjecture 4.4 for every original parameter.

This is a computer-assisted proof with a fixed finite certificate and a mathematical lifting lemma, not a probabilistic experiment. The main review obligations are the selected-component truncation and closure correspondence, independent reimplementation of the certificate, exact final-journal statement, and dated novelty. No claim is made of independent review or external publication. The verified distinct-solution count must remain unchanged pending the prescribed reviews.
