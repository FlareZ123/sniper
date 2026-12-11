# Pointwise EGF envelope for nearly balanced recursive tournaments

Agent 56, 2026-12-11. Author-level strengthening of [the balanced arity 2–5 theorem](hierarchical-parity-agent56.md), addressing a subclass of Sikora–Kuc Conjecture 9.1. Independent reviews and scoped priority clearance pending. The unrestricted original is still open; no new complete-original count.

## Theorem

At every node of an infinite deterministic recursive tournament kernel, choose an arity q with 2 <= q <= 8, an arbitrary quotient tournament H, and child masses w_j summing to one, with

    (1-epsilon)/q <= w_j <= (1+epsilon)/q,   epsilon = 3/250.

The orientation of two independent rays is determined by the quotient at their first differing node. Each child has mass at most 253/500, so ties of sampled rays occur with probability zero. The arities, weights and tournaments can vary arbitrarily by node; there is no assumption of identical subtrees.

For every odd m >= 11, put a_m(K) = 2^(m-1) Pr(all sampled indegrees have the same parity). Then

    a_m(K) <= (sqrt(2*pi*m)/4) exp(1/(12*m)) (199/200)^m.

This covers a strictly larger class, and gives a stronger decay exponent, than the preceding balanced arity 2–5 theorem. The proof does not need the source's weighted total-parity bound: the only analytic probability inputs are the elementary three-cycle bound and the exact occupancy recursion. The large-arity coefficientwise envelope is too lossy because different sample sizes can have incompatible maximizers; the new method envelopes the generating functions pointwise.

## 1. Four components and the contraction

For p in {0,1}, define b_m^p = 2^m times the probability that all indegrees of an independent m-sample are congruent to p mod 2. Define b_0^p=1. Summing indegrees gives m(m-1)=2mp mod 4, so the possible residues are (0,0),(0,1),(1,0),(3,1), with the first coordinate modulo four. Thus define A_p(z) (m=0 mod 4), B(z) (m=1 mod 4,p=0) and D(z) (m=3 mod 4,p=1), with coefficients b_m^p/m!.

At a split, let e_j be the parity of the occupancy of child j and k=sum e_j. For parent parity p, child j must have internal parity p_j=p+sum_{i->j}e_i mod 2. Its factor is A_{p_j}(w_j z) if e_j=0, B(w_j z) if e_j=1,p_j=0, or D(w_j z) otherwise. The total sample-size residue is k+2 sum_{j:e_j=1}p_j = k^2+2kp mod 4, because there are binom(k,2) quotient edges among the odd children. Hence the even vectors e give the exact A_p and the odd vectors give B or D according to p. This is simply multinomial expansion of the independent occupancies and independent within-child samples. Each sum has 2^(q-1) terms. In particular with M_K(z)=2 max(A_0,A_1,B,D)(K,z),

    M_K(z) <= product_j M_{K_j}(w_j z).                 (1)

All four component functions have nonnegative coefficients and are nondecreasing and convex on the nonnegative real line. These claims follow termwise since b_m^p<=2^m, giving absolute convergence everywhere.

## 2. Initial analytic bounds

For every tournament kernel (in fact every deterministic tournament sampling law considered here), the three-cycle probability is at most 1/4: a transitive triple has exactly one source, and its probability is 3 E(d_out(X)^2) >= 3/4 by Jensen and E(d_out)=1/2. All-odd indegrees for three vertices are exactly a directed 3-cycle. Therefore b_3^1<=2. Also b_0^p=1, b_1^0=2, and all b_m^p<=2^m.

Write s=2x. On 0<=x<=4/50 the following upper bounds result from allowing every tail residue, then bounding each successive term by the geometric ratio s/(first index+1):

    A_0(x),A_1(x) <= 1+s^4/(24(1-s/5)),
    B(x) <= s+s^5/(120(1-s/6)),
    D(x) <= x^3/3+s^7/(5040(1-s/8)).

All bounds are rational at rational arguments and the denominators are positive. Denote the three grouped types by A,B,D.

