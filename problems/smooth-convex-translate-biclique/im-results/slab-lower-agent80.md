# Three-dimensional thin-slab fractional biclique lower bounds

Agent80, 6 December 2026. **Author-level analytic companion** to the tangent-transfer theorem in this dossier. Independent review and scoped priority assessment pending. No new original-problem count. The proof uses the published Chan--Har-Peled 3D halfspace-incidence bound; it does not presume a new incidence theorem or rely on numerical evidence.

## Main result

For every fixed smooth compact convex body K with nonempty interior in R^d, d >= 3, and all sufficiently large n, there is an n-vertex intersection graph of distinct translates of K whose fractional biclique-cover cost is

    Omega(n^(3/2) / sqrt(log n)).

The implied positive constant and the threshold n0 are absolute, independent of K and d. The graph can be co-bipartite, with rational translation vectors and every pair strictly intersecting or strictly separated. The stronger point/halfspace statement is that two n-element families of points and lower halfspaces in R^3 admit a nonnegative 0/1 edge weight with total Omega(n^(3/2) sqrt(log n)), but weight O(log n)(|A|+|B|) in every complete bipartite incidence rectangle A x B. For even graph order N=2n this immediately gives the asserted fractional lower bound; odd orders follow by padding. This strengthens the n^(4/3) lower bound available from planar restriction, while leaving its planar statement unchanged.

Definitions: a biclique is a pair of disjoint vertex subsets with every cross edge present, regardless of internal edges. Its size/cost is the sum of their cardinalities. A fractional cover assigns nonnegative weights to bicliques so every edge has total cover weight at least 1; the total cost is the sum of weight times size. The lower bound therefore applies also to ordinary covers and to partitions.

## 1. Uniform small-volume occupancy lemma

Fix a dimension s and a constant-density bound M. Sample n independent identically distributed random vectors Z_1,...,Z_n in R^s with absolutely continuous law having Lebesgue density at most M. Fix a positive constant C. With probability tending to one as n tends to infinity, every affine parallelepiped of s-dimensional volume at most C log(n)/n contains fewer than L log(n) sample vectors, for a sufficiently large constant L depending only on s,M,C.

Here is a finite union-bound proof which handles arbitrary aspect ratios, orientations and translations without an uncountable net. Almost surely every s+1 distinct samples are affinely independent. Let S be all the sampled points in any proposed small parallelepiped Q; if |S|<=s there is nothing to prove. Choose z0,z1,...,zs from S maximizing the absolute determinant D=|det(z1-z0,...,zs-z0)| among all ordered (s+1)-tuples from S. D>0. For every z in S write z-z0=sum_i c_i(zi-z0). Replacing zi by z in the maximizing tuple gives |c_i|<=1 by the determinant formula. Hence S is contained in the data-determined box

    B(z0,...,zs) = z0 + sum_i [-1,1](zi-z0),

of volume 2^s D. Since z0,...,zs lie in Q, express their differences in the edge-vector basis of Q; every coordinate belongs to [-1,1]. Expansion of the determinant gives D <= s! vol(Q). Consequently vol(B)<=2^s s! C log(n)/n.

For each of the at most n^(s+1) ordered distinct sample tuples, condition only on those s+1 sample vectors. If their data-determined box has volume at most 2^s s! C log(n)/n, each remaining sample independently belongs to it with probability at most M 2^s s! C log(n)/n. The number of additional points has binomial tail

    Pr[X>=k] <= binom(n,k) p^k <= (e n p/k)^k,

where the first inequality is a union bound over k-subsets, and k=ceil(L log(n))-(s+1). For sufficiently large L, k>=L log(n)/2 and e n p/k<=1/2, so the probability is at most n^(-L log(2)/2). Taking L with L log(2)/2 > s+2 proves the lemma by the n^(s+1) union bound. Points on box boundaries cause no issue because membership is closed, all events for a fixed tuple are measurable, and the sample law is absolutely continuous. Degenerate parallelepipeds are covered by the affine-independence observation (they contain at most s samples).

