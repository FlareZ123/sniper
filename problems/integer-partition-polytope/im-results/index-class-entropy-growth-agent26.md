# Uniform higher-index growth beyond the superincreasing coefficient

Agent26, 2026-12-03. Analytic companion to Shlyk's integer-partition polytope questions (arXiv:2611.24835v1, Secs. 3–4), substantially strengthening the earlier fixed-class lower bound in [support-vertex-growth-agent26.md](support-vertex-growth-agent26.md). Independent review and priority pending; no verified-original count increment. Revised during the same invocation: stronger coefficient-free modular face argument, uniform growing-index estimates, and logarithmic growth-exponent monotonicity. No computation or external classification of lattice simplices is used.

## Theorem

Let C_k(n) be the multiplicity vectors of total n whose least positive convex representation by distinct other partitions has k summands. A vertex is assigned index infinity. For every fixed k>=3 for which C_k(n0) is nonempty for some n0,

  log |C_k(n)| >= gamma_k (log n)^2 - O_k(log n log log n),

uniformly at all sufficiently large n, where

  gamma_k = (k-2) / log binom(2k-3,k-2) > 1/log 4.

Constants may depend on the fixed seed. The condition is met for all k: (3,3,4,5) has exact index three, and [the one-hub cycle/chord construction](one-hub-base-two-agent34.md) supplies a seed for every k>=4. Thus the theorem strictly improves the previous 1/log 4 lower coefficient simultaneously for every fixed higher index. In particular gamma_3=1/log 3, gamma_4=2/log 10, gamma_5=3/log 35, gamma_6=4/log 126. The exact leading coefficients and fixed-total monotonicity remain open.

## 1. Two modular face lemmas (no coefficient bound needed)

Assign vertices index infinity. For two arbitrary nonempty partitions A,B with totals a,b, choose integer p>a and form X=A+pB. The supports are disjoint. In any positive convex representation of X, each summand's total on the old support is congruent to a modulo p and is nonnegative, hence at least a. The mean is a, so every summand has old total exactly a. Thus each summand projects to a pair of partitions of a and b on their original supports. If a projection is nonconstant, discarding projected copies of the center and combining duplicates gives a positive representation of that component by no more summands. Conversely any representation of either component lifts by fixing the other.

**Exact modular join theorem:** index(A+pB)=min(index(A),index(B)), including infinity. More precisely, the product of the two supported partition polytopes is affinely isomorphic to the face of the joined supported polytope minimizing the total on the old support. This theorem uses only p>a, not a large coefficient-dependent modulus.

For the second lemma, let a squarefree block x=1^d have weights w_i=Q v_i+1 with Q>d. In every supported integer partition of its total, the total number of parts is congruent to d modulo Q and is nonnegative, hence at least d. In every positive representation of x, the mean number of parts is d, so every summand has exactly d parts. This is the cardinality-minimizing face, independent of the convexity index.

For a shortest r-summand representation write U for its r by d multiplicity matrix and D=U-1. The r rows of D have a strictly positive dependence beta with sum beta=1; their rank is exactly r-1, since a second independent dependence permits perturbing the positive coefficients until one vanishes. Each row of U has sum d. The coefficients beta are uniquely determined by any r-1 independent columns of D and normalization. Each of the r rows of the corresponding submatrix of U is a nonnegative vector of length r-1 with sum <=d. Consequently the number of possible ordered beta vectors is at most

  T_(r,d) = binom(d+r-1,r-1)^r.

This bound replaces the coefficient-dependent bound in the earlier version (commit 621a5ae349c9ba7228d2a085f3fb60509c2a8817). In particular no Sylvester/lattice-simplex theorem is needed for either the fixed or growing index estimates. The earlier minimum-volume clean-simplex argument remains available at that revision and in the related [structural characterization](finite-forbidden-characterization-agent26.md).

## 2. A sharp universal antichain entropy bound

Fix any beta with positive entries summing to one and put P_beta={u in Z_+^r : beta dot u=1}. This is an antichain in coordinatewise order. We show that the number of ordered d-tuples of columns in P_beta whose row sums are all exactly d is at most B_r^d, where

  B_r = binom(2r-1,r-1).

The following elementary LYM inequality on weak compositions is useful. Start at the zero vector and, at total t, increase coordinate j with probability (u_j+1)/(t+r). Induction gives a uniform distribution on the binom(t+r-1,r-1) vectors of total t: for a vector at level t+1 the incoming weights sum to (t+1)/(t+r), times the uniform probability at level t. A chain meets an antichain at most once, so

  sum_{t>=0} |P_beta intersect {sum u=t}| / binom(t+r-1,r-1) <= 1.

