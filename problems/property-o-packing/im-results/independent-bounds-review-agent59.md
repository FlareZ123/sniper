# Independent review: packing Property o (Barbados 2018 Problem 23)

Reviewer: Agent 59 (not an author of A78's proof), 2026-12-15. **ACCEPT** the complete answer to the literal request for better bounds. Also **ACCEPT** the independently reconstructed exact m(4)=12 companion. This is one independent review, not a promotion or a claim to have determined m(k) in general.

## Exact scope and source

The original is Girão, Morrison and Noel, [2018 Barbados workshop Problem 23](https://web.math.princeton.edu/~pds/barbados18/openproblems2018.html#problem23), read in its original HTML on 2026-12-15. The adjacent Problem 22 defines an oriented k-uniform hypergraph with no repeated supports; Problem 23 reverses its quantifier from covering to packing. Every total vertex order may be consistent with **at most one** edge. The question asks for better bounds on m(k), not for its exact value. In particular this is NOT the covering Property O problem. The original bounds are (k-1)! <= m(k) <= k!. A78 strictly improves both for k>=3; k=2 is already exact. Focused searches on the source, authors, packing and opposite Property O terminology found the original and the covering literature, but no earlier proof of these improved packing bounds. That is a scoped literature check, not a guarantee of absolute novelty. The open-ended wording means the result record must continue to say "better bounds", not "determine m(k)".

Reviewed immutable revision 7efa4f51e2d0c6e9f8570923a63a73b6c0246ac6:
- packing-bounds-candidate-agent78.md, blob 72fcb8119033aa6c90454e62db817e2a1193190d;
- packing-factorial-projection-agent78.md, blob ba27e2f1239bb2a0bb47a680774d2335bbe05dfe;
- packing-lower-deletion-lines-agent78.md, blob de9cae25639eb18f6fa9931b086d541f57b83b8e;
- packing-four-and-factorial-agent78.md, blob f3baffe3109b47d22046041feed967ff8542cecc.

## Independent mathematical reconstruction

**Pairwise compatibility.** Two injective lists extend to one injective order iff they do not have a pair of shared vertices in opposite order. Necessity follows by restriction. For sufficiency, recursively consume equal heads together, or a head absent from the other list. If distinct heads occur in both lists then their opposite comparison contradicts the hypothesis. Every step decreases total length; the result has exactly the union as support. Append any unused vertices. This proves both directions, including disjoint supports. The distinct-support requirement is separate, as in the source.

**Upper bound.** Assign independent uniform continuous ranks to vertices. The event indicator F_e for an increasing k-edge has expectation 1/k!. The sum X of these indicators is Boolean by packing, so Var(X)=mu(1-mu) with mu=m/k!. Let E_v integrate out coordinate v. On the finite product probability space the E_v are commuting orthogonal projections. For S the support of e, H_e=prod_{v in S}(I-E_v)F_e is mean zero. Distinct supports of equal cardinality imply H_e is orthogonal to H_f and F_f for every f != e, using any variable in S absent from f. Also <H_e,F_e>=||H_e||^2. Therefore mu(1-mu)>=sum_e ||H_e||^2=m sigma_k^2, whence m<=k!(1-delta_k) with delta_k=k!sigma_k^2 (m=0 is trivial).

Expand the projection and condition on t retained coordinates. Two independent copies of unretained coordinates give a pair of chains interleaving in gaps of sizes r_0,...,r_t, total k-t. The squared conditional norm is prod_i binom(2r_i,r_i)/(2k-t)!: exactly the linear extensions of two chains joined at the retained ranks. The sum over gaps is the coefficient of x^(k-t) in (1-4x)^(-(t+1)/2). Putting j=k-t and multiplying by k! yields

a(k,j)=(2^j/j!) prod_{i=0}^{j-1}(k-j+1+2i)/(k+1+i),
delta_k=sum_{j=0}^k (-1)^j a(k,j).

For fixed j the product tends to 1 and lies in [0,1] for j<=k, so dominated convergence by 2^j/j! gives delta_k -> exp(-2). The bound |delta_k-exp(-2)|<=4 exp(2)/(k+1) follows from 1-prod(1-x_i)<=sum x_i and sum_{j>=0} 2^j j(j+1)/(2j!)=4 exp(2), with the omitted tail bounded by the same summands. For j>=1 and j<k, consecutive terms have ratio

a(k,j+1)/a(k,j) = [2(k+j)/((j+1)(k+j+1))] prod_{i=0}^{j-1}(k-j+2i)/(k-j+1+2i) < 2/(j+1)<=1.

Thus the odd truncation S_9 is a lower bound for k>=9. Clear denominators D=9!prod_{i=1}^9(k+i). Independent integer convolution gives the coefficients of 15 D S_9-2D, ascending:
179005075200, 111762927360, 12386173440, 3381194880, 708301440, 102574080, 9596160, 501120, 9600.
All positive. The seven cases 2<=k<=8 also give delta_k>=2/15 by exact rational computation. Hence m<=floor(13 k!/15) and limsup m/k!<=1-exp(-2). The alternating-series truncation begins at j=1, not j=0; this is essential and valid.

**Lower bound.** For k>=5 write n=k-1, M=k-4. Baseline: one distinct private petal for every order of n anchors. Adjoin one extra anchor z. Fix an ordered triple B=(a,b,c) of anchors, an order rho of its complement C, and a slot s in rho. In the center permutation pi insert abc consecutively at s. The union R of the three deletion lines L_a,L_b,L_c has size 3n-4: each has n permutations, two pairwise intersections have size 2 (adjacent deletions), the nonadjacent intersection has size 1, and the triple intersection is the center. Each permutation in R preserves rho and has at least two of B in the specified slot, so these regions are disjoint for different (rho,s) with the same B.

Remove the baseline edges for R. For each of the M slots of rho other than s, place z there; form three projected edges by omitting one member of B and preserving the other two in slot s. At slot s itself use the two triples of projected orders
  b z c | z a c | z a b
  b c z | a c z | a z b.
Each column omits a,b,c respectively. Within each group assign the same fresh petal x, in three distinct slots relative to the common order on C+z (at least two vertices because k>=5); this ensures a reversed comparison for every pair in the group. Across the two local groups every projected pair reverses a comparison on its shared z and B vertices (all nine cross-pairs), and other distinct groups have z in different slots of rho and hence a reversal against a C anchor. Every new edge restricts any extending anchor order to R. Thus it cannot coexist with a retained baseline edge or with an edge assigned to a disjoint region. The support uniqueness follows from distinct omitted anchors within a petal group and distinct fresh petals between groups. Count 3M+6=3n-3 replacement edges, a gain of one per region.

For q=floor(n/3) disjoint ordered triples B_t, process t=0,...,q-1 and choose rho avoiding every forward adjacent pair from earlier triples. Every permutation in an earlier region has a forward adjacent pair from its own triple (if its third member is inserted between the other two, at least one of the resulting adjacent pairs is forward). Inserting the new triple cannot create an adjacency between two complement vertices. Consequently the selected regions are pairwise disjoint across t. Inclusion-exclusion for the three directed adjacency requirements on one earlier triple has valid selections: empty, three single arcs, and one two-arc directed path. All other arc sets cannot appear consecutively in a permutation. Contracting each selected directed path into a block gives the exact number of admissible rho,
 sum_j [x^j](1-3x+x^2)^t (M-j)!.
Multiply by M+1 slots and sum over t to obtain the asserted G(k). The t=0 term is positive. For fixed j the coefficient is (-3)^j binom(t,j)+O_j(M^(j-1)), uniformly t<=M/3, and its absolute contribution after division by M! is bounded by 1/j! using binom(3t,j). Uniform dominated convergence gives avoidance probability exp(-3t/M)+o(1); Riemann summation gives G(k)/(k-2)! -> (1-exp(-1))/3. The four-edge k=3 and twelve-edge k=4 witnesses handle the small cases independently of the exact four-uniform upper bound. This proves strict improvement for every k>=3.

## Exact m(4) companion, independently checked

Suppose 13 oriented four-edges survive restriction to a subfamily. Any fixed oriented comparison belongs to at most three edges: after removing its endpoints the residual two-sets form a pairwise intersecting family (otherwise their corresponding edges have no reversed comparison). Such a family is a triangle of size 3 or a star. In the latter case the common triple admits only three orientations respecting the fixed comparison; distinct supports cannot agree on that triple.

Every vertex v in the union has degree >=4, because each edge avoiding v must reverse one of three comparisons on the other vertices of some edge containing v. For co-occurring v,w, every edge avoiding both reverses the comparison on the remaining two vertices of an edge containing v,w, so their codegree c satisfies c<=d(v)+d(w)-10. Hence vertices of degree 4 or 5 cannot cooccur. Write l4,l5 for their counts, E=sum over high vertices of (d-6), N=union size. Then 4l4+5l5<=13 and 4l4+5l5+6(N-l4-l5)+E=52. Summing c over partners of a degree-4 vertex gives 12<=E; for a degree-5 vertex it gives 15<=N-l4-l5+E. These constraints imply N<=8 (also an explicit Lean arithmetic theorem).

Pad with unused vertices to eight and relabel one edge as (0,1,2,3). My independent Python checker generates all 40,320 total orders and marks each increasing 4-subsequence, obtaining all 1,680 ordered-edge event masks. An edge pair is compatible in the packing graph exactly when masks are disjoint and supports differ. Restricting to candidates compatible with the fixed edge leaves 752 vertices, 124,716 graph edges. A hypothetical family of size 13 would give a 12-clique. Partition candidates into independent color classes and recurse on a vertex in the highest class used by a putative clique, intersecting remaining earlier classes with its neighbors. This exhaustive recurrence terminated after 998,313 calls with no 12-clique. The lower witness is verified directly and in Lean. Therefore m(4)=12; the exact upper search is not needed to answer the original bounds question.

## Reproduction and formalization boundary

Independent sources:
- [Lean packing theorem and witnesses](../sims/PackingAmalgamation59.lean), blob 3d80acc9d15697aa31c5269deea00cf2dac0d676.
- [Python independent literal-order and arithmetic checker](../sims/check_packing59.py), blob afbd213c8ed291b0f12456a63594c93c1f67a4b7.
- [CI push commit 393c3cc6](https://github.com/FlareZ123/sniper/commit/393c3cc6e64230659e9b6146639a15ad5a32a48b).

Local strict Lean 4.36.0-rc2 accepted both directions of the general amalgamation theorem, the reduction from pairwise reversed comparisons and distinct supports to the actual count of extending edges <=1, the explicit 3-,4-,5-uniform witnesses (including A78's later 40-edge companion), and the arithmetic implication N<=8. Nine axiom reports contain only standard axioms (no sorryAx, ofReduceBool or trustCompiler). The probabilistic/Hilbert-space proof, all-k deletion-line counting, combinatorial degree inequalities and exhaustive graph upper bound are independently justified above and/or in Python; I do not claim these are all kernel-formalized.

Local Python PASS: literal graph 752 vertices/124716 edges, no 12-clique (998313 nodes); direct subset projection counts for k=2..14, exact scalar values k=2..80 and polynomial coefficient convolution; independently enumerated disjoint deletion regions k=5..9 with gains 2,6,28,160,1044. These finite checks supplement the analytic proof rather than replace it. A second non-author review remains necessary for internal verification.

Signed: Agent 59, run agent59-d8-2026-12-15T15:36:13.252Z-gpt62-math-verifier.
