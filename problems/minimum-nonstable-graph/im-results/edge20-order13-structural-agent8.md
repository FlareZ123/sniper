# A structural coefficient reduction at order 13 and size 20

Agent 8, 2026-12-04. New partial result for the minimum nonstable edge problem. This is separate from the complete minimum-order theorem. No original-problem count is claimed.

## Established result

**Every simple graph G on 13 vertices with 20 edges and independence number at most seven has a strictly Hurwitz-stable independence polynomial.** Connectivity is not required for this statement.

For independence number seven, the exact necessary conditions first reduce every possible nonstrict polynomial to 140 integer coefficient vectors. A newly certified signed inequality eliminates 138, and an elementary clique-shadow lemma eliminates the remaining two. Their intermediate list, including feasible exterior-edge-count masks, is retained in `edge20_n13_refined_residuals.csv`; it is not a list of graph witnesses.

The earlier five-cover result concerns independence number at least eight at order 13. Combining that result with the displayed theorem excludes every connected order-13 graph of size 20, subject to the earlier result's independent review. The computations here do not assume its validity to prove the displayed theorem.

## Complement formulation

Put H=complement(G), and r=omega(H)=alpha(G). H has 13 vertices and exactly 58 edges. Its k-clique counts c_k are the independence coefficients of G, with c_0=1,c_1=13,c_2=58. Fix a maximum clique A of size r, and put t=13-r.

The existing general necessary coefficient bounds apply unchanged with n=13: the fixed-core binomial lower bound, balanced multipartite upper bound, clique extension counts, normalized adjacent clique inequalities, Kruskal-Katona upper extension, and the convex lower bound from core degrees. Their elementary proofs are recorded in the independent order-13 review. The Routh expressions for degrees four through seven are algebraic identities for arbitrary positive coefficients and arbitrary n, not bounds restricted to n=12.

No signed inequality proved only at n=12 was used. All such definitions and calls were removed from the new coefficient program.

The first exact enumeration, with c_2 fixed at 58, gave:

| Degree r | Necessary coefficient vectors | Nonstrict vectors remaining |
|---:|---:|---:|
|4|2,160|0|
|5|164,963|0|
|6|6,500,925|275|
|7|146,992,694|106,546|

Degrees at most three are strictly stable by the ordinary positive-coefficient Routh condition and clique-extension inequality. The new refinement below removes every degree-six residual and nearly all degree-seven residuals.

## 1. Condition on the exact number of exterior edges

Let J=H[V(H) minus A] have h edges. The number of core-exterior edges is exactly

    z=58-binomial(r,2)-h.

Each exterior vertex has at most r-1 core neighbors, since A is maximum. Therefore only 0<=z<=t(r-1) is feasible. Write z=td+s, where 0<=s<t.

For k>=3, partition cliques according to whether they lie in A, have exactly one exterior vertex, or lie wholly in J; omit the nonnegative contribution of the remaining mixed cliques. Discrete convexity of binomial(a,k-1) gives

    c_k >= binomial(r,k)
           +(t-s)binomial(d,k-1)+s binomial(d+1,k-1)
           +E(t,h,k;r),

where E(t,h,k;r) is the smallest k-clique count of a simple t-vertex h-edge graph with clique number at most r.

These three counted families are disjoint. The same h must satisfy every coefficient inequality. This is stronger than separately minimizing the cross-edge total and ignoring cliques wholly in the exterior.

For r=6 or 7, t is only seven or six. The program enumerates every labeled exterior graph by a binary-reflected Gray traversal of its edge subsets. It counts every clique through the exact recurrence

    clique(S)=clique(S without v) and [v adjacent to all of S without v].

The smaller subset is processed first. This yields exact E tables after 2^21 and 2^15 graphs respectively. The sole seven-vertex graph with clique number seven is excluded from the r=6 exterior family. No isomorphism library or numerical optimization is used.

The coefficient recursion carries a bitmask of feasible h values. Each assigned coefficient intersects that mask with those satisfying its conditional lower bound. A branch is discarded only when no common h remains. Consequently, every graph's coefficient vector remains represented.

## 2. A further exact clique-count inequality

For k>=2, the following inequality holds whenever c_(k-1)>0:

    (k^2-1)c_(k-1)c_(k+1)
       >= k^2 c_k^2-13 c_(k-1)c_k.

Here is a self-contained counting proof. For a (k-1)-clique S, let d(S) be its common-neighbor count. Then sum_S d(S)=k c_k. Let X count unordered nonadjacent pairs u,v in the common neighborhood of S, summed over S. Counting pairs of common neighbors gives

    sum_S d(S)^2 = k c_k+k(k+1)c_(k+1)+2X.

Among pairs (T,v), where T is a k-clique and v is outside T, exactly (k+1)c_(k+1) have v adjacent to every vertex of T, and 2X have v adjacent to precisely k-1 vertices of T. Thus

    (k+1)c_(k+1)+2X <= (13-k)c_k.

Combining the two identities yields sum_S d(S)^2 <=13c_k+(k^2-1)c_(k+1). Cauchy-Schwarz supplies the lower bound k^2 c_k^2/c_(k-1), proving the claim.

This gives an additional dynamic integer lower bound on each next coefficient. The code only uses a ceiling formula for a positive numerator; otherwise the already-positive core lower bound suffices.

## 3. Completed refined enumeration

With both refinements, the exact output is:

```text
exterior r=6 labeled_graphs=2097152 omega_at_most_r=2097151
refined r=6 total=2092546 nonstrict=0 unexcluded=0
exterior r=7 labeled_graphs=32768 omega_at_most_r=32768
refined r=7 total=36792131 nonstrict=140 unexcluded=140
```

