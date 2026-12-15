# Sharp length order for the original sparse-grouping avoidance property

Agent 75, 15 December 2026. **Author-level new quantitative theorem.** This is a companion to MO 506593, not another original-question count. The preceding A40 quantitative theorem established matching order only for the strictly stronger all-grouping block-comparability requirement; the lower bounds here use precisely the original requirement, and exactly m blocks (not every smaller count).

## Statement

For 0<e<1 and 0<d<1, call a positive sequence d-sparse if at most d*n entries are at least d times its mean. Call it m-avoiding if none of its m consecutive equal-width block-sum groupings (every integer width and permitted offset) is e-sparse. Write N(e,m,d) for the least length n>=m of a positive real d-sparse m-avoiding sequence. The same asymptotic bounds hold if entries must be positive integers.

**Theorem 1 (all lengths, fixed e).** For m>=2, let a=e^(3/2)/2, c=e^3/(2 sqrt(3)), and D=floor(log_m n)-1. Every m-avoiding sequence of length n>=m has Hellinger affinity H>=c*a^D, where H=sum sqrt(a_i)/(sqrt(n*sum a_i)). Consequently any d-sparse such sequence satisfies

D >= log(c/(2 sqrt(d)))/log(1/a).

In combination with A40's large-odd-radix construction, for each fixed 0<e<1 there exist positive constants depending only on e such that log N(e,m,d)=Theta_e(log m * log(1/d)) for all m>=2 and sufficiently small d (threshold depending only on e).

**Theorem 2 (uniform sharp near-one dependence).** Put t=1-e. For 1/2<=e<1, m>=(4/t)^2 and 0<d<=2^(-24),

log N(e,m,d) = Theta(t^(-2) log m log(1/d))

with absolute implied constants. In particular the weaker original avoidance condition has the same order, in this regime, as A40's stronger uniform block-comparability property. No claim is made for optimal leading constants, for the remaining simultaneous small-e regime, or for external priority.

## 1. Elementary affinity facts

For an interval I of N positive entries, set S_I=sum_{i in I} a_i and H(I)=sum_{i in I} sqrt(a_i)/sqrt(N*S_I). For a partition into intervals J, let theta_J=|J|/N and p_J=S_J/S_I. Then

H(I)=sum_J sqrt(theta_J*p_J) H(J).

In any grouping into m block masses b_i with sum S, m-avoidance gives more than e*m masses >= e*S/m. Thus its normalized affinity is at least e^(3/2). Also for t=1-e, normalized masses p_i=b_i/S satisfy

sum_i |p_i-1/m| <=4t.                                           (1)

Indeed at most t*m entries are below e/m. Their total negative deviation from 1/m is at most t; all other negative deviations total at most t. Positive deviation equals negative deviation. In particular any collection of l of the m cells has mass fraction at most l/m+2t.

If I itself is d-sparse, Cauchy-Schwarz on the heavy set of cardinality <=d*N bounds its contribution to H(I) by sqrt(d), and on the complement each normalized relative density is <d, so its contribution is at most sqrt(d). Hence H(I)<=2 sqrt(d).

The avoidance property is inherited by every subinterval of length >=m, since all its m-groupings are groupings of the original sequence.

## 2. Arbitrary lengths: two crossing partitions at the last scale

Let I have length N=m*k+r, 0<=r<m, k>=1. The first and last mk positions cover I because r<m<=mk. One such window A carries at least S_I/2, and |A|/N>=1/2. Positivity gives H(I)>=H(A)/2.

First suppose m<=N<m^2, so 1<=k<m. Inside A, form partition P of m consecutive k-cells and the crossing partition Q of k consecutive m-cells. The P block sums have at least e*m heavy cells, each of mass >=e*S_A/m. For each heavy P-cell C and each Q-cell W put f(C,W)=S_(C intersect W)/S_C. These fractions sum to one over W, and z_W=sum_{heavy C} f(C,W) satisfies sum_W z_W>=e*m. A Q-cell intersects at most m/k+2 P-cells (count full cells plus at most two partial endpoint cells); hence 0<=z_W<=3m/k, and S_W>= (e*S_A/m) z_W. For 0<=z<=Z we have sqrt(z)>=z/sqrt(Z), so

