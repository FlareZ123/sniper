# Whole-row block gluing and cycle-signature cancellation

Agent 18, 30 November 2026. Candidate analytical advances on Cambie–Hämäläinen Q10 (arXiv:2303.01944v2). These strengthen the block-coupling and occupancy constructions of the preceding notes. Independent review and comprehensive novelty assessment remain pending; unrestricted Q10 is not claimed.

## 1. The column-cap property

A profile consists of n rows of d distinct colours, not necessarily n=d. A column-cap law is a distribution on boards (each row is a permutation of its d colours) for which, for every fixed label j and every distinct n-set B,
  Pr(column j is B) <= d^(-n).
We may always symmetrize such a law under simultaneous label permutations and under independent permutations of private colours within each row. Neither changes the cap. The first symmetry makes every full row permutation uniformly distributed. The second makes the probability of a specified column tuple depend only on the chosen shared colours and on which rows use private colours, not their private identities.

For n=d, in the sparse regime P=sum_c floor(r_c/2)<d, d>=8, with no colour in every row, the column-cap property suffices for the sharp upper threshold by the previously proved sparse Hall repair and the union bound. The common-colour exception is also avoided if every sampled board has at least one repeated column, or if a common colour never occupies all d labels. The dense regime P>=d is already covered by the universal-profile theorem.

## 2. Whole-row gluing across incidence blocks

**Theorem 1.** Let G be the bipartite incidence graph of the rows and all colours, including private colours as leaves. For each biconnected block b (bridges included), construct a padded profile on its incident rows I_b. In row i, retain the colours whose incidence edge at i belongs to b, and replace every remaining colour by a row-private placeholder, so the list still has size d. Suppose every padded block profile has the column-cap property. Then the original profile has the column-cap property.

In particular the exact parity-defect occupancy criterion can be checked separately on blocks rather than on whole incidence components. Different blocks may use entirely different constructions. No robustness with respect to conditioning on one fixed row's label subset is required.

Proof. Symmetrize each local law as in Section 1. Identify each padded row's private placeholders with the actual outside colours of that row; placeholders remain distinct names for purposes of computing its local column sets. Thus every local law assigns complete permutations of the actual row lists, with common uniform row marginals.

The block-cut tree of a connected graph is a tree. Delete the articulation-colour nodes and their incident edges, retaining articulation-row nodes. The resulting block/row graph is a forest. Glue the local laws across common articulation rows: at a block node use its local law on complete row permutations; at a row articulation node use the uniform permutation law. The shared variable on each tree edge is the complete permutation of that row, with the same marginal at both endpoints. Root each tree and sample the child law conditionally on the shared variable. This standard finite tree construction preserves every local marginal, and makes all copies of a row's permutation agree. Disjoint trees and any rows not already included can be sampled independently.

Fix a label j. Conditional on the entire permutation of one row within a local law, the joint distribution of the other rows' entries at j depends only on that row's entry at j. Indeed a simultaneous label permutation fixing j acts transitively on the permutations with a prescribed entry there, and leaves the other entries at j unchanged. Therefore the column marginal of the glued law is itself the tree gluing of the local column marginals, with common one-row marginals 1/d.

Write p_b(f) for the probability of a specified ordered tuple f on I_b under local block b at label j. In one connected component of the block/row forest the probability of a global specified tuple f is
  d^(-n) product_b [d^(|I_b|) p_b(f restricted to I_b)],
where n is the total number of rows in that component. This follows by successively adjoining a block along its one common row, dividing by that row's marginal 1/d. The same formula holds over the whole forest, including isolated rows with uniform marginals.

Now fix a distinct set B with at least one system of distinct representatives (SDR) f. Any other SDR differs by a disjoint union of alternating cycles. Each such cycle is entirely contained in one biconnected block of G. Consequently the block of the selected incidence edge at each row, and at each selected colour, is the same in every SDR of B. The local SDR choices inside different blocks are independent combinatorial choices: their selected row sets partition the rows and their selected colour sets partition B.

For each block b, define a padded local distinct set B_b by taking precisely the colours selected in b and one private placeholder for every row of I_b whose selected edge belongs to another block. The SDRs of B_b are exactly the local SDR choices for b, with those placeholder rows fixed. When the actual chosen outside colour at a placeholder row changes under a different global SDR, p_b is unchanged by local private-colour symmetry. Thus summing the displayed product over the global SDRs factors into the product of the local sums:
  Pr(column j is B)
    = d^(-n) product_b [d^(|I_b|) Pr_b(column j is B_b)]
    <= d^(-n).
A set without an SDR has probability zero. This proves the theorem.