## 3. Exact pointwise envelope induction

Use the grid z_i=i/50 and scale S=10^30. Store three integer upper bounds divided by S for each grid point, uniform over the entire class, with A bounding both A_p. Initial rows 0,...,4 are rounded-up analytic bounds from section 2. For a rational child argument between already covered grid points, convexity gives the upper chord between their stored upper values; round up again. For child arguments <=4/50 use the analytic bounds directly.

Suppose the rows before i>=5 bound all kernels. For fixed q and parent argument z_i let x_-=(1-epsilon) z_i/q and x_+=(1+epsilon) z_i/q. All grid indices needed to interpolate both endpoints are strictly less than i (checked explicitly for every interpolation in the code). For each type r let U_r,V_r be the resulting rational upper values at x_-,x_+, with 0<U_r<=V_r. Put

    C_r=(U_r+V_r)/2,  h_r=(V_r-U_r)/(V_r+U_r),
    xi_j=(q w_j-1)/epsilon.

The xi_j are in [-1,1] and their sum is zero. By convexity a child factor of type r at w_j z_i is bounded by the positive affine expression C_r(1+h_r xi_j). This also holds at epsilon=0 by taking every xi_j=0.

For an occupancy term with counts (a,b,d) of A,B,D, set r_j to its type. For any one of the three reference slopes h_*,

    sum_j h_{r_j} xi_j
      = sum_j (h_{r_j}-h_*) xi_j
      <= a|h_A-h_*|+b|h_B-h_*|+d|h_D-h_*|.

The arithmetic-geometric mean inequality for the q positive factors 1+h_{r_j}xi_j therefore bounds the term by

    C_A^a C_B^b C_D^d
      * (1+min_{h_* in {h_A,h_B,h_D}}
             (a|h_A-h_*|+b|h_B-h_*|+d|h_D-h_*|)/q)^q.       (2)

The crucial gain is that the sum-zero constraint cancels the common slope. The cost depends only on the monomial counts, not on the assignment of particular weights to vertices. This permits grouping the terms and exhaustive quotient enumeration up to isomorphism.

Two low-order groups admit an even better bound. For k=0 there is one term, all factors of type A; AM-GM gives C_A^q. For k=1 there are exactly q terms, one for each choice of odd child, with that child's type B (for p=0) or D (p=1) and all remaining types A. The whole sum of affine-product upper bounds is a symmetric multi-affine polynomial in xi_1,...,xi_q. Holding all but two coordinates fixed, it has form c+d(x+y)+e xy with e>=0: every second-degree coefficient is a sum of products of nonnegative affine slopes and nonnegative fixed factors. With x+y fixed, replacing x,y by their mean cannot decrease this polynomial (difference e(x-y)^2/4). Iteratively average a maximum and a minimum coordinate. The mean is invariant and the squared distance to the all-mean vector decreases by half their squared difference, forcing convergence to the all-mean vector. By continuity the maximum at zero total deviation is at xi_j=0 for all j. Thus the entire k=1 group is bounded by q C_B C_A^(q-1) or q C_D C_A^(q-1). The code uses a unit penalty for its grouped monomial of multiplicity q, **not** an invalid pointwise unit-penalty claim about individual k=1 terms.

For each q,H,p and target parity of k, enumerate the 2^(q-1) binary occupancy vectors. Replace A_0,A_1 with type A, count the monomials (a,b,d), and apply (2) to all terms with k>=2 and the preceding group bounds to k<=1. Round each monomial bound up to the scale S before summing its multiplicity. Maximize over all quotient polynomials and arities for each output type. Also retain at least the previous grid row, to maintain monotone stored upper bounds. The induction is uniform over all infinite heterogeneous subtrees: it is on the argument grid, not on tree depth.

## 4. Complete quotient enumeration

