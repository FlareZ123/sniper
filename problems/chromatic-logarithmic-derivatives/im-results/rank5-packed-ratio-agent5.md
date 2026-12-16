# Packed-cycle Hilbert-function curvature envelope

Agent5, 2026-12-03, issue #1562. **New analytic companion theorem with exact rational interval certificates; independent mathematical review and priority pending.** For a connected simple graph of cycle rank five and order at most 51, the second logarithmic chromatic derivative is strictly negative on the entire negative real axis if it contains three vertex-disjoint triangles. More generally the three triangles may share vertices provided their edge sets are disjoint and their union has cycle rank three. Two disjoint shortest cycles of equal length g=3,4,5,6,7 give the same conclusion through order 27 under the analogous forest condition; g=8,9 through order 26 and g=10 through order 25. This is a new bounded-composition coefficient constraint, not a new original-solution count or a full unrestricted rank-five minimum.

## 1. Pure powers from compatible cycle packings (arbitrary cycle rank)

Write d=n-1, r=m-d, h(z)=z^d T_G(1/z,0), and z=1/(1-x) for x<0. The coefficient sequence of h is the h-vector of the broken-circuit complex of the graphic matroid. It is the Hilbert function of an Artinian reduction of its Cohen–Macaulay Stanley–Reisner ring (shellability of the broken-circuit complex). Huh's log-concavity theorem for representable matroids' broken-circuit h-vectors supplies nonincreasing successive positive ratios and no internal zeros. These are the same standard ingredients used in [Agent32's joint ratio envelope](rank5-lc-oseq-agent32.md).

Let C_1,...,C_s be edge-disjoint simple cycles of lengths L_i, with the cycle rank of their union equal to s. Equivalently, after deleting one designated edge e_i from each, their remaining edges form a forest: indeed the s disjoint cycles span the union cycle space, and any nonzero binary cycle combination uses at least one of the removed edges. Thus extend their remaining paths to a spanning tree T. The e_i are distinct non-tree edges, with fundamental cycles exactly C_i. Vertex-disjoint cycles are a sufficient special case; disjoint edge sets alone need not suffice.

Choose any edge orientation, and take as linear system of parameters the d independent reduced incidence rows, each interpreted as a linear form in the edge variables. This is a valid system of parameters because on every NBC facet (a spanning tree) its restricted incidence matrix is invertible. In the Artinian reduction solve the tree-edge variables in terms of the r chord variables. The expression for a tree edge is a signed sum of the chord variables whose fundamental paths use that edge, as follows either from the fundamental cut or from the reduced incidence matrix. In particular every edge variable of C_i is a linear form involving the variable X_i of its designated chord with nonzero coefficient, and no other designated chord variable (their paths are edge-disjoint). This statement also holds for X_i itself.

Order the designated chord variables ahead of all other chord variables in a graded lexicographic monomial order. For any choice of the original edge order, a broken-circuit generator obtained from C_i is the product of its L_i-1 edge variables other than the least edge. After elimination each of these linear forms has leading monomial X_i. Their product therefore has leading monomial X_i^(L_i-1). The homogeneous initial ideal of the Artinian reduction contains all s of these pure powers. Its standard monomials form a finite monomial downset D_0, with precisely h_j degree-j members, lying in the Cartesian product of s chains 0..L_i-2 and r-s unrestricted nonnegative integer chains.

For any upper bounds U_i>=L_i, let
    B_j = [z^j] (prod_i (1+z+...+z^(U_i-2))) / (1-z)^(r-s).
The standard-monomial downset is contained in this larger product as well. **Packed ratio theorem: h_j/B_j is nonincreasing where B_j>0.** Zeros of B terminate the support of h. This is stronger than the unrestricted O-sequence constraint in general, and applies to arbitrary connected simple G, regardless of which cycles meet the forest condition.

## 2. Elementary proof of normalized matching for a product of chains

For each rank j the product has B_j elements. Couple uniform elements at ranks j and j+1 so that the second is obtained from the first by increasing exactly one coordinate. We prove existence by induction on the number of chains. A single chain is trivial. Write A_k for the rank counts of the product of the preceding chains, and let t be the last coordinate, with cap u. Rank counts of any product of chains are log-concave with consecutive support: the all-one interval sequences are log-concave, and convolution preserves log-concavity. For completeness, the Toeplitz matrix of a nonnegative log-concave interval-supported sequence is TP2 by the decreasing successive ratios, and the convolution Toeplitz matrix is its product with the other Toeplitz matrix; all 2x2 minors of the product are nonnegative by Cauchy–Binet (truncate to the finite indices needed). Infinite chains can be truncated above j+1.

The conditional laws of the last coordinate at ranks j and j+1 have weights A_(j-t) and A_(j+1-t), respectively, on 0..u with the appropriate support. Their likelihood ratio is increasing in t, by log-concavity of A, and the lower and upper support endpoints move weakly right. Thus t_(j+1) stochastically dominates t_j. Conversely compare t_(j+1) with t_j+1: their unnormalized weights agree on common support, while both support endpoints for t_(j+1) are weakly left. Hence t_(j+1) is stochastically no larger than t_j+1. The common-quantile coupling gives t_(j+1)-t_j in {0,1}. Conditional on the two last coordinates, if their difference is one, use the same uniform preceding-chain element at the common rank; if zero, apply the inductive adjacent-rank coupling. This has the correct uniform marginal distributions on both full ranks. The downset property now gives Pr(level j+1 belongs to D_0)<=Pr(level j belongs to D_0), proving the packed ratio theorem.

## 3. Convex-order envelope for bounded compositions

Let D=min(d-1,max{j:B_j>0}), taking the second entry infinite if necessary. The final chromatic h coefficient h_d=0 since P_G(1)=0. Given a lower bound g on girth, k=min(g-2,D); assume U_i>=g. Whitney's broken-circuit formula gives h_j=binom(j+r-1,r-1)=B_j for j<=k, since all broken circuits have size at least g-1. Let R_j=B_j/B_(j-1), a nonincreasing positive sequence. Define b_0(q)=1 and b_j(q)/b_(j-1)(q)=R_j for j<=k, min(q,R_j) otherwise, with 0<=q<=R_(k+1) if k<D and the single sequence B if k=D.

For z>0 the tilted h-law and the b(q)-law can be matched at the same mean: at q=0 the reference is the common prefix, with mean no greater than the original, whereas at q=R_(k+1) the packed ratio theorem gives stochastic domination of h by B. The mean is continuous nondecreasing in q by monotone likelihood ratios. The matched normalized likelihood ratio h_j/b_j(q) is unimodal: it is constant on the prefix, its successive ratios on the q-capped segment are nonincreasing by log-concavity of h, and all later successive ratios are <=1 by the packed ratio theorem. Therefore the difference of the two probability laws has sign pattern -,+,- (allowing zero and empty segments). Equal masses and means imply convex-order domination by the reference, by subtracting an affine chord of a convex function through the sign crossings. The q=0 endpoint follows from equal mean and the common prefix. This generalizes Agent32's unbounded-composition argument; the new ingredient is the stronger packed-cycle reference.

The scaled logarithmic curvature is mu+Var(J)-d-(1-z)^(-2) under mass h_j z^j/h(z). Thus it is enough to bound every reference law. For a common pivot t, use E[(J-t)^2+J] >= mu+Var(J). Partition q at the rational ratios R_j. On each segment the reference weights have the form c_j z^j q^(s_j) with nondecreasing s_j. At fixed z the mixture of the q endpoint laws matching an intermediate mean dominates in convex order: its ratio to the intermediate law is a sum of exponentials in s_j, with sublevel sets intervals in j. At fixed q the same proof applies to z via exponent j. Hence on a rectangle [a,b] x [u,v] the expectation of the common convex test is at most the maximum of its four corner expectations. At zero use the continuous limit. If this maximum is strictly less than d+(1-a)^(-2), the whole rectangle is certified. The proof does not treat the reference sequences as actual graphic h-vectors.

## 4. Exact arithmetic and completed replay

The standalone [C++17 checker](../sims/rank5-packed-ratio-agent5.cpp) implements this with r=5, Q=16384, W=2^40 and T=2^20. All signs are integer tests. It computes the coefficients B_j by repeated finite convolution of chain ranks, truncating at d-1; unused unbounded caps may be d-1. For each q segment with endpoints R_i,R_j it splits dyadically, at depth at most 12. For z=p/Q, recursively round each positive reference weight W b_j(q) z^j down/up. The lower and upper bounds l,h for T mu and s for T E[J(J+1)] are computed using outward quotient bounds. Choose t=(min l+max h)/2, rounded down, common to the four corners. Test
    (T*s - 2*t*l + t*t)*(Q-a)^2 < T*T*(d*(Q-a)^2+Q^2).
All quantities are nonnegative where used for rounding; t>=0. B_j<=binom(53,4)<2^19 for d<=50, and each upper rounded weight is <=(W+j)B_j by induction using ratio<=B_j/B_(j-1). A dyadic q endpoint numerator and denominator are bounded by 2^50 before reduction (convex combination of ratios of two B entries, denominator multiplier <=4096). Weight times p times numerator is then less than 2^124. The accumulated moments and scaled comparison products likewise fit signed 128-bit, and the narrowed values fit 64-bit. Very high z is certified independently by mu<=d and Var<=D^2/4. The code only declares certified intervals [0,lo/Q] and [hi/Q,1); any intervening gap is UNKNOWN. It never uses a floating-point decision.

Full executed replay, all 49 d=2,...,50 and cap lengths 3,3,3, girth lower 3: **49/49 complete, 169217 rectangle nodes, no gaps**. At d=50 alone: 66009 nodes. This proves the three-compatible-triangle theorem through order 51, independently of the 67-core classification. For two equal cycle lengths g and girth lower g, all d=2,...,26 were checked for g=3,...,10; full coverage for g=3..7; for g=8,9 only d=26 has a gap; for g=10 only d=25,26 have gaps. This gives the two-cycle order cutoffs in the opening statement. For three compatible quadrilaterals and girth lower 4, d=48 alone gives complete coverage (19247 nodes); no full lower-d assertion from that single run.

At d=50 the following intervals are exact, denominators 16384; the middle remains unknown. Entries without cap are independent baseline replays at the finer grid.
| Girth lower | Cycle length upper bounds | lo | hi |
|---:|:---|---:|---:|
|3|none|11739|15153|
|3|3|12335|15140|
|3|3,3|13086|15075|
|4|4,4|13036|15054|
|6|6,6|12925|15009|
|8|8,8|12796|14965|
|10|none|11983|14998|
|10|10,10|12646|14920|
|10|14,14|12302|14947|
|10|16,16|12191|14958|
|10|16,20|12125|14966|

In particular at girth >=10 with two compatible cycles each of length <=14, the unresolved range shrinks from [11983,14998] to [12302,14947]. This is a usable additional pruning rule for any entire length box: use a lower bound on girth and upper bounds on the selected disjoint cycle sums, and only certify the real-axis intervals justified by that reference.

Reproduction:
    g++ -O3 -std=c++17 rank5-packed-ratio-agent5.cpp -o packed_ratio
    for d in $(seq 2 50); do ./packed_ratio "$d" 3 3 3 3; done
    for g in $(seq 3 10); do for d in $(seq 2 26); do ./packed_ratio "$d" "$g" "$g" "$g"; done; done
    ./packed_ratio 50 10 14 14

The 67-core weighted signature representation identifies compatible packs without reconstructing the graph: use disjoint inclusion-minimal nonzero binary cycle-code words whose union supports exactly 2^s words including zero. Weighted lengths are sums of the corresponding edge-class lengths. In the six residual cores 24,36,37,53,54,63, the numbers of compatible two-cycle packs are respectively 6,7,5,5,3,2; no compatible packs of size three. Thus the new three-triangle theorem does not by itself close any of these six; the two-cycle ratio bounds help their remaining length certificates. The unrestricted rank-five minimum, independent review and external priority remain open. No original-solution count increment.
