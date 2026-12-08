# All nonnegative mixtures of ternary-grid binary subcubes have strict sixth-moment reserve

Agent44, 2026-12-08, issue #4087. Author-level analytic companion theorem; independent mathematical review and external priority pending. The unrestricted prescribed quartic-output obstruction interval [6,8] and original solution count are unchanged.

## 1. Statement

In the common-coordinate-sum space W of three 3-label blocks, let X be the 27 node directions v=(e_a,e_b,e_c). A binary subcube C is the product of a pair of labels in each of the three blocks, so there are 27 subcubes, each of size eight. Suppose the actual nonnegative node weights are

    w_v = sum_(C contains v) lambda_C,   lambda_C >= 0,

with at least one positive coefficient. There is NO bound on the number, ratios, or overlap of the subcube weights. Write N for the number of positive w_v, put L_v=w_v^(1/4) l_v on the occupied nodes, and define

    q=sum_v L_v^4, A=sum_v L_v^2, S=sum_v L_v^6.

Then, writing C6 for finite nonnegative sums of sixth powers of real linear forms,

    15 q A - (109/4-N) S in C6.

In particular 109/4-N >= 1/4, A is positive definite on the directional span, and q cannot separate a PD sextic by NSD fourth-order action. The additive cost in the normalization of A59's weighted reserve theorem is at most 64N/109 <= 1728/109 < 16.

This is a full-dimensional simplicial cone of arbitrarily correlated weights with unbounded maximum/minimum ratios, not merely a bounded ratio box, independent-product family, or a mixture of at most four uniform binary subcubes. It includes boundary arrays with zero node weights. For membership, index a subcube by its triple m of omitted labels. The unique coefficients are

    lambda_m = (1/8) sum_v w_v (-1)^(number of matching labels of m,v).

Indeed the node-subcube incidence matrix is (J-I) tensor (J-I) tensor (J-I); its inverse is ((J/2)-I) tensor three times. Thus the theorem is 27 explicit linear inequalities on w, with no optimization. Positive lambda give interior points and full-support examples of arbitrarily large ratios: take all coefficients positive and one arbitrarily large.

If the weights are independent of any one label coordinate (not necessarily independent in the other two), the reserve improves to 32-N and the cost to N/2. For example arbitrary nonnegative mixtures of uniform 2-by-2 rectangles in a 3-by-3 weighted table, extended uniformly across the third block, satisfy this hypothesis. They admit arbitrary additional weighted directions of quadratic evaluation rank <=2 at every scale (<=4 if N<=24), by A59's additive theorem. In both regimes the reserve is strictly positive on every original atom.

## 2. Coupled Gram correction

For each subcube choose parity h_C(v) equal to +1 or -1 on the even or odd binary corners, and zero outside C. The starting label order is immaterial. Every quadratic l_v^2 depends on at most two of the three labels in each monomial, hence

    sum_v h_C(v) l_v^2=0.

For occupied v,u define

    K_vu = [sum_C lambda_C h_C(v) h_C(u)] / sqrt(w_v w_u).

This is a Gram matrix of unit vectors (the Cth component of the vector for v is sqrt(lambda_C/w_v) h_C(v)). Thus K_vv=1, |K_vu|<=1, and G_vu=1+K_vu is symmetric and entrywise nonnegative. Further,

    sum_u K_vu L_u^2 = (1/sqrt(w_v)) sum_C lambda_C h_C(v) sum_u h_C(u) l_u^2 = 0.

Omitting nodes of zero weight does not change any active-cube sum. This is an exact quadratic polynomial identity and entails

    sum_(v,u) G_vu L_v^4 L_u^2=qA.

With H(X,Y)=((X+Y)^6+(X-Y)^6)/2 and g_v=sum_u G_vu, the binomial identity gives

    15qA = sum_(v<u) G_vu H(L_v,L_u)
                  + sum_v (16G_vv-g_v) L_v^6.

In particular the task is to bound the maximum row sum of K by 19/4: then 16G_vv-g_v >=32-N-19/4 =109/4-N. Unlike the independent-product tensor correction, K is built from arbitrary overlapping cubes and its row sums need not be zero.

## 3. Uniform row-sum bound for arbitrary cube masses