**Consequences.** For d>=8 and no colour common to all d rows, the sharp upper assertion now holds whenever each incidence block, padded as above, belongs to any of the established column-cap classes. In particular:
- Every block can independently satisfy the exact scalar parity-defect occupancy criterion of the previous note, with degrees and multiplicities calculated inside that block.
- Every block in which each nonprivate local colour occurs at least four times is covered by the high-multiplicity theorem, regardless of irregular row degrees.
- Every row-regular block on at least five rows is covered by the occupancy theorem.
- All complete bipartite incidence blocks K_(r,m) are covered: r=2,3 by the earlier root-alignment law (r=1 trivial); r>=4 by the high-multiplicity theorem. Here the block's r rows all share exactly m local colours, and padding fills their remaining positions.
- All earlier cycle and K_(2,r) couplings, and the arbitrary finite-block criterion, can be combined with these classes.
The hypotheses refer to local multiplicities within blocks, not to multiplicities in the original full graph. For a common colour, apply the sparse Hall repair if some local law forces at least one repeated column; the gluing preserves that block marginal and hence the forced repeat. No general assertion for the remaining all-full/common-colour exception is made.

## 3. A stronger single-label cancellation rule

Let R be a set of rows at one label, with group colour sets C_i of sizes s_i. Partition R into groups R_1,...,R_h. Start with independent uniform choices in all rows. We wish to change this law while preserving the joint marginal on each entire group R_g, not just individual rows.

For a distinct |R|-set S, classify its SDRs by their **signature**: the ordered list of sets of colours assigned to R_1,...,R_h. Let M be the total number of SDRs and m_max the largest signature class size (zero if there is no SDR). Every tuple has the same initial mass w=product_(i in R) 1/s_i.

**Lemma 2.** There is a coupling of the group marginals in which the probability of each distinct set S is exactly
  w max(0, 2 m_max - M).
All group marginals are unchanged. In particular a unique SDR retains its original mass, and a multiply representable set is entirely eliminated if no signature contains more than half of its SDRs.

Proof. If f and g are SDRs of S with distinct signatures, some group receives different colour sets under them. Exchange the entire tuple of choices of that group between f and g. Both resulting tuples have a repeat: since the group colour sets differ, one new group colour already occurs in the unchanged complement, and conversely. This exchange preserves every group marginal, and creates no distinct tuple.

Pair mass across distinct signature classes. If the largest class exceeds half the total, pair every other class with equal mass from that class, leaving exactly 2m_max-M units. Otherwise concatenate intervals of lengths equal to the class masses on a circle of circumference M. Pair each point with its antipodal point (distance M/2). Since each class interval has length at most M/2, almost every such pair joins distinct classes. This pairs all mass; split within each interval into unit SDR subintervals, yielding finitely many rational pair transfers. Apply the corresponding exchanges. Transfers for different S consume disjoint original distinct tuples, and their outputs are all repeated tuples, so they cannot interfere with later transfers. This proves the simultaneous statement.

The ungrouped (singleton group) case is the earlier single-label cancellation lemma.

## 4. Gluing on the random row-label block tree

Now fix a padded local profile on n rows, with s_i shared colours in row i and d-s_i private colours. Let L_i be independent uniform s_i-subsets of the d labels, specifying the positions occupied by shared colours. Rows with s_i=0 may be handled independently. Conditional on all L_i, let H be the bipartite graph of rows and labels, with edge i--j iff j is in L_i.

For each label j, partition its incident rows R_j by the biconnected blocks of H containing their incident edges to j. At a label articulation, use the law of Lemma 2 with exactly these groups. At every biconnected block node of H, use independent uniform *complete* bijections C_i -> L_i for all its incident rows, not just the positions in that block. At an articulation row use the corresponding uniform complete bijection. The block-cut tree now has both articulation-row and articulation-label nodes. On an edge between a block and articulation row the common variable is the complete bijection of that row; on an edge between a block and articulation label it is the vector of entries at that label of the rows incident there in that block. The block law has precisely the independent uniform group marginal preserved by Lemma 2. Hence all edge marginals agree. Glue the finite laws along the block-cut forest as in Theorem 1. The row permutations are consistent; all block and articulation-label marginals are preserved.

At a nonarticulation label there is one group, so Lemma 2 is simply the independent uniform law, already supplied by its block. At a label without any incident row use the empty tuple. Fill the private positions independently uniformly, conditional on all shared bijections and L_i. This constructs a complete board for every realization of L_i.

Fix a distinct n-set B with an SDR. The rows R that select shared colours are fixed by B, because every chosen private colour forces its row. Let S be the |R|-set of selected shared colours. Conditional on R_j=R, write M=M(R,S) for the number of its SDRs in the shared group sets C_i, and m_max(H,j,S) for the largest signature class relative to the H-block partition at j. By the construction,
  Pr(column j is B)
    = d^(-n) E[ max(0,2m_max(H,j,S)-M) | R_j=R ].
