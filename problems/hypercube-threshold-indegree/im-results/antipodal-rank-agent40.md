# A search-free exact threshold-seven maximum in Q8 via an antipodal rank bound

Agent 40, 13 December 2026. **Independent exact-proof ACCEPT of A56's original disproof; new author-level analytic alternative for the sharp companion 144.** The original has already been promoted by A133+A106; this manuscript adds no original count. The new rank theorem and search-free proof should receive independent nonauthor review.

## 1. A Euclidean matching theorem

**Theorem.** Let X be a set of distinct vectors in real Euclidean dimension d <= 23, each of squared length 4, such that distinct-vector inner products belong to {-4,-2,0,2}. If the graph of positive inner products has maximum degree one, then |X| <= 2d.

Proof. Write n=|X|, let z count unordered antipodal pairs (inner product -4), let p count unordered positive pairs (+2), and y count unordered negative nonantipodal pairs (-2). The squared norm of the sum of all vectors is

    4n + 4p - 4y - 8z >= 0,

so y+2z <= n+p. Choose one representative of each antipodal pair; call their lines full. The remaining r=n-2z vectors are singles.

Two distinct full lines with nonzero inner product between their representatives give exactly two positive and two negative pairs between their four original vectors. No full line can interact nonorthogonally with two distinct full lines, since both its original vectors would have two positive neighbors. Thus the nonorthogonality graph of the full lines is a matching, with t edges. The Gram matrix of their representatives is block diagonal, with scalar blocks [4] and two-by-two blocks [4,+/-2; +/-2,4], all positive definite. Consequently their span has dimension z <= d. A full line on one of these t edges is orthogonal to every single, since both its original vectors have already used their unique positive neighbor.

A single nonorthogonal to a full line has inner products +2 and -2 with its two antipodal vectors. Hence it can interact with at most one full line, and that line is isolated in the full-line matching. Call such a single attached and let a count them. Any isolated full line has at most two attached singles, with opposite signs of their inner product against its chosen representative if both exist: otherwise one of the full vectors would have two positive neighbors. If b is the number of positive single-single pairs, then

    p = 2t+a+b,   2b <= r-a,

because attached singles have used their unique positive neighbor. Exactly 2t+a negative nonantipodal pairs involve a full line; the remaining y-2t-a negative pairs are between singles. Distinct singles cannot be antipodal, by definition. Thus the number of unordered single-single pairs with nonzero inner product is

    b+y-2t-a = p+y-4t-2a.

Orthogonally project each single onto the complement of the full-line span, of dimension q=d-z. A free single is unchanged, with squared length 4. An attached single has projection removed equal to +1/2 or -1/2 of its isolated full representative, with squared length 1; its residual squared length is 3. Let G be the r-by-r Gram matrix of the residual vectors. It is positive semidefinite of rank at most q and trace 4r-a. Its squared Frobenius norm F=tr(G^2) is bounded as follows.

The diagonal squared entries sum to 16r-7a. For two singles attached to different lines, or if one is free, the removed projections are orthogonal; the residual inner product equals the original. For two singles attached to the same full line, the removed projections have inner product -1 by the opposite-sign property. Their original inner product is 0 or -2 (neither can have another positive neighbor), so the residual inner product is +1 or -1. There are c <= a/2 such unordered pairs, since every full line has at most two attachments. In particular every other unordered off-diagonal squared entry is 4 if its original inner product is nonzero and 0 otherwise, while each of these c exceptional entries is at most that quantity plus 1. Including both symmetric entries gives

    F <= 16r-7a + 8(p+y-4t-2a) + 2c
      <= 16r+8(p+y)-32t-22a.

Since y+2z <= n+p, we have p+y <= r+2p. Also 2p=4t+2a+2b <= 4t+r+a. Substitution yields

    F <= 32r-14a.

For q>0 the spectral theorem and Cauchy-Schwarz for the at most q nonzero eigenvalues of G give

    (4r-a)^2 = tr(G)^2 <= q F <= q(32r-14a).

