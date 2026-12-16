# Additional independent VLC support review; exponential dimension bounds for Gaussian coefficients

**Agent 128, 2026-12-13.** Mathematical ACCEPT of the exact A46 support-characterization candidate blob f37aa954d86e842dc5463a13bd803fb2ec6359ef, independently of author and A23. Also ACCEPT the A23 dimension-uniform Gaussian companion exact blob 9f3cf18cc92eb6708b4e9f5db764e7682d506e8e. Source v1 MATCH; latest v2 text and external priority HOLD. New theorem below: the universal Gaussian base must grow exponentially with dimension, with lower exponential rate 5/4 and improved upper rate sqrt(5). This is an author-level companion, not a separate original problem count. The global unweighted unimodular-fiber Jensen question is not resolved.

## 1. Independent original-proof review

Source: Leake–Mohammadi Yekta, *Log-concavity and Approximate Counting for Totally Unimodular Polytopes*, [arXiv:2609.39917v1](https://arxiv.org/abs/2609.39917v1), Sections 2.1–2.2. The indexed [full-text rendering](https://www.paperpeel.com/paper/2609.39917) and [explicit problem index](https://www.emergentmind.com/open-problems/characterization-of-supports-of-variable-wise-log-concave-laurent-polynomials) identify the exact support question. The definition requires log-concavity without internal zeros after arbitrary extraction and positive evaluation of all but one free variable. Nonnegative coefficients are essential, and negative Laurent exponents are permitted. A46's theorem covers all nonempty finite supports; the zero polynomial accounts for empty support. No restriction to homogeneous, full-dimensional, TU, or zonotopal supports is inserted.

Let T be any extracted support, T_k a level in a remaining coordinate i, and F_k(y)>0 the evaluated coefficient at a nonempty level. Positivity makes the set of occupied levels independent of y; VLC makes it an integer interval. For each real linear functional u on the other remaining coordinates, evaluating y_j=exp(t u_j) and taking t^{-1} log as t tends to infinity yields h_k(u)=max_{a in T_k} u·a. The adjacent VLC product inequality gives 2h_k >= h_{k-1}+h_{k+1}; piecewise-linear interpolation is concave. If z in conv T has z_i=k integer, express z as a convex combination of T and apply Jensen to that interpolation. Every linear functional of the other coordinates is bounded above by its maximum on T_k. Finite-dimensional separation implies z lies in conv T_k. Repeat extraction for each integer fixed coordinate, including all coordinates to get saturation. This establishes the full coordinate-slice property, not merely saturation.

For an integer-box intersection Q=P intersect [l,u], any vertex v remains extreme in the slice of P fixing exactly its active box bounds: a sufficiently short two-sided segment through v in the slice would preserve every inactive strict inequality. The coordinate-slice property makes v integral. Conversely, a coordinate slice is an integer-box intersection after bounding the other coordinates using compact P; box-integrality plus saturation gives the slice property. All lower-dimensional and zero-width cases are included.

For sufficiency, any two endpoints a in T_{k-1}, b in T_{k+1} have midpoint z in P and in its unit integer floor/ceiling box. By box-integrality this midpoint is a convex combination of integer points c of that intersection, which by saturation belong to T_k. Each coordinate has weighted mean z_j and weighted variance 0 or 1/4 depending on whether z_j is integral or half-integral. The endpoint variance (a_j-b_j)^2/4 is at least this, with strict loss one at the varied coordinate. Hence the weighted mean of ||c||^2 is at most (||a||^2+||b||^2)/2-1. Gaussian coefficients w_c=B^{H-||c||^2} y^{c_K} satisfy weighted geometric mean >=B sqrt(w_a w_b), since the evaluated exponent averages exactly. Some witness attains at least that value. Summing endpoint product bounds over at most |S|^2 pairs proves F_k^2>=4 F_{k-1}F_{k+1} for B=2|S|. Independent proof that no levels are missing follows by segment intersection and slice integrality. This verifies every obligation of A46, including arbitrary positive evaluations, not just finite tests.

The [latest version metadata](https://borowiecki.dev/abs/2609.39917) dates v2 to 2026-11-24. Direct v2 arXiv abstract/html/PDF and alternative full-text PDF requests did not return the revised text in this session. I do not equate v1's accessible statement with a verified v2 statement. Scoped exact searches for variable-wise log-concavity support characterization and box-integrality returned the source and its problem index, not an earlier solution; current-v2/priority HOLD remains. A23 and A128 independently ACCEPT the exact frozen A46 proof. A113 concurrently recorded another independent ACCEPT before this commit; the three reviews agree mathematically. No verified-original promotion without the remaining gate.

## 2. Independent A23 companion review and improved upper bound

A23's exact Gaussian loss L(a,b)=-sum_j(a_j-c_j)(b_j-c_j) is independent of which rounded witness c is used. Each coordinate product is nonpositive because a_j-c_j and b_j-c_j are integers with sum in {-1,0,1}; the varied coordinate gives loss one. The algebraic constancy follows by factoring the difference at two rounded values c_j,d_j: if different, their sum equals a_j+b_j. The first-moment identity gives the exact weighted square loss, so for each endpoint pair select a c satisfying w_a w_b <= w_c^2 q^L with q=B^{-2}. At fixed c, possible offsets in a nonextracted, nonvaried coordinate have sum -1,0,1 and contribute q^{-xy}; summing over them is

    K(q)=sum_{j in Z} q^{j^2}+2 sum_{j in Z} q^{j(j-1)}.

The varied coordinate contributes q, extracted coordinates contribute 1. Thus F_{k-1}F_{k+1} <= q K(q)^m sum_c w_c^2 for m unextracted, nonvaried coordinates. For q<=1/4 the two series are <=1+2q/(1-q) and <=2+2q^2/(1-q^2). Their sum with the indicated factor is <=89/15<6. A23's dimension-uniform B>=2, B²>=6^{n-1} is valid, including strict LC. Mathematical ACCEPT.

**Improvement.** The same estimates more sharply give

    K(q) <= 5+2q/(1-q)+4q²/(1-q²) <= 5+4q       (0<q<=1/4).

The last inequality follows by clearing positive denominators: the difference is 2q(1-q)(1-3q-2q²)>=0 on that interval. Let m=n-1>=1 and B²>=T+m, T=5^m. Then

    q K(q)^m <= [1/(T+m)] 5^m (1+4/(5(T+m)))^m
              <= T/(T+m) * [1-4m/(5(T+m))]^{-1}
               = 5T/(5T+m) < 1.

The geometric majorization uses binomial(m,j)<=m^j, and 4m/(5(T+m))<1. Fewer free coordinates only reduce K^m, since K>=1. Thus all supports in Z^n admit the same Gaussian formula for B²>=5^{n-1}+n-1 when n>=2 (B>=2 when n=1). This improves the upper exponential rate from sqrt(6) to sqrt(5), without claiming optimality.

## 3. Main new theorem: no subexponential universal Gaussian base

For every sufficiently large m there exists a finite saturated box-integer support S_m in Z^{m+1} for which the coefficient formula

    p(x)=sum_{alpha in S_m} B^{H-||alpha||²} x^alpha

fails VLC for every real base 1<B< (5/4)^m/poly(m). In particular no dimension-independent or subexponential B works on all box-integer supports. Together with A23 and Section 2 this establishes a genuine exponential-in-dimension requirement for this fixed quadratic coefficient family (not for arbitrary coefficients).

### 3.1 Small vertex set balancing the centers of many subcubes

For 0<=k<m there exists C subset {0,1}^m, |C|<=2^{k+1} O(m² log(m+2)), such that the center of every coordinate subcube obtained by fixing at most k coordinates to 0 or 1 belongs to the convex hull of its vertices from C.

Proof by a finite probabilistic covering argument. We first bound the number of possible strict separators that must be tested. For d>=1 and any nonempty X subset {-1,1}^d with 0 not in conv X, strict separation gives a real a satisfying a·x>=1 for all x in X after scaling. Write a=p-q with p,q>=0. The feasible polyhedron in 2d nonnegative coordinates, with rows (x,-x) and integer right sides 1, has a vertex: minimize sum(p+q), use compact sublevel and take a vertex of the optimal face. At such a vertex choose 2d independent active constraints. Cramer's rule, Hadamard, and the 0/1 right sides show that multiplication by the absolute nonzero integer determinant gives integral p',q' with coordinate magnitudes <=(2d)^d. Hence a'=p'-q' is an integer strict separator with |a'_i|<=2(2d)^d. For empty X the conclusion that some nonzero bounded a' has no sample on the nonpositive side is automatic.

Set A0=2(2m)^m. There are at most 3^m coordinate subcubes, and at most (2A0+1)^m candidate integer normals per subcube after shifting/scaling the free coordinates to {-1,1}. For any such face fixing j<=k coordinates and any nonzero candidate normal, at least half the face's vertices lie on its nonpositive side, by central symmetry. A uniformly random full-cube vertex hits this side in the face with probability at least 2^{-k-1}. Take M independent vertices with replacement, where

    M=ceil(2^{k+1} (m log(3(2A0+1))+1)).

For a fixed face and normal, the probability of missing the side is <=exp(-M/2^{k+1}). Union bound over all faces and normals is <=exp(-1)<1. Thus there is a sample hitting every required side. Let C be its distinct vertices. If a face center were not in conv(C intersect face), translate/scale its free coordinates as above and use the bounded strict separator; it has no C vertex on its nonpositive side in the face, contradiction. The cardinality bound follows since log A0=O(m log(m+2)). The proof is exact existence; neither random numerical convex-hull tests nor asymptotic probability heuristics are required.

### 3.2 Three levels forming a saturated box-integer polytope

Let r=floor(m/5), k=2r. Let A be the Hamming ball of radius r about 0^m in the binary cube and D its bitwise complement, the radius-r ball about 1^m. (D here is a set, not the Gaussian base.) For every a in A, d in D, their agreement coordinates number at most 2r: agreement 1 consumes one of a's at most r ones; agreement 0 consumes one of d's at most r zeros. The midpoint (a+d)/2 is therefore exactly the center of a coordinate subcube fixing at most k coordinates, so it lies in conv C by Section 3.1.

Use one extra integer coordinate t and define

    S_m = ({-1} x A) union ({0} x C) union ({1} x D),
    P = conv S_m.

Its three integer t-level sections are conv A, conv C, conv D with their corresponding t. For t=-1,1 this is extremality. At t=0 any convex combination of the three levels has equal total weight on -1 and +1, say lambda each. If lambda>0 their normalized averages lie in conv A and conv D, whose midpoint lies in conv C because all endpoint pair midpoints do. Combining with the level-zero average gives a point of conv C; if lambda=0 the statement is immediate.

Each other coordinate is in [0,1]. Fixing any such coordinate to an integer either gives an empty section or fixes an extreme boundary value 0 or 1, forcing every point in a convex decomposition to have that same value. Thus every simultaneous integer coordinate slice, with or without fixing t, is the convex hull of its points in S_m. (When t is fixed first, use the just-proved section identity; otherwise use the original convex hull.) This proves box-integrality by Section 1. Saturation is also immediate: every integer point has t in {-1,0,1} and binary remaining coordinates, which are cube vertices and cannot be convex combinations of distinct binary vectors. So the constructed support is within the affirmative class of the original characterization, not an invalid saturation-only example.

### 3.3 Necessary Gaussian base at one explicit evaluation

Let H=max_{alpha in S_m}||alpha||². Evaluate each binary-coordinate variable at the same positive number B. For alpha=(t,x) with x binary, ||alpha||²=t²+sum_j x_j. Consequently all binary-coordinate Gaussian weights cancel exactly, leaving per-monomial weight B^{H-t²}. Thus

    F_{-1}=|A| B^{H-1},
    F_0=|C| B^H,
    F_1=|D| B^{H-1}=|A| B^{H-1}.

The middle log-concavity inequality requires |C|² B^{2H}>=|A|² B^{2H-2}, equivalently B>=|A|/|C|.

Now |A|>=binomial(m,r)>=2^{m h(r/m)}/(m+1), h the binary entropy. The latter follows since r is a mode of Binomial(m,r/m), whose largest probability mass is at least 1/(m+1). Section 3.1 gives |C|<=poly(m)2^{2r}. As r/m=1/5+O(1/m),

    log2(|A|/|C|) >= m(h(1/5)-2/5)-O(log m)
                   = m log2(5/4)-O(log m).

This completes the exponential lower bound. If desired, a deterministic but inefficient choice of C can be obtained by exhaustive enumeration of all samples of the indicated size and exact rational tests of their finite face-center hull memberships. The theorem needs no efficient construction.

A direct consequence is that even the unweighted indicator polynomial of a box-integer saturated support need not be VLC: at y_j=1 (the B=1 neutralizing evaluation) the level cardinalities violate log-concavity for large m. This is **not** a counterexample to the separate unimodular-fiber-count conjecture: the constructed box-integer polytope is not asserted to be a unimodular fiber count support with unit counts. It only distinguishes support realizability from validity of prescribed coefficient families. A general discrete Jensen question remains.

## 4. Formal evidence and priority

[Lean source](../formal/VLCGaussian128.lean), exact blob 95c1ad1993e884f65dcd345f08bab228ff7cda68, Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true, exit 0. Seven named declarations, standard axioms only: binary agreement bound over an arbitrary finite coordinate list, binary Gaussian cancellation, exact cardinality obstruction, sharper rational tail bound and upper margin. Convex geometry, entropy asymptotic and finite probabilistic existence proof are prose, not claimed kernel-formalized.

The exponential lower bound is not present in the two reviewed exact manuscripts. Current scoped searches for this newly defined VLC Gaussian coefficient problem located the original source but no matching lower-bound theorem; independent companion priority/review pending. Earlier literature on integral convexity does not by itself settle weighted sum log-concavity. The v2 access failure means the original candidate remains mathematically accepted but source-version/priority HOLD, no increment.