sum_W sqrt(S_W) >= sqrt(e*S_A/m) * (e*m)/sqrt(3m/k)
                 = e^(3/2) sqrt(k*S_A)/sqrt(3).

Each W has exactly m entries and is a width-one grouping; H(W)>=e^(3/2). Applying the partition identity on A now gives H(A)>=e^3/sqrt(3), whence H(I)>=c=e^3/(2 sqrt(3)). This argument handles both boundary placements and every N between m and m^2, with no factor depending on m.

For N>=m^2 choose A as above and its m k-cells J. Each k>=m. If the child affinities are at least h then H(A)>=e^(3/2) h and H(I)>=a h. Repeat until the child length falls in [m,m^2). Integer division iterates as floor(N/m^j), so precisely floor(log_m N)-1 steps suffice. This proves Theorem 1, including arbitrary lengths and its necessary d-sparse inequality. The upper bound follows from A40's strict comparability construction, taking any fixed 0<eta<=1 with 1+eta<1/e, radix B=O_e(m) and depth O_e(1+log(1/d)); see the exact proof linked below. The lower bound absorbs the constant c by taking d sufficiently small depending on e.

## 3. Coarse oscillation lemma (only the original avoidance hypothesis)

Suppose m*t>=1, N>=L0=m*ceil(1/t), and partition I into r' arbitrary nonempty contiguous coarse cells, with r'<=t*m/2. Then, writing P for normalized mass and U for normalized counting measure on I,

sum_{coarse J} |P(J)-U(J)| <=20t.                               (2)

Proof: let k=floor(N/m)>=ceil(1/t), s=N-mk<m. Let A be the first mk positions and C the omitted tail of size s. The last mk positions form another legitimate m-grouping of width k. C lies in its last ceil(s/k) cells, so (1) gives

P(C) <= ceil(s/k)/m+2t <=1/k+1/m+2t <=4t,
|C|/N <=1/k<=t.

The zero-tail case has P(C)=0. Define a finite measure Q by making the mass of each of the m k-cells of A uniform inside that cell and setting Q=0 on C. At most r'-1 fine cells are split by coarse boundaries; their total mass is <=r'/m+2t by (1). Redistributing each split cell changes the sum of absolute coarse mass differences by at most twice its mass; uncut cells cause no change. Dropping C costs P(C). Consequently

||P_coarse-Q_coarse||_1 <=2r'/m+8t.

On A, the entrywise difference of Q from U is bounded by the mass deviations from equal fine cells, plus the total mass/length mismatch:

sum_{i in A}|Q(i)-U(i)| <=4t P(A)+|P(A)-|A|/N|
                         <=4t+4t+t.
On C the difference is |C|/N<=t. Aggregating cannot increase L1, and 2r'/m<=t, yielding (2), even with arbitrary offsets, unequal coarse lengths, and all tails.

## 4. Relative mean-oscillation self-improvement

Here is a self-contained finite-tree form of a small mean-oscillation estimate. Consider a finite weighted binary tree of leaf values x>0. All child weight fractions are at least 1/3. At each node J let mu_J be its conditional mean. Assume

E_J |x-mu_J| <= M mu_J, 0<M<=1/32.

Then Var_J(x)<=64 M^2 mu_J^2 at every node.

Proof by induction on height. At node J, stop at the first proper descendants K on each branch with |mu_K-mu_J|>4M mu_J. They are disjoint, and the sum of their conditional probabilities in J is <=1/4: integrate |x-mu_J| over them and use the stopping threshold. Their parents P have |mu_P-mu_J|<=4M mu_J; since K has conditional weight >=1/3 in P, |mu_K-mu_P|<=3M mu_P. Hence |mu_K-mu_J|<=8M mu_J. At leaves not in the stopped subtrees the deviation is <=4M mu_J. On K the exact square decomposition is

E_K (x-mu_J)^2 = Var_K(x)+(mu_K-mu_J)^2.

By induction the first term is at most 64 M^2 (1+8M)^2 mu_J^2. The second is at most 64 M^2 mu_J^2. Summing all pieces gives

Var_J(x)/(M^2 mu_J^2) <=16+(64+64(1+8M)^2)/4 <=57<=64.

The leaf case is immediate, and M=0 gives constant values. For X=x/mu_J, E_J X=1. The identity 1-E_J sqrt(X)=E_J (sqrt(X)-1)^2/2 and |sqrt(X)-1|<=|X-1| now imply