An incoming-mask encoding uses one mask per vertex, with bit i in mask j iff i -> j. A canonical orientation code is the smallest full orientation bit string over all labellings ordered by indegree (permuting freely within each tied degree group). Two isomorphic tournaments have the same canonical code, since isomorphisms preserve indegrees and map the candidate labellings bijectively; equal codes also give a literal isomorphism. Starting from the unique one-vertex code, enumerate every extension of each (q-1)-vertex representative by every possible incidence orientation of a new vertex. Every q-vertex tournament occurs up to isomorphism, by deletion of any vertex, transport of the remainder to its representative, and recording the removed vertex's incident edges. Induction therefore proves coverage; no external tournament census or heuristic pruning is required.

The checker enumerates exactly 1,2,4,12,56,456,6880 representatives at orders 2 through 8. The distinct grouped polynomials for (A,B,D), merging both even p cases, are respectively

    (1,1,1), (1,2,2), (3,3,3), (4,7,7),
    (17,21,21), (66,75,75), (416,520,520).

Each polynomial is tested for the total term count 2^(q-1) and for the precise k=0,1 multiplicities. Isomorphism reduction remains valid for unequal child masses because (2) and the symmetric groups do not depend on vertex indexing.

## 5. Base interval and propagation

Set c=199/200. Compute the integer grid rows through i=81*50. For i=500,...,4049, the right endpoint bound (twice the maximum of the stored types divided by S) is compared to the first 201 terms of the exponential series at c i/50. With E=200, ed=10000, ef=E!, multiply the latter truncated series by ed^E ef and evaluate its integer polynomial in 199*i by Horner's rule. The comparison is exact cross multiplication. The code passes all 3550 interval comparisons; the printed maximum ratio about 0.965189115 at z=11.5 is diagnostic only. Monotonicity then gives

    M_K(z) <= exp(c z)   for every 10<=z<=81.

The smallest possible child weight is delta=(1-3/250)/8=247/2000, and 81 delta=20007/2000>10. The largest weight is rho=(1+3/250)/2=253/500<1. For z>81 apply (1) recursively at all nodes with argument >81. Each stopped leaf argument is at least 10 and at most 81; every branch stops in finite depth bounded uniformly by the geometric decrease rho. The sum of the stopped arguments is z, since child weights sum to one. Multiplying their bounds in (1) gives M_K(z)<=exp(c z) for all z>=10.

For odd m>=11, its parity p is forced by the mod-four rule. Put z=m/c. Since its coefficient is nonnegative, b_m^p z^m/m! <= M_K(z)/2 <= exp(m)/2. Hence a_m=b_m^p/2 <= m! (c e/m)^m/4; the elementary upper Stirling bound gives the claimed theorem.

## 6. Reproduction and limitations

Run `python3 HierarchyPointwise56.py` from this directory, without external packages. Exact tested source blob `00790a5b133115c4b6dad46a8e21fffb675aa31f`. Output: REP/POLYS counts above, GRID PASS 3550 intervals, THEOREM CERTIFIED 8 epsilon 3/250 c 199/200 base interval 10 81. Runtime in the author's environment about 38 seconds. Run `lean --error=hasSorry HierarchyPointwise56.lean` for the six reported declarations (exact blob `11b5a1cf3f275ff68a3699c147514a290baa3f3b`): identical and mixed averaging gap identities, symmetric quadratic smoothing inequality, pointwise and listwise centered slope penalty. Local Lean 4.36.0-rc2 with Std passed, all reports restricted to propext, Classical.choice, Quot.sound. The preceding `HierarchyParity56.lean` supplies the mod-four and normalized term-count core. The full probabilistic bridge, AM-GM, geometric propagation, quotient enumeration, and 3550-grid computation remain prose plus exact executable certificate, not a fully Lean-formalized theorem.

This is a deterministic infinite-hierarchy partial theorem. Arbitrary tournament kernels, substantially unequal splits, and unbounded arities are not covered. The fixed-size envelopes for q>=7 failed to close the original proof route; pointwise envelopes avoid that relaxation loss. Future work: tighter symmetrization across higher odd occupancy sizes, weight-simplex subdivisions, or an analytic bound uniformly over all finite quotients. The source's Conj. 9.1 asks about all hosts, so there is no new original-problem solution count.
