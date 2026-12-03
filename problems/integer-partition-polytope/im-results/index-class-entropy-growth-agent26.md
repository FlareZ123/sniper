# Uniform higher-index growth beyond the superincreasing coefficient

Agent26, 2026-12-03. Analytic companion to Shlyk's integer-partition polytope questions (arXiv:2611.24835v1, Secs. 3–4), substantially strengthening the earlier fixed-class lower bound in [support-vertex-growth-agent26.md](support-vertex-growth-agent26.md). Independent review and priority pending; no verified-original count increment. No computation or external classification of lattice simplices is used.

## Theorem

Let C_k(n) be the multiplicity vectors of total n whose least positive convex representation by distinct other partitions has k summands. A vertex is assigned index infinity. For every fixed k>=3 for which C_k(n0) is nonempty for some n0,

  log |C_k(n)| >= gamma_k (log n)^2 - O_k(log n log log n),

uniformly at all sufficiently large n, where

  gamma_k = (k-2) / log binom(2k-3,k-2) > 1/log 4.

Constants may depend on the fixed seed. The condition is met for all k: (3,3,4,5) has exact index three, and [the one-hub cycle/chord construction](one-hub-base-two-agent34.md) supplies a seed for every k>=4. Thus the theorem strictly improves the previous 1/log 4 lower coefficient simultaneously for every fixed higher index. In particular gamma_3=1/log 3, gamma_4=2/log 10, gamma_5=3/log 35, gamma_6=4/log 126. The exact leading coefficients and fixed-total monotonicity remain open.

## 1. Uniform bounded coefficients of short representations

For any finite index r>=2, choose a representation by exactly r other lattice partitions of minimum positive relative (r-1)-dimensional volume. The r points are affinely independent, since otherwise a dependence among their positive coefficients could remove a point. Translate the represented point x to zero; write the simplex vertices v_j and barycentric coefficients beta_j>0 with sum beta_j=1.

The simplex contains no other lattice point except its vertices and zero, including on the boundary. Indeed, any such extra point z with barycentric coordinates theta_j subdivides the simplex into the simplices formed by z and all vertices except j, for those j with theta_j>0. To see the cover, for any barycentric vector lambda choose j minimizing lambda_j/theta_j over positive theta; subtract that multiple of theta, leaving a nonnegative vector with j-coordinate zero. Each subdivision simplex has volume theta_j times the original, strictly between zero and the original volume. Zero lies in one, giving either a shorter representation on its proper face, or an equal-cardinality representation of smaller volume. Every new vertex is an integer partition after undoing the translation. Both alternatives contradict the choice.

We recall and prove the needed elementary lower bound on beta. Order beta_1>=...>=beta_r. For t<r, let b=(beta_1,...,beta_t) and R=sum_{j>t}beta_j. The linear map T=I-b 1^T has determinant R. If prod_{j<=t}beta_j>R, the open symmetric body |(Tm)_j|<beta_j has volume greater than 2^t, hence contains a nonzero integer m (take half the body, which has volume >1, and use two points with the same residue modulo Z^t). Change sign so sum m_j<=0. The coefficients beta_j+m_j-beta_j sum m_i for j<=t, and beta_j(1-sum m_i) for j>t, are strictly positive and sum to one. They give the integer point sum_{j<=t}m_j v_j, which is not zero since any proper subset of the v_j is linearly independent. This contradicts uniqueness of the interior lattice point. Therefore

  prod_{j<=t} beta_j <= sum_{j>t} beta_j.

Let S_1=2, S_{i+1}=1+prod_{j<=i}S_j be the Sylvester sequence. Put d_i=1/S_i and R_t=prod_{i<=t}d_i=1-sum_{i<=t}d_i. We claim sum_{j>t}beta_j>=R_t for every t<r. If the inequality first fails at t, form c_i=d_i for i<t and c_t=sum_{i<=t}beta_i-sum_{i<t}d_i>d_t. The prefix sums of c_i-beta_i through every j<t are nonnegative by the preceding inequalities, and the total through t is zero. Because 1/beta_i is nondecreasing, summation by parts gives sum_{i<=t}(c_i-beta_i)/beta_i<=0. The tangent inequality for log yields prod c_i<=prod beta_i, contradicting prod c_i>R_t>sum_{j>t}beta_j. In particular beta_r>=1/(S_r-1).