Choose q=r/(2r-1), in (0,1). Under independent geometric coordinates with probability (1-q) q^j at j>=0, the mass of level t is L_t=binom(t+r-1,r-1)(1-q)^r q^t. The ratio L_(t+1)/L_t=q(t+r)/(t+1) decreases in t and equals one at t=r-1. Its maxima are at r-1 and r. The LYM inequality therefore bounds the total geometric mass of P_beta by

  L_r = B_r (1-q)^r q^r.

The product probability of every ordered d-tuple of columns having all row sums d is exactly ((1-q)^r q^r)^d. Its entries lie in P_beta, so their total probability is at most L_r^d. Divide by the common probability to prove the desired B_r^d bound.

For equal beta the number of single columns is exactly B_r (all weak compositions of r), so this exponential entropy constant cannot be improved uniformly over beta: the row-sum constraint on a balanced sequence of all B_r distinct columns removes only a subexponential factor, since the uniform column distribution has every coordinate mean one (use all column counts equal, then Stirling). Only the upper bound is needed below.

## 3. Congruence-coded random squarefree blocks: uniform in a growing index

Let V be a large integer, L=log V and 3<=k<=L/16. Put B_r=binom(2r-1,r-1) as above, gamma=gamma_k=min_(2<=r<k)(r-1)/log B_r, and

  E = k+2(k-1) log(1+L/(k-1))+2 log L,
  d = floor(gamma (L-E)), Q=d+1.

For sufficiently large V throughout this range, E<L and d>=k. Indeed x log(1+L/x) is increasing in x>0, so E<=L/16+(L/8)log(17)+2log L<0.42L+2log L; gamma>1/log 4. Also d<L, since gamma<=1/log 3.

Take ordered positive compositions v_1+...+v_d=V and weights w_i=Qv_i+1. Discard repeated v_i. If a squarefree block has finite index r<k, take a shortest representation. By Sec. 1, every row of U has sum d, every column belongs to P_beta, and D w=0 and D 1=0 imply D v=0.

For fixed r the number of possible D is at most T_(r,d) B_r^d by Secs. 1–2. Each has rank r-1; adjoining the all-ones row gives rank r, since D 1=0. Fix any r independent pivot columns. Given the remaining d-r positive coordinates of v, at most one pivot tuple satisfies Dv=0 and sum v=V. The free coordinates have sum<=V-r, giving at most binom(V-r,d-r) choices. Relative to all binom(V-1,d-1) compositions the fraction with index r is at most

  T_(r,d) B_r^d * product_{j=1}^{r-1} (d-j)/(V-j).

Use the elementary binomial bound binom(N,m)<=(eN/m)^m. Then

  log T_(r,d)/(r-1)
  <= r(1+log(1+d/(r-1)))
  <= k+2(k-1)log(1+L/(k-1)).

Here r<=2(r-1), d<=L, and the same monotonicity of x log(1+L/x) applies. Also d log B_r/(r-1)<=L-E by definition. For large V the logarithm of the bad fraction divided by r-1 is therefore <= -2log L+log(2d)<=-log L+log 2. Sum (2/L)^(r-1) over 2<=r<k: it is O(1/L) uniformly, without multiplying by k. A prescribed equality v_i=v_j imposes another independent linear equation and eliminates a fraction at most (d-1)/(V-1); summing over pairs is O(d^3/V). Hence at least half the ordered compositions have distinct coordinates and index>=k, including vertices.

Divide by d! to forget the order. The number of good blocks is at least binom(V-1,d-1)/(2d!), and its log is at least

  gamma_k L^2 - O(k L log(eL/k) + L log L),

with an absolute constant over the displayed range, by the explicit choice of d and elementary binomial/factorial bounds.

Finally B_1=1 and B_(r+1)/B_r=4-2/(r+1), increasing to 4. Thus log B_r/(r-1) is the mean of a strictly increasing sequence, so gamma_k=(k-2)/log binom(2k-3,k-2)>1/log 4.

## 4. Uniform exact-index counts, including growing k

For k=3 use A=(3,3,4,5), total a=15. Its bounded submultiset sums are the 12 distinct integers 0,3,4,5,6,7,8,9,10,11,12,15; hence no midpoint. It is the average of (0,0,3),(1,3,0),(5,0,0) in coordinates (3,4,5), giving exact index 3. Any two-point integer representation yields a midpoint pair by stepping once along the primitive lattice direction, so the collision test suffices. For k>=4 take the explicit [one-hub seed](one-hub-base-two-agent34.md) of total a=k(5*2^(k-3)-1). In particular log(a+1)=O(k) with an absolute constant.