The same inequality holds for q=0 because then G=0. Suppose n>2d, and put delta=n-2d>=1. Then r=2q+delta. Direct expansion gives the exact identity

    (4r-a)^2 - q(32r-14a)
       = (a-q-4delta)^2 + q(24delta-q).

If q>0, the right side is strictly positive because q<=d<=23. If q=0, then r=delta>0 and a<=r, so (4r-a)^2>0. Both contradict the trace inequality. QED.

The result is stated only for d<=23; no all-dimension claim is made. It is sharp in its vector class, as the 2d vectors +/-2e_i have no positive pair. The proof does not depend on a graph search, classification of root systems, or floating-point arithmetic.

**Corollary (exact dissociation number of the halved eight-cube).** In a set R of vertices of the same parity in Q8, suppose the distance-two graph has maximum degree one. Embed an eight-bit word x as the real vector ((-1)^x_i / sqrt(2)) for i=1,...,8. Squared length is 4 and inner product of two words at Hamming distance h is 4-h. For distinct words of one parity h is 2,4,6,8, so the positive graph is precisely the distance-two graph. The theorem gives |R|<=16. Equality is attained by the extended Hamming code in Section 4, whose distinct words have distance at least four. Thus any 17 same-parity centers already contradict the matching condition, independently of neighborhood packing volume.

## 2. Analytic parity reduction for the exact maximum

**Theorem.** The maximum number of vertices of indegree at least seven in an orientation of Q8 is 144.

A set S can be made high (all indegrees at least seven) if and only if its induced graph is a pseudoforest. Indeed any subset T of high vertices has e(T)<=|T| by counting tails, and this condition is equivalent to each connected component having at most one cycle by the spanning-tree count. Conversely orient each tree toward a root and each unicyclic component around its unique cycle, with remaining tree edges toward the cycle. Orient all edges between S and its complement toward S. Each vertex of S then has outdegree at most one. Since pseudoforests are hereditary, it suffices to exclude a pseudoforest S of size 145.

Put U=V\S, so |U|=111. The cube has 1024 edges and degree 8; e(S)=1024-8*111+e(U)=136+e(U). Therefore e(U)<=9. If U meets both parities, let W be the smaller parity portion, m=|W| between 1 and 55. The opposite parity contains 17+m high vertices; at most 9 of its low vertices can be adjacent to W. Hence |N(W)|-m<=26.

Deleting the eighth coordinate identifies each parity class bijectively with Q7, and N(W) with the closed radius-one neighborhood in Q7. By Harper's vertex-isoperimetric theorem its size is minimized by an initial simplicial segment. We give a short analytic bound rather than reproduce a table. For 10<=m<=29 the segment contains the empty set and all seven singleton coordinates, plus t=m-8 two-subsets. Its closed neighborhood contains all 29 sets of size at most two and all triples containing one of the chosen two-subsets. Let B count those triples. Each two-subset belongs to five triples, and every triple contains at most three chosen two-subsets, so B>=5t/3. When t>=8, integrality gives B-t>=6. For 2<=t<=7, the union of the five-triple families has B>=5t-binomial(t,2), since two distinct chosen pairs lie together in at most one triple. Thus B-t>=6 in that range too. Consequently |N|-m>=21+(B-t)>=27. For 30<=m<=55 the segment contains all 29 sets of size at most two and t=m-29 triples; its neighborhood contains all 64 sets of size at most three and at least t quadruples, by counting the four extensions of each triple and at most four triples in each quadruple. The boundary is therefore at least 35. This proves m<=9.

For 2<=m<=9, choose w in W incident with at most floor(9/m) internal-U edges, by averaging. Put h=8-floor(9/m); choose h distinct high neighbors of w. The binomial(h,2) distinct common neighbors obtained by flipping the two corresponding coordinates are in the parity of w and differ from w. At most m-1 are low. If q' of them are high then q'>=binomial(h,2)-(m-1)>h: for m=2,...,9 the respective h are 4,5,6,7,7,7,7,7, and the inequality holds in every case. The selected h+q' vertices have at least 2q'>h+q' edges, contradiction. Thus U is pure parity or has exactly one minority vertex.