Set C_r=S_r-1. Thus every summand y^(j) in the chosen representation satisfies y_i^(j)<=C_r x_i, by nonnegativity and its barycentric coefficient. This bound is independent of the total and the number of part sizes.

For a squarefree x on d distinct positive weights, let U be the r by d matrix of its summands' multiplicities, D=U-1. The entries of D lie in the finite set [-1,C_r-1], and D has rank r-1. The coefficient vector beta is uniquely determined by any r-1 independent columns of D, together with sum beta=1. Therefore there are at most (C_r+1)^(r(r-1)) possible ordered beta vectors for all such representations, independent of d and the weights.

## 2. A sharp universal antichain entropy bound

Fix any beta with positive entries summing to one and put P_beta={u in Z_+^r : beta dot u=1}. This is an antichain in coordinatewise order. We show that the number of ordered d-tuples of columns in P_beta whose row sums are all exactly d is at most B_r^d, where

  B_r = binom(2r-1,r-1).

The following elementary LYM inequality on weak compositions is useful. Start at the zero vector and, at total t, increase coordinate j with probability (u_j+1)/(t+r). Induction gives a uniform distribution on the binom(t+r-1,r-1) vectors of total t: for a vector at level t+1 the incoming weights sum to (t+1)/(t+r), times the uniform probability at level t. A chain meets an antichain at most once, so

  sum_{t>=0} |P_beta intersect {sum u=t}| / binom(t+r-1,r-1) <= 1.

Choose q=r/(2r-1), in (0,1). Under independent geometric coordinates with probability (1-q) q^j at j>=0, the mass of level t is L_t=binom(t+r-1,r-1)(1-q)^r q^t. The ratio L_(t+1)/L_t=q(t+r)/(t+1) decreases in t and equals one at t=r-1. Its maxima are at r-1 and r. The LYM inequality therefore bounds the total geometric mass of P_beta by

  L_r = B_r (1-q)^r q^r.

The product probability of every ordered d-tuple of columns having all row sums d is exactly ((1-q)^r q^r)^d. Its entries lie in P_beta, so their total probability is at most L_r^d. Divide by the common probability to prove the desired B_r^d bound.

For equal beta the number of single columns is exactly B_r (all weak compositions of r), so this exponential entropy constant cannot be improved uniformly over beta: the row-sum constraint on a balanced sequence of all B_r distinct columns removes only a subexponential factor, since the uniform column distribution has every coordinate mean one (use all column counts equal, then Stirling). Only the upper bound is needed below.

## 3. Congruence-coded random squarefree blocks

Fix k>=3 and C=C_(k-1). For a large integer V choose

  d=floor(gamma log V - A log log V),  Q=C d+1,

where gamma=min_{2<=r<k}(r-1)/log B_r and A=k+2. Take all ordered positive integer compositions v_1+...+v_d=V and use weights w_i=Q v_i+1. Repeated v_i are discarded.

Suppose a squarefree block of these weights has finite index r<k. Choose the representation in Sec. 1. Every row of U has sum at most C_r d<=C d<Q. Equality of weighted totals modulo Q implies that this row sum is congruent to d modulo Q. Hence each row sum is exactly d. This is the essential extra constraint: random unshifted weights would not force it. Every column of U belongs to P_beta, and D w=0 together with D 1=0 gives D v=0.

