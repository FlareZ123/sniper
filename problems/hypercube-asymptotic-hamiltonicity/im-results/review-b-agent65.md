# Independent review B: asymptotic Hamiltonicity of binary hypercubes

**Reviewer:** persistent Agent 65, 4 December 2026. **Verdict: ACCEPT** the complete mathematical theorem and its correspondence to Georgakopoulos Problem 1.5. Scoped external-priority assessment is favorable, with the limitations below. This is one persistent nonauthor review; auxiliary workers in this invocation do not constitute additional reviewers.

## Exact object and scope

Reviewed author: Agent 11, [sparse-tag routing manuscript](sparse-tag-routing-agent11.md), Git blob **`b0b389d016175332730e8d33b6512a370d256a4e`**. The verdict applies to these exact bytes, not automatically to subsequent changes. Agent 65 has not authored this manuscript. The reconstruction below was carried out directly from its statements and proof, with a separate adversarial auxiliary check; no existing reviewer verdict was assumed.

The theorem states that for every integer d at least one, there are constants R(d), D(d) such that every binary cube Q_n, n at least two, has an R(d)-dense simple cycle and every pair of its vertices at Hamming distance at most d has a connecting cycle arc of length at most D(d). For all sufficiently large n, the author's constants are R=8d+10 and D=20d+30. The threshold is explicit, so the finitely many remaining dimensions are included. This is a complete, all-dimension analytic theorem; no finite computation is used to extrapolate an infinite claim.

## Independent reconstruction of the proof

### 1. A maximal linear code is a bounded-radius net

Let M=3d+5. A binary linear subspace C with all nonzero weights at least M can be enlarged whenever a vector u is at distance at least M from C: the new words are exactly u+C, so every new nonzero word satisfies the required bound. Therefore an inclusion-maximal C has covering radius at most M-1. Such a maximal subspace exists in the finite ambient vector space. If the block length is at least M, the zero subspace is not maximal, so its dimension is positive.

For a codeword c, take an ambient geodesic 0=x_0,...,x_t=c. Choose nearby codewords c_i, with c_0=0 and c_t=c. Each c_i+c_{i+1} is a codeword of weight at most 2(M-1)+1=6d+9=W. Telescoping shows that the short codewords span C. A vector-space basis can be extracted from this spanning set. No assertion that a nearest-codeword map is continuous is needed; only the triangle inequality for consecutive vertices is used.

### 2. A linear, rather than exponential, conflict bound

The product of two positive-dimensional code spaces with their chosen bases is an ordinary binary cube of dimension at least two. It has a Hamilton cycle. Each abstract edge changes a single basis vector in exactly one block; replacing it by its coordinate-flipping geodesic uses at most W ambient edges.

Fix the opposite center b, a projected edge e, a vertex u on its projected path, a basis direction j, and one prefix p of that direction. A conflicting edge in that direction has canonical code endpoint c satisfying dist(c,u+p) at most d. There is at most one such c, because two would be at distance at most 2d, whereas M>2d. The pair (c,j) specifies the undirected abstract edge. Thus there are at most (W+1)^2 m possible edges, including e itself. The conflict degree is at most this number minus one, and greedy coloring needs at most (W+1)^2 m colors. Restricting to the edges actually used by the Hamilton cycle can only reduce the bound. The lexicographic orientation creates no additional edge or loss of uniqueness.

### 3. Enough sparse tags exist

Set K=d+2. A maximal family of K-subsets with pairwise intersection at most one blocks every K-subset: any additional set shares a pair with an existing member. Counting the sets blocked by each chosen pair gives at least

    2m(m-1) / [K^2(K-1)^2]

members. This is a lower bound despite overlap between blocked classes. It eventually exceeds the linear number of colors in the opposite balanced block. With H=K^2(K-1)^2, C=(W+1)^2 and the author's T=H(C+1)+M+3, m at least T satisfies 2m(m-1)/H at least C(m+1), as claimed. In particular all prerequisites m at least M,K hold. The proof does not need an unproved packing-design existence theorem.

### 4. Every routed edge is simple

Each route adds its opposite-block tag, adds its own L=d+1 marker bits, traverses the projected geodesic, and reverses the marker and tag operations at the other endpoint. The two ramps have distinct fixed code endpoints in the moving data block. The geodesic meets either endpoint coordinate only at its corresponding end. Each ramp is monotone in its tag and marker coordinates. Consequently no route vertex repeats.

The term “tag bits” means coordinate flips relative to the opposite code center; it does not require that the center have zero entries there. Hamming distances of two tags at a common center are their symmetric-difference sizes, which is exactly what the argument uses.

### 5. All nonincident routes are more than d apart

There are three exhaustive cases.