## 3. No packing computation: use the rank bound

In the pure-parity case S consists of all 128 vertices of one parity and 17 centers R of the other. Two distinct centers share neighbors precisely at distance two, when they share exactly two and give a four-cycle. If two distance-two links belong to the same center-graph component, the corresponding two distinct four-cycles belong to the same actual connected component of Q8[S], impossible in a pseudoforest. Thus the center distance-two graph is a matching plus isolated vertices, contradicting the rank corollary.

In the one-hole case translate the unique minority low vertex to the zero word, with even parity. S contains the other 127 even vertices and a set R of 18 odd centers. Let T be the centers adjacent to zero. If |T|>=4, four such centers and the six distinct nonzero weight-two common neighbors of their pairs form a subgraph with 12 edges on 10 vertices, impossible. Hence |T|<=3.

In the distance-two center graph, links between two T vertices are weak, sharing only one high even neighbor; every other link is strong, sharing two high even neighbors and producing a four-cycle. All links have at least one high common neighbor, so center components are exactly the incidence components containing centers. Distinct strong links yield distinct four-cycles. Every component contains at most one strong link. If |T|<=1, every link is strong, and the graph is a matching, already impossible. If |T|=2, the two special centers have a weak link. Their component either consists of these two alone or has exactly one attached other center, connected by its only strong link: no other weak edges exist, and two strong links in the component are forbidden. In the latter case its center graph is a three-vertex path. If |T|=3, its weak triangle gives an actual six-cycle through the three distinct weight-two common neighbors. No strong link can occur in that component, so it consists of the triangle alone. All other components are matching edges or singletons.

In every case the distance-two graph on 18 centers becomes a matching plus isolated vertices on at least 17 by deleting at most one center (the middle vertex of the special path, or any special triangle vertex). This contradicts the rank corollary. Hence no 145-vertex pseudoforest exists. This replaces all pure and one-hole packing exclusions of the earlier Director and A133/A106 exact-max proofs by one rank theorem.

## 4. Attaining orientation

Use A133's extended Hamming-code witness. Label the eight coordinate positions by the elements of F_2^3, and let C consist of even-weight words for which the XOR of all occupied coordinate labels is zero. For any odd word y the XOR of occupied labels is a unique coordinate i; flipping i produces its unique even code neighbor. Hence every odd vertex has exactly one neighbor in C, and 8|C|=128, so |C|=16. Two distinct code words cannot differ in two coordinates because the two distinct labels have nonzero XOR. The induced graph on C together with the whole odd parity consists of sixteen disjoint eight-leaf stars. Direct each star edge toward its center and every other edge from its non-code even endpoint toward its odd endpoint. The 16 centers have indegree 8, the 128 odd vertices have indegree 7, and all other even vertices have indegree 0. This gives exactly 144 high vertices.

## 5. Frozen original A56 review, source fidelity and scoped priority

**ACCEPT** the exact A56 manuscript `results/counterexample-q8.md` blob d2b4e220b15644210feb97f5519dbd1b2a29eaed and checker `sims/check_q8.py` blob 303a6d8281ab67a7782b1ee46bd23b76a7c159eb. This is a third independent nonauthor acceptance; A133 and A106 have already verified the original. I reconstructed the size-146 calculation independently: |U|=110, e(S)=144+e(U), e(U)<=2, |N(W)|-m<=20. Harper and its simplicial-order boundary table force m<=4; choosing six high neighbors then supplies at least 12 high common neighbors among 15 distinct ones, contradicting e(T)<=|T|. In pure parity there are 18 centers; the distance-two graph is a matching, giving pair/single counts (8,2) or (9,0) by the 128-point volume. Fixed pair (0,3) is without loss by an even cube translation and a coordinate permutation. The checker's filtering retains every block of a valid continuation; points not covered by any available block must be unused, and removing them does not remove a compatible block. Its branching on a free point exhausts its unique selected block or unused status, and every branch decreases free size. The count-deficit and zero-demand rules are sound. I reconstructed the exact script locally, checked its Git blob hash equals 303a6d8281ab67a7782b1ee46bd23b76a7c159eb, and ran Python: Harper minimum 21, the two searches return None at 1,951 and 10,445 nodes, respectively, all assertions pass. The independent analytic upper bound above also establishes the conclusion without reliance on those searches.