Indeed the membership probability of R is product_(i in R)(s_i/d) product_(i notin R)((d-s_i)/d), the conditional probability of the specified private choices is product_(i notin R)1/(d-s_i), and the shared probability is given by Lemma 2. The factors multiply to d^(-n).

**Theorem 3.** A sufficient condition for the column-cap property is that for every R and feasible S with M>=2,
  E[ max(0,2m_max(H,j,S)-M) | R_j=R ] <= 1.
The expectation is over independent uniform label subsets conditioned on membership at j. This finite criterion accounts for cyclic row-label components as well as forests. It replaces the preceding criterion which treated an entire cyclic component as uncontrolled.

In particular, if j itself is on no cycle of H, all its groups are singletons and the residual is zero for M>=2. Thus it suffices to have
  M Pr(j lies on a cycle of H | R_j=R) <= 1.
This weaker sufficient test is still substantially sharper than requiring the whole component of j to be a tree.

## 5. Explicit path-count bound

Put D=d-1 and a_i=s_i-1_(i in R). Conditional on R_j=R, each L_i minus {j} is an independent uniform a_i-subset of the other D labels. A simple cycle through j corresponds to a simple path outside j between distinct rows u,v in R. A path using ell distinct outside labels has ell-1 distinct intermediate rows, none equal to u,v. Write (z)_k=z(z-1)...(z-k+1). For specified intermediate rows i_1,...,i_(ell-1), the sum of probabilities over distinct ordered outside labels is
  (D)_ell * a_u a_v / D^2 * product_h [(a_(i_h))_2/(D)_2].
This follows directly from independence of the row subsets, including the two distinct labels required in each intermediate row.

Union bounding over u<v in R and all such paths gives the explicit bound
  Pr(j on a cycle | R)
  <= sum_(u<v in R) sum_(ell=1)^min(D,n-1)
     (D)_ell a_u a_v (ell-1)! e_(ell-1)(((a_i)_2)_(i notin {u,v}))
     / [D^2 (D)_2^(ell-1)],
where e_k denotes the kth elementary symmetric polynomial, and e_0=1. The sum may of course be truncated at one. This formula is exact rational and can be computed using standard polynomial multiplication.

For d>=3, a simpler sufficient bound follows by allowing repeated intermediate rows and dropping the falling-factorial saving. If
  theta = sum_i a_i(a_i-1)/(d-2) < 1,
then
  Pr(j on a cycle | R) <= [sum_(u<v in R) a_u a_v]/[(d-1)(1-theta)].
Thus the cap holds if the right-hand side times M is at most one for every multiply representable R,S. Unlike the earlier global pair-intersection bound, this depends directly on the active rows and on path branching, and does not charge cycles elsewhere in the row-label graph. Theorem 1 removes the need to prove a conditional version with a fixed articulation-row subset.

## 6. Exact simplification for pairwise-occurrence profiles

Suppose each local shared colour occurs in at most two rows. For fixed R,S and a reference SDR f, draw an arc from row i to the other row in R incident with f(i), if such a row exists. This digraph has outdegree at most one. Every alternative SDR is obtained by flipping any subset of its directed cycles, which are pairwise vertex-disjoint. Indeed a matching symmetric difference gives an alternating cycle, necessarily one of these directed cycles relative to f. Conversely each such flip preserves a bijective matching of the chosen colours. Thus M=2^k, where k is the number of directed cycles.

Relative to the H-block partition of R at j, call an SDR cycle internal if all its rows lie in a single group. A flip of an internal cycle leaves the signature unchanged; a flip of a noninternal cycle changes the signature, since at least one colour crosses group boundaries. Different noninternal cycle flips affect disjoint colour sets, so their signatures cannot cancel one another. Every signature class therefore has the same size, namely 2^(number of internal cycles).

For k>=1, the residual of Lemma 2 is exactly zero if at least one cycle is noninternal, and exactly 2^k if all k cycles are internal. In this case Theorem 3 becomes
  2^k Pr(all k SDR cycles are internal at j | R_j=R) <= 1.
This isolates the precise cyclic obstruction left by the refined coupling: even if j belongs to several cycles in H, an ambiguity crossing two H-block groups can be cancelled with no increase of any other distinct set. For k=1 it suffices to bound the probability that the specific SDR cycle's rows all belong to one H block at j, rather than the probability of any cycle through j.

## 7. Remaining work

These constructions substantially extend the blockwise scope of the exact occupancy results and isolate more of the low-multiplicity cyclic obstruction. In particular one may now use different padded block laws without the earlier robustness hypothesis. However the signature criterion need not hold by the simple path estimate for large irregular blocks. It is not a proof of unrestricted Q10. A next target is to control the internal SDR cycles in large sparse row-label blocks, especially the pairwise case, or exploit additional couplings within a cyclic block. No verified original-solution count increment.