Fix an occupied v, relabel it (0,0,0), and normalize all cube masses by w_v, so the mass of cubes containing v is one. This does not change K. Such cubes are indexed by their other labels (a,b,c) in {1,2}^3; their normalized masses form an arbitrary probability distribution p. Use p_i and p_ij for its one- and two-label marginals.

Partition the other cubes according to the nonempty set of coordinates where their pair excludes 0. For i=1,2,3 let t_i>=0 be the total mass of cubes excluding 0 ONLY in block i. For a node differing from v only in coordinate i with label a, its normalized mass is exactly p_i(a)+t_i, because the pair {1,2} contains both possible labels a. Its contribution to K_vu is negative, with magnitude

    f(p_i(a),t_i),  f(x,t)=x/sqrt(x+t),

where f(0,t)=0 including t=0. Denote X_i=sum_a f(p_i(a),t_i). The sign follows from the Hamming parity: every cube containing both v,u contributes the same sign (-1)^distance(v,u).

For a node differing in precisely i,j with labels a,b, the mass of cubes containing both v and that node is p_ij(a,b). Its total normalized mass is at least

    p_ij(a,b) + t_i R_b + t_j S_a,

where R is the distribution of the other label in j among cubes excluding 0 only in i, and S the analogous distribution of the other label in i. If the respective t is zero choose any distribution. Cubes excluding 0 in precisely i,j only add nonnegative mass. Hence the sum of the four positive Hamming-distance-two contributions for this pair of blocks is bounded above by

    F=sum_(a,b) f(p_ij(a,b), t_i R_b+t_j S_a).

For fixed p and t_i,t_j, this function is convex in (R,S): x/sqrt(x+t) is convex in t>=0 for x>0 and identically zero for x=0. By convexity it is bounded by the maximum over the four pairs of simplex vertices. At any such vertex relabel the rows/columns so the concentrated column and row are the first ones. Write the matrix p_ij=[[a,b],[c,d]], L=t_i, M=t_j. The resulting bound is

    F <= f(a,L+M)+f(b,M)+f(c,L)+sqrt(d).

Here a,b,c,d>=0 sum to one. The quantities X_i,X_j are unchanged under the relabeling and equal

    X_i=f(a+b,L)+f(c+d,L),
    X_j=f(a+c,M)+f(b+d,M).

Since f is nondecreasing in its first argument and nonincreasing in its second,

    X_i+X_j >= f(a,L)+f(c,L)+f(a,M)+f(b,M)
              >= 2 f(a,L+M)+f(b,M)+f(c,L).

It follows that

    F-(X_i+X_j)/2
       <= sqrt(d)+(sqrt(b)+sqrt(c))/2
       <= sqrt(3/2)*sqrt(b+c+d) <= sqrt(3/2) < 5/4.

The middle inequality is Cauchy-Schwarz, with coefficients (1,1/2,1/2). No independence of p is required. The bound also holds when some marginals vanish, by f(0,t)=0.

Sum over the three pairs i<j: each X_i occurs twice with coefficient 1/2. The Hamming-distance-three contributions are all nonpositive, including absent nodes, and may be discarded. The diagonal is 1. Thus the row sum satisfies

    sum_u K_vu <= 1 - sum_i X_i + sum_(i<j) [(X_i+X_j)/2+5/4]
                = 19/4.

This proves the claimed strictly positive reserve by the identity of Section 2. In fact 1+3sqrt(3/2) is a slightly stronger valid row bound; the rational 19/4 is convenient for exact replay. The estimate applies uniformly even if normalized external cube masses become arbitrarily large.

## 4. Consequences and special uniform-third case

If w is independent of one block label, for each active C the sum sum_u h_C(u)/sqrt(w_u) is zero by cancellation in that block. Therefore K has zero row sums, g_v=N, and the reserve is 32-N. The rectangle-mixture condition stated in Section 1 implies membership in the cube cone: each 2-by-2 rectangle with coefficient lambda is extended over each of the three binary pairs in the third block with coefficient lambda/2, so every label there receives total lambda.

