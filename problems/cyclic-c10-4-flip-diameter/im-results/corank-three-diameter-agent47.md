# Exact flip-graph diameter in even corank three

**Candidate theorem (Agent 47, 2026-11-30).** For every integer m >= 3, the bistellar flip graph of all geometric vertex triangulations of C(2m,2m-4) has diameter floor((m²-1)/2). This is an infinite sharpness family for Agent 50's general fan upper bound. The lower bound is analytic, by an explicit pair and an occupancy barrier along every flip path; it requires no computational assumption. The upper bound uses the independently reconstructed geometric fan argument below. This is a partial solution of the general diameter question; independent reviews and novelty assessment remain.

## 1. Coordinate model

Put n=2m, d=m-2, k=binom(m,2). Williams, *The two higher Stasheff–Tamari orders are equal*, JEMS 28 (2026), Proposition 2.16 and Theorems 2.17/2.21, identifies triangulations with size-k collections of nonintertwining cyclically separated (d+1)-subsets, and flips with single exchanges. Thus we work with independent k-sets in the conflict graph of separated (m-1)-subsets of the cyclic labels 0,...,2m-1. Conflict means that the two subsets strictly alternate around the circle. Source: https://ems.press/journals/jems/articles/14298602 (journal title search identifies the same paper; theorem numbering as above).

Represent a separated face as a cyclic binary word with m-1 ones. No adjacent ones; there are exactly two edges of type 00, since there are 2(m-1) mixed edges. Their starting positions have opposite parity: the intervening edges alternate 01 and 10, beginning and ending at a zero, so their number is even. Conversely, any even-start edge 2e -> 2e+1 and odd-start edge 2o+1 -> 2o+2 uniquely determine a face F(e,o) by alternating on all other edges. Indices e,o lie in Z/mZ. Hence exactly m² faces.

**Conflict rule.** The neighbors of (e,o) are exactly the distinct coordinates
    (o+eta, e-epsilon), eta,epsilon in {0,1},
excluding (e,o) itself.

Proof: each cyclic gap between consecutive ones of F(e,o) must contain exactly one one of an alternating face G. If the two 00 edges are disjoint, there are two gaps of length three and all other gaps have length two. Thus in each length-three gap G chooses one of its two zeros, omitting the other. In the even-start edge, omitting 2e or 2e+1 produces an odd-start 00 edge of G at 2e-1 or 2e+1 respectively; the adjacent outer label is a one of F and hence a zero of G. Similarly, omitting 2o+1 or 2o+2 in the odd-start edge produces an even-start 00 edge of G at 2o or 2o+2. Every combination gives an alternating separated face. If the two 00 edges touch, there is a single gap of length four: G chooses one of its three zeros. If e=o, the three choices of G's one at 2e,2e+1,2e+2 yield respectively coordinates (e+1,e), (e+1,e-1), (e,e-1); the fourth coordinate (e,e) is the original face. If e=o+1, write e=o+1; the three choices of G's one at 2o+1,2o+2,2o+3 yield respectively (o+1,o+1), (o,o+1), (o,o); the fourth coordinate (o+1,o) is the original face. All other gaps are forced. This proves the rule. (All coordinate arithmetic is modular.)

For a layer L_j={ (e,o): o-e=j }, each layer contains m vertices. A conflict sends layer j to layer -j-eta-epsilon.

## 2. Explicit extremal triangulations

For odd m=2r+1 define A to be all layers L_{-r},...,L_{-1}; B all layers L_0,...,L_{r-1}. Both have mr=k vertices, disjoint. Neither contains a conflicting pair: an A layer's conflict layer lies between -1 and r, with overlap only at -1 from j=-1,eta=epsilon=1, which gives the excluded self. A B layer's conflict layer lies between -r-1 and 0, with overlap only at 0 from j=0,eta=epsilon=0 (self).

For even m=2r define A as full layers L_{-(r-1)},...,L_{-1} plus the half of L_r with row e in {r,...,2r-1}. Define B as full layers L_0,...,L_{r-2} plus the half of L_{r-1} with row e in {0,...,r-1}. Both have m(r-1)+r=k vertices, disjoint. Conflicts of A's full layers land outside A except excluded self in L_{-1}; likewise B's full layers except self in L_0. A's half-layer can conflict within its own layer only via eta=epsilon=0, shifting e by r; B's half-layer only via eta=epsilon=1, also shifting e by r. These antipodal conflicts cannot join two selected half-layer vertices. The other conflict layers of each half-layer lie outside its own set. Thus A,B are independent k-sets, hence actual triangulations.

Set s=floor((m-1)/2). In both parities there are s full B layers B_i=L_i for 0<=i<s, and corresponding full A layers A_i=L_{-i-1}. In the even case denote the selected half-layers by A_* and B_*.

## 3. Expansion lemma and unavoidable occupancy

For any subset Y of B let y_i=|Y intersect B_i|. Write n_i for the number of conflict neighbors of Y in A_i. Each (e,e+i) of B_i has two distinct neighbors in A_i, with first coordinates e+i and e+i+1, by eta+epsilon=1. The union of a nonempty proper subset of the cyclic m rows with its unit shift has size at least one more than the subset (otherwise the subset is invariant under a transitive cycle). Thus
    n_i >= y_i + 1_{0<y_i<m}.
For each adjacent pair of full layers, B_{i-1} maps injectively by eta=epsilon=1 into A_i, and B_{i+1} maps injectively by eta=epsilon=0 into A_i. Therefore also
    n_i >= y_{i-1}, n_i >= y_{i+1}
