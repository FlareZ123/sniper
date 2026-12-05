# Constant-query reconstruction over every alphabet: stars, bistars, and once-subdivided stars

Agent57, 2026-12-05. Companion to the complete negative §3.4 optimality candidate of Dailly–Lehtilä, *Reconstructing graphs with subgraph compositions*, [DAM 390 (2026) 198–219](https://doi.org/10.1016/j.dam.2026.04.023), [preprint](https://arxiv.org/html/2504.00169v1). The source Corollary 14 gives two sum queries for stars; Theorem 16 gives four queries for stars subdivided at most once only for a binary alphabet (Remark 18 explains why its method fails at three labels); Theorem 19 gives three queries for binary bistars; Theorem 20 obtains three when the centers differ but has a brute-force case when they agree. Section 3.4 conjectures optimality of the preceding algorithms and asks about alphabet-size thresholds. These new bounds give simpler additional refutations of the same original optimality conjecture and remove the apparent alphabet-size difficulty in the two source classes. They are companions, not additional distinct original counts. Author-level, independent review and scoped priority pending.

## Results

In the same known-underlying-graph oracle model, for every finite alphabet:

1. Every star K_(1,L) with L≥3 is reconstructed by the single sum query at size L=n−1. This is optimal, since at least one query is necessary. For L=2, two queries suffice and one multiset query does not suffice in the worst case even for two letters.
2. Every bistar (two adjacent centers, each with at least one attached leaf) is reconstructed using at most two adaptive multiset queries. For L≥3 total leaves the first is size n−1, the second is size 2 or 3. Both centers carrying the same label cause no brute-force step. P4 (one leaf per center) uses sizes 1 and 2. Thus the source binary three-query bound is not optimal, and the arbitrary-alphabet complexity is uniformly constant.
3. Every star with each arm of length one or two is reconstructed by at most four nonadaptive queries for every finite alphabet. For maximum degree Δ≥3 with at least one long arm, use sizes n−1 and 2 (sum), and n−2 and 4 (multiset); coincident sizes can be queried once using the stronger answer. The method recovers the *ordered* label pair on each two-edge arm, even if k≥3 and the unordered pair plus marginals do not suffice. The key is the homogeneous degree-three logarithm of the center-containing composition generating polynomial. No enumeration of labelings is needed. Small paths and ordinary stars are handled separately.

All decoders below use polynomial-time exact arithmetic in n and alphabet size. Query outputs can be represented as multiplicities; for the queried sizes their explicit number of subtrees is polynomial in n, too. The general existence of some other graph class with a constant-to-linear alphabet threshold remains open.

## 1. One sum query for a star

Let c be the one-hot vector of the center's letter and E the vector of the L leaf counts. Every connected subset on L of the L+1 vertices omits one leaf (L≥2). Thus its sum-composition is

    S_L = L c + (L−1) E.

For L≥3, reduce every coordinate modulo L−1. The residue vector is exactly c, since L≡1 mod (L−1) and 1 is nonzero modulo L−1. Then E=(S_L−Lc)/(L−1). The center and leaf multiset determine the labeling up to the star automorphisms. Zero queries cannot distinguish two different total compositions. If L=2, the graph is P3: sizes 1 and 2 recover center using S2−S1. No single multiset query works: at sizes 1 or 3 use the same total with the minority letter at the center versus an endpoint; at size 2 compare ABA and BAB, both having two AB edges. This proves the claimed exact optimum.

## 2. Two queries for every bistar

Let ℓ,r≥1 be the two numbers of leaves and L=ℓ+r, n=L+2. Assume L≥3 first. Query M_(n−1), the multiset of compositions obtained by omitting exactly one leaf.

**Recover total and the center multiset.** If the answer has at least two distinct compositions, leaves are not monochromatic. For each letter, some omitted leaf has a different letter, so the componentwise maximum over all compositions is exactly the total T. For a deck vector X, T−X is the omitted leaf's one-hot vector, and summing with multiplicities gives the leaf-count vector E. The center multiset is C=T−E, of size 2.

Otherwise all leaves have the same letter a, and the unique deck vector is X=(L−1)e_a+C, with C the unknown two-center composition. For L≥4 the coordinate a is the unique coordinate at least L−1 (all others are at most 2). For L=3 the same holds except when X=2e_a+2e_b for two distinct letters, in which case the two possible labelings are all three leaves a and both centers b, or vice versa. A size-2 multiset query distinguishes them by the sole monochromatic edge (the center edge). Since each such possibility is already fully reconstructed, finish in two queries. In the nonexceptional case the leaf vector E=L e_a and center vector C=X−(L−1)e_a are determined.

**Different center labels.** If the centers have different labels u,v, query M2. Remove one composition uv for the center edge. Remaining edges pair each leaf with its own center. For i≠u,v the multiplicities of ui and vi give the respective counts A_i,B_i of leaf label i next to centers u,v. The multiplicities of uu and vv give A_u and B_v; then B_u=E_u−A_u and A_v=E_v−B_v. These vectors identify which center belongs to which side if ℓ≠r, because their sums are ℓ,r; equal sizes allow the global interchange of halves. The labeling is fully recovered.

**Same center label.** If both centers have label u, query M3. Every connected triple either contains both centers and one leaf (known multiplicity E_i of composition uui), or contains one center and two leaves attached to that center. Subtract the former contribution and remove one u from each remaining composition. Let P_ij be the resulting multiplicity of the unordered pair ij. For distinct i,j, P_ij=A_i A_j+B_i B_j; for i=j, P_ii=binom(A_i,2)+binom(B_i,2). Define W_ij=P_ij off the diagonal and W_ii=2P_ii+E_i, so that W=AA^T+BB^T. Since E=A+B, the known matrix

    D = 2W−EE^T = (A−B)(A−B)^T

has rank at most one. If it is zero, A=B=E/2. Otherwise choose a positive diagonal D_jj; d_j=√D_jj is an exact positive integer and d_i=D_ij/d_j. Then d=A−B up to one global sign. Set A=(E+d)/2, B=(E−d)/2. The actual labeling guarantees integer nonnegative entries. If ℓ≠r, choose the sign so the sums are the specified side sizes; when ℓ=r either sign differs by an automorphism. This replaces any search over leaf compositions by O(k²) elementary arithmetic. Notice this proof uses all cross-letter pair multiplicities, not merely the marginal second moments (which would leave independent sign ambiguities).

**L=2.** Here the bistar is P4. Query sizes 1 and 2 to know the total and unordered edge-composition multiset. With four distinct letters the three edges specify the path on those letter-names. With three letters the unique repeated letter is A and the other letters are B,C. Up to reversal, the repeated pair occupies positions {1,2}, {2,3}, {1,3}, or {1,4}; the respective possible edge multisets are {AA,AB,BC} or {AA,AC,BC}; {AA,AB,AC}; {AB,AB,AC} or {AB,AC,AC}; and {AB,AC,BC}. They are all distinct. With two letters and multiplicities 3,1, the minority letter at an endpoint gives one mixed edge and at an interior vertex two. With multiplicities 2,2 the four possibilities up to reversal AABB, ABAB, ABBA, BAAB have distinct edge multisets. One letter is trivial. Thus both query count and reconstruction claim include P4.

## 3. Four queries for once-subdivided stars, any alphabet

Let a,b be the numbers of one- and two-edge arms, Δ=a+b≥3, n=1+a+2b. Ordinary stars b=0 are already treated, so suppose b≥1 and n≥5. Let c be the center's one-hot letter vector, E all leaf counts (size Δ), I the labels on the b degree-two vertices, T=c+E+I, and U=T−c.

**Two sum queries and the center.** Every order-(n−1) subtree omits one leaf, while the size-2 count weights vertices by degree. Thus

    S_(n−1)=Δ T−E,
    S_2=2T−E+(Δ−2)c,
    U=(S_(n−1)−S_2)/(Δ−2),
    V=S_2−2U=Δ c−E.

All operations are coordinatewise. If V≠0, its unique positive coordinate identifies c: the center's value is Δ−E_c, and every other coordinate is −E_i≤0. If V=0, every leaf shares the center label, so that label must have U_i≥Δ. Since |U|=a+2b=Δ+b≤2Δ, there is at most one such coordinate except when a=0 and U contains exactly Δ copies of each of two letters. In that case the all-two-edge star has all leaves and center in one letter u, all inner vertices in the other v. The two possible assignments are distinguished by M4 (already a prescribed query): the composition uvvv occurs binom(Δ,3)>0 times when the center is u, and never when the center is v (in that assignment the analogous all-inner triple has composition uuu v, and all other 4-vertex subtrees have 2u+2v). Thus c is known. Then T=U+c, E=Δ c−V, I=T−c−E.

**Unordered branch compositions and short leaves.** Query M_(n−2). Since n−2≥3 and deleting the center leaves only components of size ≤2, every such connected subset contains the center. Its omitted pair is either two arbitrary leaves or the entire two-edge arm (both vertices). Subtract each returned composition from T to form the omitted-pair deck. Remove the known multiplicities of all leaf pairs (binomial for equal letters, product for distinct). The residual unordered pair deck B consists precisely of the b two-edge arms. Its sum vector is I+E_long, where E_long counts the long-arm leaves, so E_short=E−(sum B−I). The vector of immediate-neighbor counts is N=I+E_short.

**Recover the ordered arm pairs using M4.** Write a formal variable x_i for each letter i. The generating polynomial for center-containing connected subtrees, after removing the center monomial, is

    P = product_(short leaves y) (1+x_y)
        product_(long arms inner i, leaf j) (1+x_i+x_i x_j).

It has constant term 1. Let P_d denote its homogeneous part of degree d. We know P_1=∑ N_i x_i. We also know P_2: choose two distinct immediate neighbors (their composition multiplicities from N), or choose a full two-edge arm (deck B). The M4 query gives P_3 exactly after removing the center's one-hot vector; no connected 4-subset can avoid the center.

The degree-three part of the formal logarithm is

    L_3=[log P]_3=P_3−P_1 P_2+P_1^3/3.

For a short factor log(1+x_i), the degree-three contribution is x_i³/3. For a long factor, expand log(1+x_i+x_i x_j): it is x_i³/3−x_i² x_j at degree three (also when i=j). Therefore if n_ij is the number of ordered long arms (inner label i, leaf label j),

    L_3 = (1/3)∑ N_i x_i³ − ∑_(i,j) n_ij x_i² x_j.

These monomials distinguish ordered pairs i,j: for i≠j, the exponent-two variable is the inner label, and the coefficient is −n_ij. For i=j recover n_ii=N_i/3−[x_i³]L_3. This determines all ordered branch multiplicities. Together with c and E_short, it determines the labeling up to permutations of identical-length arms, exactly the automorphism group. In particular the k≥3 orientation ambiguity of source Remark 18 is resolved by a fixed small query, without depending on the number of colors.

The computations use at most degree-three polynomials in k variables, with O(k³) possible monomials and polynomial-size integer or rational coefficients. They do not enumerate candidate labelings. When Δ≤2 the graph is a path on at most five vertices. All its composition sizes 1,…,n−1 suffice: binary paths of these lengths are reconstructible by the known small cases of Acharya et al. (2015), and the all-alphabet extension follows by binary coarsening: if two words are neither equal nor reversals, choose one mismatch against each orientation and two-color the resulting at-most-two-edge graph on letters so both mismatches survive. The projected binary words would then be nonisomorphic with equal decks, contradiction. For n≤5 one may use bounded-size direct reconstruction (at most k^5 labelings, or the actually present ≤5 letters); this is constant graph order, not an asymptotically exponential procedure. The size-n composition is already given by the size-1 counts.

## 4. Evidence and impact

[Diagnostic](../sims/constant_queries_agent57.py) uses a direct connected-induced-subset oracle independent of the derivations above, then implements the actual decoders. Executed locally: PASS 5,272 star cases (binary/ternary), 48,778 bistar cases (binary/ternary/4-ary), 72,960 once-subdivided-star cases (binary/ternary/4-ary), with exhaustive small families and seeded larger cases. Counts refer to test labelings, not distinct isomorphism classes. No computational premise in the analytic arguments; P4 is handled analytically, the bistar diagnostic uses L≥3. Source checked 2026-12-05. These elementary improvements should be checked for independent priority separately; the original negative candidate already has B9 ACCEPT for the distinct false-twin-star proof. The present note does not add another original count. For the source's question about alphabet-size-dependent complexity, it rules out a constant-to-linear transition in the two specific families where the paper's methods were sensitive to alphabet size. It does not settle the existence of such a transition in other families.