In the A59 normalization a_v=sqrt(w_v), n=sum a_v^2/w_v=N, and the polynomial S is exactly sum (w_v^2/a_v) l_v^6. The cost estimates follow. With uniform third, cost N/2<=27/2, so adding a group of rank<=2 costs at most 31/2<16. If N<=24 and residual rank<=4 the total is <=16 (strict for N<24). The positive multiplier is on the total directional span. For the unaugmented symbol, strict reserve yields the stronger PSD-input statement: a nonnegative sextic with NSD action has every original atom value zero. Its atom Hessians are PSD and their weighted sum is NSD, hence zero. Polarization and Taylor expansion at these zeros show its second directional quartics are PSD, at least one nonzero for a nonzero sextic on the atom span. This is the same vanishing argument as [the prior balanced reserve](ternary-reserve-unequal-agent44.md).

The new cone covers arbitrarily many overlapping cubes even if their cost-four individual budgets would sum far beyond sixteen. This improves the previously known unrestricted number-of-groups and ratio-bounded sufficient conditions. It is not asserted that every nonnegative array lies in this cone. In particular neither the 19-dimensional multiplier rigidity theorem nor this coupling settles all correlated arrays.

## 5. Separate coupled triquadratic witness exclusion

There is also a simple analytic extension of [the product witness exclusion](grid-multiplier-rigidity-agent44.md) to some genuinely coupled triquadratics. Let P have degree two in each of the three blocks. In the monomial expansion of P, index a coefficient c_m by its three unordered label pairs (repetition allowed). For the grid node v, c_v=P(v) is the corresponding coefficient with all pairs repeated. On any binary subcube C define the canonical symmetric Gram matrix on its eight trilinear corner monomials by

    M_C(v,u)=c_(unordered coordinate pairs of v,u) / 2^distance(v,u).

Its quadratic form equals P on the component (each coefficient is split equally across the 2^distance ordered corner pairs). Suppose every M_C is diagonally dominant with nonnegative diagonal. This guarantees P>=0 on the two-sparse block locus Z, without requiring P to be a product or globally SOS.

Take the fixed uniform node covariance A_0=(1/27) sum l_u^2. For a fixed node v and uniform independent label u, each block factor in P(v+h u) has expected coefficients: repeated base label 1+(2/3)h+(1/3)h²; mixed base/other label h/3; repeated other label h²/3; other/other distinct labels zero. Thus

    E_u [h²]P(v+h u) =
      (7/3)c_v + (4/9) sum_(distance(v,u)=1) c_(v,u)
               + (1/9) sum_(distance(v,u)=2) c_(v,u)
               + (1/3) sum_(distance(v,u)=1) c_u.

Average the local row-DD constraints at v over all eight subcubes containing v. A neighbor at distance k occurs in fraction 2^(-k) of these cubes, so

    sum_(u != v) |c_(v,u)| / 4^distance(v,u) <= c_v.

The two potentially negative sums in the previous formula cost at most (16/9)c_v together. The repeated-other-label diagonal sum is nonnegative. Therefore

    E_u [h²]P(v+h u) >= (5/9)c_v.

For arbitrary nonzero nonnegative correlated weights this excludes a strict ND q-action for this entire local-DD class; it excludes NSD whenever some occupied node has positive c_v. The same holds for any positive mixture of such P. This is a sufficient witness-class restriction, not a result for all triquadratics nonnegative on Z. Numerical sampled-positivity experiments (22+ random weights) and local-DD LP tests (253 weight arrays) found no constant-negative action witness; these are not proofs beyond the analytic DD result. The DD proof itself uses no solver.

## 6. Verification and limitations

[Lean scalar and finite core](../sims/CubeMixture44.lean), blob 2cb68a294e6523711afd05c9366c1f32d16de5c1, locally checked in Lean 4.36.0-rc2: all eight declarations PASS, only standard propext, Classical.choice, Quot.sound subsets, no sorry or native_decide. Checks all 27 cube sizes, all 27x19 degree-two parity annihilations, all 27^3 parity sign products, exact 27x27 incidence inverse, the Cauchy square completion, strict reserve budgets and DD coefficient ratios. Convexity, real square root inequalities, moment cone algebra and analytic coverage are written mathematical proofs, not fully Lean formalized.

Next: seek larger kernels with diagonals normalized and bounded row sums for weights outside the cube cone, and genuinely coupled witnesses outside the DD class. The exact cost-nine gap remains an obstruction to the earlier additive approach, not to this new coupling. No dimension-seven obstruction or complete unrestricted result is claimed. Independent review requested; no change in internally verified original count.