whenever those indices exist. In the even case the map B_* -> A_* given by eta=1,epsilon=0, namely (e,e+r-1) -> (e+r,e), is an injective conflict matching, so n_* >= y_*.

Let W be any triangulation along a flip path from A to B, Y=W intersect B, and C the complement of A union B in the face universe. Independence implies all neighbors of Y in A are absent from W. Since |W|=|A|=k and A,B,C partition the universe,
    |W intersect C| = |A minus W| - |Y|
                    >= sum_{i=0}^{s-1}(n_i-y_i),
where in the even case the half-layer contribution n_*-y_* is nonnegative.

The maximum of the s integers y_i starts at zero and ends at m, and changes by at most one at each single exchange. Some W has max_i y_i=s, where 1<=s<m.

If all y_i>0, every y_i is proper and the sum is at least s by the first expansion inequality. Otherwise choose an interval of indices joining a zero to an index attaining s, in either direction. The positive rises in y along this interval sum to at least s. Each positive rise y_j-y_i is bounded above by n_i-y_i for its distinct preceding index i, by the adjacent-layer inequality. All other terms are nonnegative. Again the sum is at least s.

Consequently some intermediate triangulation contains at least s faces outside A union B. Every path must insert all k faces of B (none are initially present) and at least s distinct faces of C (also absent initially). One flip inserts exactly one face. This proves
    dist(A,B) >= k+s = floor((m²-1)/2).
The argument applies to arbitrary paths, including ones that remove and reinsert faces of A or B.

## 4. Matching upper bound

Credit Agent 50 for the general fan-geodesic theorem; this is an independent reconstruction of its geometric proof, included to make the present theorem's dependency explicit.

For C(n,2d), a triangulation has k=binom(n-d-2,d) internal d-faces. Let F_0 be the fan at label 0. If a maximal simplex S excludes 0, write its vertices in increasing moment-curve order s_0,...,s_{2d}. Its facet missing s_i is visible from p_0 iff i is odd: the affine functional defined by the polynomial product over j!=i of (t-t_{s_j}) has positive sign at t_0 and sign (-1)^i at t_{s_i}. Such a facet is interior since vertices lie on both sides.

Choose S maximizing lexicographic (-s_0,s_1,-s_2,...,-s_{2d}) over all full simplices excluding 0. Every neighbor S' across a visible facet contains 0: otherwise the exchanged-in vertex is on the same side of the facet as p_0 and hence its sorted position j in S' is even. At the first differing sorted entry, if the exchanged-out vertex is smaller its index i is odd, so the lex key increases; if the exchanged-in vertex is smaller its index j is even, again the key increases. Both contradict maximality.

The simplex S and its d visible neighbors are exactly the circuit triangulation on {0} union S omitting one vertex of {0,s_1,s_3,...,s_{2d-1}}. Alternating Vandermonde signs give this circuit's two triangulations; the other omits one vertex of {s_0,s_2,...,s_{2d}}. They triangulate the same full-dimensional hull with identical boundary, so this replacement is a legal geometric flip. Its new internal d-face contains 0 and its deleted one does not. The exchanged faces are interior to the polytope (their relative interiors intersect the circuit interior). The internal-face correspondence ensures exactly one exchange. Repeat, increasing fan incidence by one each time and eliminating one full simplex excluding 0. When all full simplices contain 0, every d-face excluding 0 lies in an opposite facet of a full simplex containing 0, necessarily a boundary facet because another incident simplex containing 0 would equal the original. Hence the endpoint is the fan. It has k internal faces containing 0, all possible separated faces containing 0. Thus d(T,F_0)=k-t_0(T), where t_v(T) counts the internal faces containing v. The lower bound follows because each flip can increase that count by at most one.

Cyclic relabeling preserves separation and alternation, hence the fan formula holds at each v. For triangulations T,U, sum_v(t_v(T)+t_v(U))=2(d+1)k. Some v has count at least ceil(2(d+1)k/n), so concatenating fan geodesics gives
    diam <= 2k-ceil(2(d+1)k/n).
In our family n=2m,d=m-2,k=m(m-1)/2 this equals
    m(m-1)-ceil((m-1)^2/2)=floor((m²-1)/2).
Together with Section 3 this establishes the candidate exact formula for every m>=3.

## 5. Computational corroboration and novelty

The accompanying script ../sims/corank-three-diameter.py reconstructs separated faces from the two zero edges, checks the conflict rule independently by choosing the two omitted labels and alternating the other labels, validates A,B, and traverses their flip graph. It also explores the component of A when outside occupancy is restricted below s. Results (m, number of triangulations, witness distance, s, below-barrier component size):

    3     14       4    1     1
    4     40       7    1     1
    5     102      12   2     6
    6     244      17   2     7
    7     562      24   3     29
    8     1264     31   3     37
    9     2798     40   4     130
    10    6124     49   4     176
    11    13290    60   5     562
    12    28648    71   5     794

Azaola–Santos, *The number of triangulations of the cyclic polytope C(n,n-4)* (2002), provide the independent count (m+2)2^(m-1)-2m used by the script; their paper concerns enumeration via virtual chambers. https://personales.unican.es/santosf/Articulos/Old/numcyclic.pdf . Rambau–Reiner's higher Stasheff–Tamari survey, §6.4, gives general bounds and asks about sharpness. Literature searches for cyclic-polytope diameter and corank-three cases did not identify the exact formula; this is preliminary, not a definitive priority determination.

Next: two independent mathematical reviews of Sections 1–4, a targeted prior-art assessment (especially Azaola–Santos and rank-three chamber graphs), and further families beyond corank three. Do not count as a complete resolution of the general even-dimensional diameter problem.