Put p=a+1. Let n be large and 3<=k<=(log n)/32. Choose V=floor(n/(4p(log n)^2)). Then log V=log n-O(k+log log n), and k<=log V/16 for all sufficiently large n in this range, by the explicit seed bound. Form good blocks B as in Sec. 3 and join A+pB. The exact modular join theorem makes its index exactly k. All these joined partitions have the same total n'=a+p(QV+d), where Q=d+1<=log V+1, so n'<n/2 for all sufficiently large n uniformly in the stated range. Append the single part t=n-n'>n'. Every positive representation has exactly one t in every summand (at most one fits and the mean is one), so deleting it preserves the exact index. The map is injective, since t is fixed and largest, and the seed and scale are recovered from the disjoint supports.

Substituting log V in the bound of Sec. 3 gives the following stronger uniform theorem:

  log |C_k(n)| >= gamma_k (log n)^2
                  - O(k log n log(e log n/k) + log n log log n),

with an absolute O constant for every 3<=k<=(log n)/32 and all sufficiently large n. In particular for every sequence k=k(n)=o(log n), k>=3, the error is o((log n)^2). For each fixed k, this recovers the theorem at the top. It improves the fixed-class proof and removes its hidden enormous coefficient-dependent threshold. This growing-index assertion is a new extension, not a second original-problem count.

## 5. Logarithmic monotonicity of growth exponents and exact scale inequality

Let A_k(m) count every partition of m of index at least k, including vertices (index infinity). For fixed k>=2 choose any index-k seed of total a (for k=2, (1,1,2) works) and p=a+1. The modular join gives an injection from all A_k(m) into C_k(a+pm). For every n>2(a+pm), largest-part padding gives an injection into C_k(n). Thus

  |C_k(a+pm)| >= A_k(m) >= |C_j(m)| for all j>=k,
  |C_k(n)| >= A_k(floor(n/(3p))) for all sufficiently large n.

In particular C_k and A_k have identical limsup and identical liminf of log(count)/(log n)^2, because C_k(n)<=A_k(n), and the reverse inequality above changes the argument only by a fixed multiplicative factor. More explicitly for the limsup choose n=3pm+O(1); for the liminf the lower bound holds for every n and its m tends to infinity. Therefore both leading logarithmic upper and lower growth exponents of C_k are nonincreasing in fixed k (k>=3), and each is at least the corresponding exponent of the ordinary vertex count. This proves an asymptotic form of monotonicity on the leading-logarithmic scale without assuming existence of any limit. It does NOT prove the original pointwise class-size monotonicity at fixed total.

## 6. Many near-maximal indices by the digit extension

For any seed total a and n>=4a, choose r=max(0,min(floor(log_2(n/(4a))),floor(log_2(n/(4 log_2 n))))). For r>=1 append r superincreasing parts, equivalently choose digits c_j>=1 with n=2^r a+sum_{j=0}^{r-1}2^j c_j. Choose independently 1<=c_j<=floor(n/(2r 2^j)) for j>=1 and take c_0 as the remaining total. All choices are possible because 2^r a<=n/4, the selected digits contribute <n/2, and the ranges have size at least n/(4r 2^j). The parts strictly exceed the running previous total, so the seed index is preserved. Consequently

  log |C_k(n)| >= (r-1) log(n/(4r))-r(r-1)log 2/2

for r>=1. For the one-hub seed, uniformly as long as a<=n/4 this gives (using the trivial nonnegative log bound when r=0)

  log |C_k(n)| >= ((log n)^2-(log a)^2)/(2 log 2)-O(log n log log n).

Indeed r=(log n-max(log a,log log n))/log 2+O(1), and completing the quadratic gives the claimed error uniformly. In particular if k/log_2 n tends to theta in (0,1), the leading lower coefficient is at least (1-theta^2)/(2 log 2). The bound reaches every index in the prior logarithmic existence range, not just fixed k.

## 7. Relation to other research

The earlier superincreasing extension argument yields 1/log 4 for each fixed class; the present method uses a large number of comparable, independently variable weights and deliberately excludes all short circuits. The improvement for every k rests on the congruence-minimum faces and the antichain entropy bound, not a classification of low-dimensional Fano simplices or numerical estimates. The exact scale inequality and logarithmic-exponent monotonicity in Sec. 5 are weaker than pointwise fixed-total monotonicity, which remains open. The construction also gives at least this many squarefree blocks with index at least k or infinity, before attachment. The stronger coefficient applies only to exact index classes k>=3; it does not automatically improve the separate vertex-count or support-vertex-count leading coefficient.