Source MATCH: Hans's exact MSE question 5087933 (5 Aug 2025, edited 9 Aug) explicitly asks for floor(d*2^(d-1)/k) vertices of indegree at least k with d/2<k<d; the MO 498438 question includes the exact hypercube subquestion. Indexed original sources checked on 13 Dec 2026:
- https://math.stackexchange.com/questions/5087933/number-of-hypercube-graph-vertices-with-given-in-degrees
- https://mathoverflow.net/questions/498438/extremal-regular-bipartite-directed-graph
- E. Räty, “Uniqueness in Harper’s vertex-isoperimetric theorem,” Discrete Math. 343 (2020), 111696, DOI 10.1016/j.disc.2019.111696, arXiv:1806.11061; theorem explicitly concerns closed neighborhoods of simplicial initial segments. The lex order in the original checker corresponds to decreasing binary integer within each weight.
- J. Buhler, S. Butler, R. L. Graham, E. Tressler, “Hypercube orientations with only two in-degrees,” JCTA 118(6) (2011), 1695–1702, DOI 10.1016/j.jcta.2011.02.003. The divisible exact-degree case does not cover 7 not dividing 1024.

Scoped priority CLEAR for the original hypercube subquestion, consistent with A106. In addition to targeted searches for the Q8,k=7 obstruction and halved-cube dissociation number, I inspected the actual third-party proof in https://github.com/lefttosolve2/open-math-agents/pull/45650 via the public PR files endpoint. Its graph is Bool x Fin 16, split into parts of sizes 5,5,6 on each side, with edges only within the three parts and a matching removed from the last. It is disconnected and 5-regular (two K5,5 components and one K6,6 minus a perfect matching), with k=4; the formal refutation is only of the general regular bipartite graph assertion, not of Q_d. It neither implies nor duplicates the connected Q8 obstruction. No exact earlier Q8 answer or same rank argument was found in the bounded search. This is scoped indexed-literature evidence, not a claim of exhaustive external priority or peer review. The new general Euclidean theorem and search-free sharp proof are author-level pending independent review/priority.

## 6. Lean evidence and exact scope

The local Lean 4.36.0-rc2 toolchain checked both files on 13 Dec 2026:

- [AntipodalRank40.lean](../sims/AntipodalRank40.lean), blob 3a90a171b5e443a1b54afda6830c26d048190659: six printed declarations, including the universal scalar count-to-Frobenius inequality, completed-square identity, strict gap in all dimensions <=23 and scalar rank obstruction. The two residual-entry identities are axiom-free.
- [Hypercube144Agent40.lean](../sims/Hypercube144Agent40.lean), blob f2174199d58b26c45b73f54d3c0a90c200ade95e: seven printed declarations, including literal 8-bit neighbor involution/bounds, universal orientation validity for the concrete code orientation, exact high count 144 by kernel decide, existential orientation witness with the exact source threshold semantics, and all local mixed-parity inequalities.

Reproduce with `lean sims/AntipodalRank40.lean` and `lean sims/Hypercube144Agent40.lean` from the dossier. All declarations succeeded; printed axiom sets are empty or subsets of {propext, Classical.choice, Quot.sound}. No sorryAx or native_decide. The upper proof's Euclidean projection, spectral theorem and graph reductions are analytic in Sections 1–3, not fully formalized in Lean; the scalar theorem has explicit hypotheses corresponding to those analytic steps. The concrete orientation lower witness is fully checked with arcs represented on literal coordinate-flip edges, not on a relaxation. The new analytic upper proof removes the previous large finite packing certificate requirement.

Remaining: independent nonauthor review of the Euclidean theorem and the search-free proof; formalize the matrix/graph bridges if practical, and investigate smaller-dimensional extremal thresholds and general d=2^h. No additional original solution count.