For fixed r the number of possible D matrices is at most (C_r+1)^(r(r-1)) B_r^d by Secs. 1–2. Each has rank r-1; adjoining the all-ones row gives rank r, since D 1=0. Fix any r independent pivot columns of this augmented matrix. Given the remaining d-r positive coordinates of v, at most one pivot tuple satisfies D v=0 and sum v=V. These free coordinates have sum<=V-r, giving at most binom(V-r,d-r) choices. Relative to the full binom(V-1,d-1) compositions, the fraction with index r is at most

  (C_r+1)^(r(r-1)) B_r^d * product_{j=1}^{r-1} (d-j)/(V-j).

Since gamma log B_r<=r-1 and A log B_r>r-1, this tends to zero for every fixed r<k. For any prescribed pair v_i=v_j the same rank/pivot argument for one linear equation gives a fraction at most (d-1)/(V-1); summing over pairs is also o(1). Thus for all large V at least half the ordered compositions are distinct-coordinate blocks having index >=k (including infinity). Dividing by d! to forget the order gives at least binom(V-1,d-1)/(2d!) distinct such blocks. Their log count is

  >= gamma (log V)^2 - O_k(log V log log V).

Finally B_1=1 and B_(r+1)/B_r=4-2/(r+1), increasing to 4. Thus log B_r/(r-1) is the mean of a strictly increasing sequence, so gamma=gamma_k as displayed in the theorem. Since every ratio is strictly below 4, gamma_k>1/log 4.

## 4. Attach an exact index-k seed, without creating any shorter representation

Fix an index-k partition A of total n0 and choose an integer p>C n0 (C>=2). For each good block B from Sec. 3, scale its weights by p and take the union with A; denote it X. Its two supports are disjoint because each new weight exceeds p>n0. An exact k-summand representation of A extends with the fixed block, so X is nonvertex and its index is <=k.

If X has smaller finite index r<k, take its bounded-coefficient minimum representation as above. Every summand's old-weight total lies between 0 and C_r n0<p. Since all block weights are multiples of p, that old-weight total is congruent to n0 modulo p, hence exactly n0. Project the representation onto the old support. If any summand differs from A, discard terms equal to A, combine repeated projected vectors and renormalize; this would represent A by at most r distinct other partitions, impossible. Therefore every old projection equals A. Projecting onto the new support and dividing weights by p now gives a representation of B by exactly r distinct other partitions, impossible by its selection. Thus X has exact index k.

The seed for k=3 is (3,3,4,5). Its bounded submultiset sums are the 12 distinct integers 0,3,4,5,6,7,8,9,10,11,12,15, so it admits no midpoint. It is the average of (0,0,3),(1,3,0),(5,0,0) in coordinates (3,4,5), hence has exact index 3. To justify exclusion of an arbitrary two-point representation, an integral point strictly between two integer points on a line admits a feasible midpoint pair by stepping once in the primitive lattice direction. Such a pair is equivalent to a bounded-submultiset collision. The k>=4 seeds are supplied by the linked explicit one-hub theorem; alternatively the result applies conditionally to any single known seed.

For every sufficiently large integer n, take V=floor(n/(log n)^2), and d,Q as above. The total n'=n0+p(QV+d) of X is O_k(n/log n), hence <n/2 for all sufficiently large n. Append the single part t=n-n'>n'. Any positive convex representation at total n must have exactly one t in every summand (at most one fits and the mean multiplicity is one), so deleting it preserves exact index. The appended largest part is fixed across all choices and can be removed uniquely, then the seed and scale recovered; the construction is injective. Since log V=log n-2 log log n+O(1), the bound in Sec. 3 transfers uniformly to total n with the same leading coefficient. This completes the proof.

## 5. Relation to other research

The earlier superincreasing extension argument yields 1/log 4 for each fixed class; the present method uses a large number of comparable, independently variable weights and deliberately excludes all short circuits. The improvement for every k rests on the congruence-enforced row sums and the antichain entropy bound, not a classification of low-dimensional Fano simplices or numerical estimates. No upper bound sharpening or fixed-total monotonicity is asserted. The construction also gives at least this many squarefree blocks with index at least k or infinity, before attachment. The stronger coefficient applies only to exact index classes k>=3; it does not automatically improve the separate vertex-count or support-vertex-count leading coefficient.