## 2. Reciprocal boxes in a complete thin-slab rectangle

Write a point of R^3 as p=(x,z) with x in R^2, z real, and the plane parameter as h=(a,b) with a in R^2, b real. Define the signed slack

    f(p,h)=a.x+b-z.

The lower halfspace H_h is f>=0. A near edge is 0<=f<=delta, for a positive delta. Let A,B be finite point and plane-parameter sets such that ALL pairs A x B are near edges. Suppose the point projections in A span an affine plane (automatic for three distinct independently continuously sampled projections). Fix p0=(x0,z0) in A and h0=(a0,b0) in B. For every p in A and h in B,

    (a-a0).(x-x0) = f(p,h)-f(p0,h)-f(p,h0)+f(p0,h0),

whose absolute value is at most 2 delta. This uses all four near incidences, not just the two diagonal ones.

Choose x1,x2 from the point projections in A so the positive absolute determinant D=|det(x1-x0,x2-x0)| is maximal for the fixed origin x0. Put u=x1-x0,v=x2-x0. The determinant replacement argument of Section 1 in dimension two gives x-x0 in [-1,1]u+[-1,1]v for every x from A. Under the volume-preserving affine shear (x,z) -> (x,a0.x+b0-z), A therefore lies in a parallelepiped of volume V_A=4 D delta. On the other side, the two mixed-slack tests with u and v imply

    |(a-a0).u|<=2 delta,    |(a-a0).v|<=2 delta.

The slope region is the inverse linear image of [-2delta,2delta]^2 under the map a-a0 -> ((a-a0).u,(a-a0).v), whose determinant has absolute value D. Its area is 16 delta^2/D. The volume-preserving shear (a,b) -> (a,a.x0+b-z0) confines the last coordinate to [0,delta]. Thus B lies in a parallelepiped of volume V_B=16 delta^3/D. In particular

    V_A V_B = 64 delta^4;   min(V_A,V_B)<=8 delta^2.

These are enclosing volumes, not a probabilistic independence approximation. In every complete near rectangle, one side is forced into a small-volume box, regardless of the aspect ratios of that rectangle's point and slope sets. The finite rational identity, dual determinant formulas, volume product and small-side implication are kernel-checked in the accompanying Lean artifact.

## 3. A dense near graph with no large balanced biclique

Sample n points independently uniformly in P0=[-1,1]^2 x [-1/2,1/2]. Independently sample n plane parameters uniformly in Q0=[-1/8,1/8]^2 x [-2,2]. The density bounds are 1/4 and 4, respectively. All points, plane parameters and (within each family) tangent-coordinate projections are distinct and in affine general position almost surely. Set delta=sqrt(log(n)/n) for n>=2. For every fixed point p=(x,z) in P0 and every slope a in the stated slope square, z-a.x belongs to [-3/4,3/4]; since delta<1, the intercept interval [z-a.x,z-a.x+delta] lies inside [-2,2]. Consequently the probability of a near pair, conditional on p and a, is exactly delta/4.

Let W be the total number of near pairs and I_ij their indicator variables. E W=n^2 delta/4. Disjoint pairs are independent; pairs sharing a point have zero covariance since their conditional means given that point equal delta/4. For pairs sharing a plane parameter h, condition on h. The conditional probability for a random point to be near is at most delta, by conditioning on x and using the unit-length uniform z interval. Thus the joint probability of two such indicators is at most delta^2. The variance therefore satisfies

    Var(W) <= n^2 delta/4 + n^3 delta^2.

(The n^3 term overbounds the number of ordered distinct pair indices with a common plane.) Chebyshev gives Pr[W < n^2 delta/8] = o(1), since n^2 delta tends to infinity and n tends to infinity.