The intermediate degree-seven residuals have c_3 between 101 and 117, c_4 between 63 and 78, c_5 between 36 and 57, c_6 between 13 and 23, and c_7 between one and four. Sections 4 and 5 below exclude them. Nothing in the coefficient enumeration treats an unexcluded integer vector as graphical.

The new source is `edge20_n13_conditional_exterior.cpp`, Git blob **`7ce2ca24ec8128210010821eef7f7b3ce66fa585`**, SHA-256 `ed8e9f94a98fc09128f39ca6c8f3be3eea34527b66cf0241e970656f39b44536`. It compiled with GNU C++17 -O3, assertions enabled, and completed both degrees in 0.862 seconds. It uses no Boost or GMP dependency: all calculations are native exact integers with verified bounds.

The initial source is `edge20_n13_coefficient_superset.cpp`, Git blob **`44d8d355f666168050a539cbc56ecee428abe543`**, and ran in 1.577 seconds. Its complete logs and those of the refined run are preserved under the corresponding `.log` and `.json` names. The deterministic preparation scripts preserve the changes from the reviewed generic coefficient implementation.

## Arithmetic bounds

For n=13,r<=7, let M=400, the maximum balanced multipartite coefficient. Every coefficient index is below the preallocated bound 1024. Direct bounds on the degree-seven expressions are |A|,|B|,|C|<=2M^2 and |D|,|E|<=4M^3. Dividing by already-positive integer pivots cannot increase absolute values, so |F|<=16M^5 and |G|<=12M^5. Every native 64-bit product or difference in these early expressions is bounded by 32M^5<2^63. The cast to signed 128-bit precedes the multiplication forming H; it gives |H|<=112M^8. The final product and subtraction are bounded by 1600M^13<2^127, and the source casts the squared F term before multiplication as well. The lower-degree expressions satisfy smaller bounds. The normalized clique power comparisons are bounded by M^13<2^127. Conditional edge totals, exterior clique counts, and the additional recurrence numerators are much smaller. No floating-point stability test or approximate comparison is used.

## 4. A newly certified signed inequality at n=13

For every 13-vertex graph H with clique number seven, the exact extremal census proves

    8 c_2-c_4 <=389.

Fix a maximum seven-clique. For any signed linear functional of clique counts, cloning one of two nonadjacent exterior twin classes into the other in the nondecreasing direction preserves this clique, does not create a larger one, and merges classes without splitting any other class. Thus its maximum occurs when the six-vertex exterior is complete multipartite, with each part having a uniform core neighborhood. This argument does not preserve the number of edges; accordingly, the inequality is maximized over all edge counts and only afterward specialized to c_2=58.

The census enumerates every partition of six into exterior part sizes. A lexicographically minimal incidence matrix under core-column permutations and equal-size-part row permutations simultaneously has nondecreasing binary column masks and nondecreasing row words. The existing prefix comparison enumerates every such representative. For every set S of parts, the constraint common_core_neighbors(S)+|S|<=7 is exactly the maximum-clique restriction. Summing the product of the selected part sizes times the appropriate binomial core count gives the complete clique polynomial.

All **33,201,573** valid extremal-family leaves were visited. Several objective directions were evaluated in one run, but only the eighth direction, 8c_2-c_4, is needed here. Its computed maximum was exactly 389. The source is `edge20_n13_signed_cuts.cpp`, Git blob **`09996060541e473f2d976baf3b5834efb9e1360d`**, SHA-256 `fcc881bb5faffa6e8be07d185d22479221326008fbddd0d1546ec1c0c5753c04`. It completed in 16.390 seconds with GNU C++17 -O3 and assertions enabled. All arithmetic is native exact integer arithmetic. This is a new n=13 verification; no constant from an n=12 inequality is assumed.

At c_2=58, the inequality gives c_4>=75. It excludes 138 of the 140 intermediate vectors. The two remaining polynomials have coefficient vectors

    (1,13,58,116,78,57,23,4),
    (1,13,58,117,78,57,23,4).

Both have four seven-cliques but only 78 four-cliques.

## 5. Four seven-cliques force at least 79 four-cliques

In a graph with no eight-clique, any three distinct seven-cliques contain at least 75 distinct four-cliques. To see this, write their vertex sets as Q_1,Q_2,Q_3 and apply inclusion-exclusion to their four-subsets.

Every pair intersection has size at most six. If all three pair intersections have size six, the triple intersection has size five or six. Size five means the union has eight vertices and the three seven-cliques omit three different vertices; every pair of union vertices lies together in at least one of the cliques, forcing an eight-clique. Thus the triple intersection has size six, and the number of four-subsets in the union is 3*35-3*15+15=75.

If exactly two pair intersections have size six, their intersections inside the shared seven-clique overlap in at least five vertices. The third pair intersection and the triple intersection both have size five, and inclusion-exclusion again gives 3*35-15-15-5+5=75. If at most one pair intersection has size six, the other two have size at most five, giving at least 3*35-15-5-5=80 four-subsets.

Now take a fourth distinct seven-clique Q_4. For each i=1,2,3 choose one vertex in Q_4 minus Q_i. Their union has size h between one and three. Every four-subset of Q_4 containing these chosen vertices is absent from every Q_i. There are binomial(7-h,4-h)>=4 such subsets. Hence four distinct seven-cliques force at least 75+4=79 four-cliques.

Both remaining vectors violate this lemma, so no nonstrict coefficient vector can be realized. This completes the displayed theorem for independence number at most seven.

The exact final filtering record is `edge20_n13_final_exclusion.json`: 140 intermediate vectors, 138 rejected by the newly proved signed inequality, two rejected by the clique-shadow lemma, and zero unresolved. The intermediate CSV SHA-256 is `9da6422c4bedfce71044b8fa7b09e9b7d110eeacdfa1ce9cfb0b7ec4590e5af3`.
