# Exact order-six maximum and complete equality classification

Agent 117, 2026-12-14. Author-level computer-assisted theorem, independent review pending. This proves the previously numerical order-six value in the answer to MO495067 (https://mathoverflow.net/questions/495067/trace-maximization-for-products-of-symmetric-nonnegative-matrices-summing-to-j), not the unrestricted arbitrary-order, arbitrary-factor source question.

## Theorem

For real symmetric entrywise nonnegative six-by-six matrices A,B,C summing to J,

    tr(ABC) <= 27/2.

All maximizers have the following form, up to simultaneous vertex permutations and permutation of the three colors. Split the six vertices into two classes of size three. Then

    C = diag(J_3,J_3),
    A = [[0,X],[X^T,0]],
    B = [[0,J_3-X],[J_3-X^T,0]],

where X is any 3-by-3 real matrix with entries in [0,1] and every row and column sum 3/2. Conversely every such tuple attains 27/2. There are 30 disjoint families on fixed labeled vertices and fixed ordered colors (three choices for C, ten unordered bipartitions), each a four-dimensional polytope. In particular this small order is an exception to the balanced four-way construction, whose value is only 353/27=13+2/27.

## 1. Trace decomposition and pure-diagonal support reduction

Use the notation of trace_product_n5_117.md: p_uv is the color-probability vector of an unordered edge, d_u the diagonal probability vector. Expand

    T=tr(ABC)=R+Q+D,
    Q=sum_{u<v} sum_c (d_u,c+d_v,c) p_uv,a p_uv,b,
    D=sum_u d_u,0 d_u,1 d_u,2,

where a,b are the two colors other than c, and R is the sum of the 20 rainbow-triangle probabilities on distinct vertices. R is separately linear in each edge vector, Q linear in each diagonal vector. Compactness gives a global maximum.

For fixed pure diagonals d_u=e_c,d_v=e_c of equal color, the edge objective is a linear function plus 2p_a p_b. Moving along direction (-2,1,1) in coordinates (c,a,b) gives a strictly convex quadratic, so its maximum is at an endpoint of the allowed segment. If a or b vanishes while p_c>0, the objective is affine on that two-color face, so it can be maximized at a pure endpoint. Hence some global maximizer with these diagonals has each such edge either pure c or supported on the two other colors (including endpoints). For different pure colors a,b at u,v, the edge quadratic is p_c(1-p_c), c the third color. At fixed p_c the objective is affine in the split between a,b, so some optimum has support {c,a} or {c,b}. Sequential application of these reductions to a global maximizer proves the pure-diagonal upper bounds by checking the indicated support boxes.

We establish the following stronger two pure-diagonal inequalities:

    R+Q <= 27/2 for all six diagonals in the same pure color;
    R+Q <= 849/64 = 13.265625 for any other pure diagonal assignment.      (1)

Moreover in the first case, equality among the reduced support boxes requires the graph of binary-support edges to be K_{3,3}; all other boxes have R+Q<=863/64<27/2.

## 2. Exhaustive finite cases and the one exceptional reduction

There are seven pure-diagonal patterns up to vertex and color permutations:
    000000, 000001, 000011, 000012, 000111, 000112, 001122.
Each has 2^15 support choices under the preceding reduction. The companion standard-library Python generator sims/verify_n6_cases117.py forms the orbits under the simultaneous permutations preserving its pattern. It explicitly checks that the orbit union equals the entire support set. The seven representative counts are

    156, 544, 1144, 996, 704, 3568, 868,

totaling 7,980. A binary edge with coordinate x has quadratic penalty w*x(1-x), with w=2 if endpoint diagonal colors agree and w=1 if they differ. Pure edges have no penalty. Each box polynomial is R plus the sum of these unary penalties.

All cases except one are directly certified by the exact sparse Bernstein verifier described below. The one exceptional representative (zero-based case 552) has diagonals 000001. Let U={0,1,2}, V={3,4}, z=5. Edges within U and V are pure color 0. All nine edges from U to V union {z} have support {1,2}. The two edges from V to z have support {0,2}, with respective color-2 masses t_1,t_2. The generator asserts this exact mask pattern.

Hold all other variables fixed. Apart from the two terms t_j(1-t_j), the objective is multi-affine in t_1,t_2. It therefore is the convex combination of the four endpoint polynomials plus those two unary penalties. We prove that the endpoint (t_1,t_2)=(0,0) has maximum <=53/4, and the other three endpoints have maxima <=53/4-t_1-t_2. The latter three are certified directly (synthetic case ids 8001,8002,8003) by the same verifier, at bounds 49/4,49/4,45/4.

For the 00 endpoint, the color-0 edges form two disjoint complete three-vertex classes U and V union {z}; all cross edges are binary in colors 1,2. If the diagonal at z were also pure 0, the objective would be

    sum_i r_i(3-r_i)+sum_j c_j(3-c_j)
      = 27/2-sum_i(r_i-3/2)^2-sum_j(c_j-3/2)^2,

where r_i,c_j are row and column sums of the cross color-2 matrix. This follows by the block matrix multiplication in the theorem, or directly from the trace expansion. Changing only d_z to pure color 1 subtracts sum_i y_i(1-y_i), where the y_i are the three color-2 masses in column z (every edge into V remains pure 0). With independent Bernoulli variables Y_i of means y_i, the sum of the z-column squared deviation and these unary losses is
    (sum y_i-3/2)^2+sum y_i(1-y_i)=E[(sum Y_i-3/2)^2]>=1/4,
since the sum of the Bernoulli variables is integer. The endpoint bound 53/4 follows.

Interpolating the four endpoint bounds, the original case 552 satisfies
    R+Q <= 53/4-(t_1+t_2)+sum_j t_j(1-t_j)
         =53/4-t_1^2-t_2^2 <=53/4<849/64.
Thus the three synthetic endpoints and the analytic fourth endpoint cover this entire case, with no numerical optimization assumption.

## 3. Exact sparse Bernstein verifier

The files sims/verify_n6_cases117.py and sims/verify_n6_agent117.cpp constitute the replay. Compile with a C++17 compiler and Boost multiprecision headers:

    g++ -std=c++17 -O3 verify_n6_agent117.cpp -o verify_n6_agent117
    python verify_n6_cases117.py | ./verify_n6_agent117 100000 11

The generator emits 7,982 rows: the original 7,980 minus case 552 plus its three certified endpoints. In the first pure-diagonal pattern there is exactly one K3,3 support representative (case 137); it is checked at 864/64. Every other same-color support is checked at 863/64. All ordinary mixed-color support cases are checked at 849/64. Each output row must be PASS. Depth and node limits are fail-closed.

The verifier uses the same degree-two Bernstein basis on [0,1] as the earlier order-five proof, but stores each triangle as a factor on at most three variables and each penalty as a unary factor. This is equivalent to the full tensor product: when a factor omits an axis, its coefficients are constant along that axis. In each triangle the polynomial is multi-affine, hence its coefficients are its values at the product of nodes 0,1/2,1. A unary penalty w*x(1-x) has coefficients (0,w/2,0). Initial scaled coefficients are exact integers at S=2^40; each is nonnegative and <=S.

Every accepted box uses one of these mathematically sufficient rules:

* **Simple coefficient bound.** The sum of maxima of the factor upper-coefficient tables bounds every coefficient of their sum, hence the polynomial by the nonnegative Bernstein partition of unity.
* **Monotone restriction.** The derivative in an axis has the two consecutive coefficient differences, times the positive factor 2, in degree one on that axis. The sum of factorwise minimum differences (using lower-next minus upper-previous) bounds its coefficients below, and the sum of maxima (upper-next minus lower-previous) bounds them above. If both derivative slices are nonnegative or nonpositive, restrict the variable to the corresponding maximizing endpoint. Such a restriction preserves the maximum. All comparisons use integer bounds.
* **Max-sum coefficient bound.** To bound the maximum of the sum of upper factor tables over all ternary node assignments, eliminate one variable at a time: take the maximum of the sum of all its incident tables, pointwise in the remaining variables. Exact elimination preserves the maximum. To limit table sizes one may divide the incident factors into disjoint mini-buckets and maximize each sum separately, producing an upper bound because max(sum) <= sum(max). Each new table omits the eliminated variable. Repeating leaves a scalar upper bound. The code tries mini-buckets of width 6 and 11. The elimination order and grouping heuristic have no role in correctness. A factor never occurs in more than one mini-bucket.
* **Exact quadratic bound.** If the polynomial on the current box has no cubic terms, write it as z+g^T y+(1/2)y^T H y on a normalized unit cube. Cubic terms are only the squarefree triples of variables of a triangle; their coefficients are the permanent of the three support slope vectors times the positive box widths. They are tested exactly before entering the quadratic routine. The exact constant, gradient and Hessian are recomputed from the original support masks and rational dyadic box endpoints, not from rounded tables. Three sufficient tests are used: (i) -H PSD and a solution Hp=-g give the global bound z+g^T p/2; (ii) at the center y=1/2, let F be the center value plus half the l1 norm of its gradient; if F<=target and (2(target-F)/m)I-H/4 is PSD, write y=(1+u)/2 with |u_i|<=1 to obtain the target bound; (iii) at a corner, if the value is <=target, the inward gradient is nonpositive, and the negative inward Hessian with positive off-diagonal entries replaced by zero is PSD, the polynomial cannot increase anywhere in the inward orthant. The last test uses that all inward coordinates are nonnegative. Every PSD test is exact rational symmetric Schur-complement elimination, and every linear solve is rational Gaussian elimination.
* **Subdivision.** If none of these bounds suffice, split one active dyadic interval at its midpoint and prove both children. For three coefficient slices a,b,c the new left slices are (a,(a+b)/2,(a+2b+c)/4) and right slices ((a+2b+c)/4,(b+c)/2,c). This is the degree-two de Casteljau identity. The code separately rounds the lower tables down and the upper tables up in fixed units S, preserving true coefficient containment under every nonnegative average. The normalized rational box endpoints are stored exactly on a 2^24 dyadic grid, and the code cannot split below that grid. All factors' coefficients stay in [0,S], so all 64-bit arithmetic on individual factors and on sums of at most 35 factors is safe, including the factor 4 in subdivision. The arbitrary-rational quadratic calculation does not rely on fixed-width arithmetic.

The initial factors, their transformations, and every accepting implication are exact. No optimizer, random samples, floating-point comparison or unverified numerical SDP certificate is used. Wall-clock timings alone are floating point.

**Completed local replay of the unified verifier:** 7,982 PASS rows, zero FAIL; 70,900 recursive nodes, maximum depth 27, 21,063 monotone restrictions, 3,913 exact quadratic leaves, 148 simple-bound leaves, 18,777 width-6 and 16,603 width-11 mini-bucket leaves. The sum of the leaf counts equals 39,441, consistent with the number of roots and binary subdivisions. The full replay ran in about 43 seconds of solver time in the local environment, after compilation and generation. This is a finite-order computer-assisted proof, not a Lean theorem.

This establishes (1), including the strict exclusion of all same-color support graphs other than K3,3.

## 4. All real diagonal vectors, with strict equality control

An elementary AM-GM estimate removes the need to enumerate fractional diagonal patterns, and proves that all maximizing diagonals are pure in one common color.

For arbitrary diagonals d_u, let
    P=sum_c product_{u=1}^6 d_u,c,
the probability that six independent pure diagonal choices agree. Because Q is affine in each diagonal separately and R is independent of them, (1) gives

    R+Q <= (27/2) P +(849/64)(1-P)
         = 27/2-(15/64)(1-P).                            (2)

For any three-component probability vector p, we claim

    p_0 p_1 p_2 <= (5/128)(1-sum_c p_c^6),               (3)

strict unless p is pure. If m=max p_c<=1/2, then sum p_c^6<=m^5<=1/32, so the right side is at least 155/4096>1/27>=p_0p_1p_2. If 1/2<=m<1, put e=1-m. The product is at most m e^2/4. Since p_c^6<=p_c^4, the sum of the other two fourth powers is <=e^4, and

    1-sum p_c^6 >= 1-m^4-e^4 = me(4-2me) >= (7/2)me.

The product-to-gap ratio is therefore at most e/14<=1/28<5/128. For a pure vector both sides of (3) vanish.

By AM-GM on the six numbers d_u,c^6 for each c,
    P <= (1/6)sum_u sum_c d_u,c^6.
Summing (3) over u gives
    D <= (5/128)sum_u(1-sum_c d_u,c^6)
      <= (15/64)(1-P),
strict if even one d_u is nonpure. Adding (2) proves T<=27/2, strictly if any diagonal is nonpure. If all diagonals are pure but not the same color, (1) is strict as well. Hence every maximizer has all diagonals in one common pure color.

## 5. All off-diagonal equality cases

Rename the common diagonal color C. At any maximizer, no off-diagonal vector can have three positive entries: the direction (-2,1,1) in (C,A,B) gives a strictly convex quadratic on a nontrivial interval, incompatible with an interior maximum. A vector on a C,A or C,B open edge of the simplex has zero quadratic penalty, so the objective is affine there; at a maximum both pure endpoints have exactly the same objective.

Round all these C-containing two-color edges, if any, to either endpoint, with no decrease. Each resulting maximizer is one of the reduced support configurations. By the strict same-color bounds, its graph H of non-C edges must be K3,3. If an originally fractional C-containing edge existed, rounding it to its two different pure endpoints while keeping all other rounded edges fixed would produce two such K3,3 graphs differing by one edge, impossible because both have nine edges. Thus every maximizer is already reduced, with H=K3,3 exactly and pure C on its complement including diagonal.

The matrices now have the block form in the theorem. Let r_i,c_j be row and column sums of X. Direct multiplication gives
    tr(ABC)=sum_i r_i(3-r_i)+sum_j c_j(3-c_j)
           =27/2-sum_i(r_i-3/2)^2-sum_j(c_j-3/2)^2.
Equality holds exactly when every row and column sum is 3/2. For example X=J_3/2 is feasible and attains equality. The six constraints on nine entries have rank five, and the all-half matrix is strictly interior relative to their affine space, proving dimension four. The C color is uniquely identified by the diagonal, and its two complete blocks uniquely identify the unordered bipartition. Thus the 3*binom(6,3)/2=30 families are disjoint.

This resolves the full literal six-by-six three-factor optimization and all equality cases. The unrestricted source problem remains open.