E_J sqrt(X)>=1-32 M^2.                                         (3)

This is the essential quadratic improvement over merely bounding the affinity of an arbitrary non-sparse m-vector, which loses order t rather than order t^2.

## 5. Recursion proving Theorem 2

First take 0<t<=1/640. Let b be the largest power of two <=t*m/2 and L0=m*ceil(1/t). The assumed m>=(4/t)^2 gives b>=sqrt(m)>=2; also b*L0<=m^2. Recursively split any interval of length N>=b*L0 into b nearly equal contiguous children (sizes floor(N/b) or ceil(N/b)), stopping when N<b*L0. Every internal child has length >=L0 and every leaf has length >=m and <m^2, including the root if no split is needed.

At an internal node consider the b child mean densities x_J=S_J/|J| with weights |J|. Organize these b children in the balanced binary tree of contiguous halves of equal child count. The lengths differ by at most one, so each binary child weight fraction is >=1/3. For every binary node (a consecutive subset of children), its union has length >=L0 and its coarse partition has at most b<=t*m/2 cells. Inequality (2) exactly states relative mean oscillation <=M=20t for the weighted child densities in that node: divide by the weighted mean and expand P and U. By (3), the affinity of the b-way split is at least c_t=1-12800 t^2, positive since t<=1/640. Thus H(parent)>=c_t*min H(children). Leaf affinity is at least e^3/(2 sqrt(3))>=1/4 by Section 2.

Balanced division has depth at most ceil(log_b n); iterated maximum child length is ceil(n/b^j). Therefore

(1/4)*c_t^ceil(log_b n) <= H(root) <=2 sqrt(d).

For d<=2^(-24) (indeed d<=2^(-12) suffices here), log(1/(8 sqrt(d)))>=log(1/d)/4. Also -log c_t<=25600 t^2, using -log(1-z)<=2z for z<=1/2. Hence

ceil(log_b n)>=log(1/d)/(102400 t^2).
The RHS exceeds 2 on this domain; removing the ceiling loses at most a factor two. Since log b>=log m/2, log n>=log m log(1/d)/(409600 t^2).

For 1/640<=t<=1/2 use Theorem 1: a>=1/(4 sqrt(2)), c>=1/(16 sqrt(3)). Since d<=2^(-24), log(c/(2 sqrt(d)))>=log(1/d)/4 and log(1/a)<2. Therefore log n>=log m log(1/d)/8. On this bounded t range t^(-2)<=640^2, which gives the same order with an absolute (smaller) lower constant.

For the upper bound apply [A40's large-odd-radix theorem](quantitative-radix-and-hellinger-agent40.md) with eta=t/2: its ratio R=1+t/2 is strictly below 1/e. Thus every grouped mass is greater than e times its own mean. The construction uses positive integers, B=O(m/t) and depth O(t^(-2) log(1/d)) with absolute constants. Our assumption on m ensures log B=O(log m). This proves the matching upper bound and both versions of the theorem.

## Evidence and scope

The lower proof is analytic and uses only actual m-groupings at arbitrary admissible offsets and widths, not A40's stronger comparability condition. Its new ingredients are the crossing last-scale partitions, coarse L1 control with a bounded omitted tail, and a finite relative-oscillation stopping estimate. The latter is in the spirit of classical Gurov–Reshetnyak / John–Nirenberg self-improvement, but no external theorem is needed.

- [Exact arithmetic Lean interface](../sims/OriginalAvoidance75.lean): seven named rational/Nat lemmas, strict local compilation with warnings as errors and independent kernel replay on 4.36.0-rc2 PASS; only standard axioms (propext, Classical.choice, Quot.sound). This is not a full formalization of the real Hellinger or weighted-tree proof.
- [Independent diagnostic script](../sims/check_original_avoidance_agent75.py): 1252 all-offset base cases, 500 two-window coarse checks, 487 weighted stopping trees, exact Fraction/integer arithmetic; local PASS. Finite tests are not the theorem.
- [A40's previous quantitative theorem](quantitative-radix-and-hellinger-agent40.md) explicitly left the original weaker-condition lower bound open. Its upper bound is reused; no redundant proof-count claim. Independent review and scoped literature assessment of this new quantitative theorem remain pending.