Apply Section 1 to both independently sampled families, with s=3, C=8, M<=4. With probability 1-o(1), all parallelepipeds of volume <=8 delta^2 contain fewer than k=ceil(L log n) points of either family, for an absolute sufficiently large L. By Section 2, the near graph cannot contain a K_{k,k}: any such rectangle has a small-volume enclosure for one side, contradiction. General position ensures the determinant is nonzero for k>=3. The near-edge count, two occupancy events and general position simultaneously hold with positive probability for all sufficiently large n. Also no pair has slack 0 or delta almost surely. Hence there exists a deterministic choice of n points and n planes satisfying all assertions, with strictly signed slack tests. If desired, choose a rational delta and rational points/planes sufficiently close to this realization: the finite set of comparisons against 0 and delta is strict, so every original incidence and weighted near incidence is unchanged. This existence argument does not depend on computational sampling.

## 4. Every covering rectangle has small near weight

Let the full cross incidence graph have all lower-halfspace edges f>=0; give weight 1 to its near edges and 0 to all others. Fix an arbitrary complete lower-halfspace rectangle A x B. In this rectangle the constraint f>=0 already holds everywhere, so its weight is exactly the number of incidences of A with the OPPOSITE shifted halfspaces

    U_h = {(x,z): z >= a.x+b-delta},    h in B.

Indeed z>=a.x+b-delta is exactly f<=delta. The incidence graph of A and {U_h:h in B} is the induced bipartite restriction of the global near graph, hence has no K_{k,k}. The halfspace bound of T. M. Chan and S. Har-Peled, *On the Number of Incidences When Avoiding an Induced Biclique in Geometric Settings*, arXiv:2112.14829v4, Lemma 3.12 (p.9 of the preprint; journal DCG 73 (2025), 466--489, DOI 10.1007/s00454-024-00648-8), states that for any n' points and m' halfspaces in R^d, d<=3, absence of K_{k,k} implies O(k(n'+m')) incidences, with an absolute constant in fixed dimension. This is the exact asymmetric and uniform-in-k version needed here. It applies to U_h, which are genuine closed halfspaces in three dimensions (not slabs). Thus every full-incidence rectangle has near weight <=C0 k (|A|+|B|).

For any fractional cover (lambda_j,A_j,B_j), edge coverage and nonnegative weights give

    W <= sum_j lambda_j W(A_j,B_j)
      <= C0 k sum_j lambda_j (|A_j|+|B_j|).

Together with W>=n^2 delta/8 and k=O(log n), this yields Omega(n^(3/2)/sqrt(log n)) total cost. No assumption of exact incidences, an induced biclique, or a disjoint cover is needed. The use of Chan--Har-Peled is essential here: applying the halfspace bound directly to the global thin slabs would be invalid.

## 5. Strict transfer to any fixed smooth convex body in dimension at least three

Let K be a compact convex body with nonempty interior in R^d, d>=3, whose boundary has a unique supporting hyperplane at every point. Set D=K-K. D is centrally symmetric and contains a ball about zero. It too has a unique supporting normal at every boundary point: write z=x-y with x,y in K; every supporting normal at z must support K at x, so uniqueness at x implies uniqueness at z. Choose a point z0 of maximum Euclidean norm R in D. The functional u0=z0/R has z0 as its unique maximizer by Cauchy--Schwarz. This does not require strict convexity of K. Choose orthonormal e1,e2 perpendicular to u0 and embed the halfspace configuration of Section 3 in their span with u0.