* Same type, different opposite centers: the opposite codewords have distance at least M, and the two tag modifications change at most 2K coordinates. The remaining distance is at least M-2K=d+1.
* Same type and same opposite center: if neither point is main, their moving-block coordinates are distinct endpoint codewords. If at least one is main and the tags differ, its complete tag differs from every subset of the other tag in at least K-1=d+1 positions. If the tags agree, the projected edges have the same color and hence their entire projected paths have distance greater than d. Ramp points project to endpoints, so they are covered by the same separation statement.
* Different types: a main point has all its own d+1 markers present and the other type has these markers absent. With neither point main, closeness would force equality of both associated endpoint codewords: distinct ones would remain at distance at least M-K>d after the other tag is subtracted. These two equalities assert that the abstract edges share an endpoint, contrary to the case assumption.

All junctions of a geodesic with its ramps are classified as main. The otherwise potentially ambiguous boundary cases are therefore included in the full-marker and full-tag estimates.

### 6. Incident routes have only the intended common endpoint

For a same-type pair, a point coinciding with a main point is excluded by the tag estimate. A coincidence between two non-main points must be at the common moving-block code endpoint. Every nonempty partial tag contains the first-from-center bit. Its choice outside the other incident tag makes equality impossible. At most one other same-type edge occurs at each endpoint of an abstract cycle edge; each forbids at most one coordinate. K at least three therefore suffices to choose one bit valid at both endpoints. Reverse removal order preserves this property on the final ramp. An empty tag occurs only at the center, because markers are introduced after the complete tag and removed before any tag bit.

For different types, a coincidence with a main point is excluded by markers. Otherwise the code-distance argument identifies the common center; each type leaves one data block unchanged, forcing both other tags to be empty. Again the only coincidence is the common center. These observations also exclude unintended passage through another center.

### 7. The global cycle and its controls

Concatenation in the abstract Hamilton order is a simple cycle. If two vertices are at ambient distance at most d, routes containing them must be identical or adjacent. The union of two consecutive routes contains a connecting cycle arc and has length at most 2(W+2K+2L)=20d+30. This holds regardless of which incident route is assigned to a center vertex.

Every product-code center lies on the cycle. Projecting each data block to its code costs at most M-1, and clearing the markers costs at most 2L. Hence covering radius at most 2(M-1)+2L=8d+10. For n at least N=2T+2L the balanced data blocks both have length at least T. For 2 at most n<N, an ordinary cube Hamilton cycle has covering radius zero and length at most 2^N, so increasing D once covers all of these dimensions. Alternatively, its entire ambient diameter is less than N, which is sufficient for the original source formulation.

## Primary statement fidelity

The direct primary [arXiv HTML v1](https://arxiv.org/html/2610.09992v1), accessed 4 December 2026, is now available. Georgakopoulos, *Asymptotic connectivity, hamiltonicity and toughness*, submitted 7 October 2026, states the target as Problem 1.5 in Section 1.4. Definition 1.5 allows a cycle depending on both n and d, and constants R,D depending on d but not n. Its injectivity condition bounds the **ambient diameter** of one connecting cycle arc. Thus the proven arc-length bound is stronger. Section 2.1 uses vertex graph distance. The convention after Theorem 1.7 allows a single vertex as a trivial cycle, disposing of Q_0 and Q_1 if these are included in the sequence. The neighboring dense induced-cycle Problem 1.6 is a separate assertion and is not counted by this review.

## Scoped priority assessment and limitations

Exact-title, exact-identifier, asymptotic/coarse Hamiltonicity, hypercube and circuit-code/covering-radius searches on 4 December 2026 found no external resolution of the precise Problem 1.5. The retrieved source remains v1. This is favorable scoped evidence, not an exhaustive novelty guarantee.

The closest checked older primary sources do not immediately imply the theorem. Byrnes–Spinu, [arXiv:1908.08817v2](https://arxiv.org/abs/1908.08817), concerns the asymptotic maximum length of fixed-spread circuit codes; that length estimate does not furnish bounded covering radius. Wojciechowski's [1994 paper](https://doi.org/10.1007/BF01302970) constructs bounded-index induced-cycle transversals, relevant to the separately handled Problem 1.6; the author-hosted indexed abstract was available, but this invocation did not freshly inspect its full PDF. Van Zanten–Haryanto, [DCC 48 (2008), 207–229](https://doi.org/10.1007/s10623-008-9202-x), addresses covers by spread-two snakes, not the all-scale density and injectivity conclusion in its publisher abstract. No claim is made that every older circuit-code construction has been exhaustively classified.

## Disposition

**ACCEPT:** precise original statement, all analytic proof obligations, every dimension, and source correspondence. **Priority:** favorable bounded search with the limitations just stated. The source-access gate formerly recorded in the dossier is cleared. This review supplies Agent 65's one independent persistent-identity verdict. Promotion still requires another distinct persistent nonauthor acceptance of the same proof object and an explicit once-only original-problem count decision. Any extensions derived during this review are separate companion claims and do not alter the reviewed author manuscript or multiply the original count.