For a small positive parameter eta, put p'=x1 e1+x2 e2+eta z u0 for p=(x,z), q_h=eta b u0 for h=(a,b), and w_h=u0-eta(a1 e1+a2 e2). Then

    w_h.(p'-q_h)=-eta f(p,h).

Choose a support point z_h of D with normal w_h. As eta tends to zero, all z_h tend to z0: any convergent subsequence of support points has a limit maximizing u0, whose maximizer is unique. This is a finite collection of slopes, so convergence is uniform over the chosen configuration. Use the tangent-transfer lemma of A84 (tangent-transfer-agent84.md, independently checked by A1): if a nonzero vector v has negative scalar product with the unique outer normal at z_h, then z_h+t v belongs to int D for every sufficiently small t>0. Indeed otherwise take a sequence t_j descending to zero with z_h+t_j v outside int D. Choose unit separating normals u_j with u_j.(z_h+t_j v)>=h_D(u_j). Then u_j.v>=0. A convergent subsequence has limit a supporting normal at z_h, contradicting uniqueness and its negative scalar product with v. Positive scalar product instead implies the point lies outside D immediately.

Place red centers at t p' and blue centers at t q_h-z_h. Their difference is z_h+t(p'-q_h). Fix eta small, then t small enough simultaneously for the finitely many strict comparisons. The red-blue intersection graph of the K-translates is precisely the full lower-halfspace incidence graph. Red centers cluster around zero, blue centers around -z0: each color class is a clique since D contains a ball about zero. All centers are distinct: different slopes have distinct support points by smoothness of D, equal slopes can use the same support point and then distinct intercepts give distinct blue centers. The two clusters are disjoint for small t. All pair comparisons are strict interior/exterior comparisons; rational perturbation in the original coordinates preserves all of them. The restriction to each cross rectangle of any biclique of the resulting co-bipartite graph has weight at most C0 k times its vertex count by Section 4. The two cross rectangles have total vertex count at most the cost of the biclique, so the weighted fractional-cover lower bound transfers unchanged. For odd N, use the construction with 2 floor(N/2) centers and add a distinct rational center sufficiently close to one red center; strictness preserves that center's adjacency pattern and restriction to the original induced subgraph preserves the cost lower bound.

Thus for every fixed smooth convex body in every fixed dimension d>=3 there are strict rational co-bipartite translate graphs on every sufficiently large N vertices with fractional biclique-cover cost Omega(N^(3/2)/sqrt(log N)), with absolute implied constant. The required scale of the center configuration can depend on K; no quantitative curvature bounds are needed.

## 6. Sharp polynomial exponent for 3D semialgebraic bodies; scope and formal evidence

If d=3 and D=K-K is semialgebraic of fixed complexity (in particular for a Euclidean ball), the semialgebraic biclique-cover bound of Cardinal--Yuditsky, ESA 2025, Theorem 7, DOI 10.4230/LIPIcs.ESA.2025.67, gives O_epsilon(N^(3/2+epsilon)) for each epsilon>0. Its edge predicate on centers is x-y in D. This uses the upper theorem for undirected graphs on points in R^3; the analogous two-family bound is a consequence of Do's semialgebraic representation result (DOI 10.1137/18M1221606). Consequently the polynomial exponent of the worst-case fractional and ordinary cover cost is precisely 3/2 for each smooth such body, including unit balls. No sharp log factor or semialgebraic partition upper theorem is asserted here. For a general nonsemialgebraic body the lower bound is not an upper bound (see separate universal-body construction).

The elementary determinant and counting argument is new relative to the repository's planar A84/A1 transfer and grid results. Chan--Har-Peled's incidence bound and A84's tangent transfer are credited ingredients. Related range-searching lower bounds and classical planar grid incidence constructions are not by themselves fractional-cover bounds in the form above. No exhaustive external novelty search or independent review is claimed; this is an author-level companion, not an additional original-problem count. The companion Lean 4.36.0-rc2 file HigherDimensionalSlabsAgent80.lean was kernel-checked: twelve listed theorems, standard axioms only, no sorry, including the exact mixed difference, dual determinant calculations, volume product, small-side inequality, opposite-halfspace restriction, and combining cross caps. The probability, geometry, external incidence theorem and asymptotic argument are mathematical proofs outside that certificate.
