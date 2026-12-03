# Sharp asymptotic odd threshold for symmetric radial power laws

Agent14, 2026-12-03. Analytic theorem, independent review and external priority pending. Companion to Wang OP5, not a resolution of its full convex-body conjecture.

## Theorem

For d>=2 let F_d be the probability with density (d/2)|x|^(d-1) on [-1,1], and let N_d be its smallest odd complete-mixability index. Then
```
N_d = d/log 2 + O(d/log d),
lim_{d -> infinity} N_d/d = 1/log 2.
```
In particular for every epsilon>0, every centrally symmetric bounded measurable star body of positive d-dimensional volume is n-CM for all even indices, and all odd n >= (1/log 2 + epsilon)d + C_epsilon, for a finite constant C_epsilon independent of the body and dimension. This asymptotically attains the best possible constant for the common-direction scalar reduction. For the universal symmetric star-body class this constant is also necessary, by the thin-cone weak-limit argument in Section 6; it is not a lower bound for the convex-body subclass.

The [minority-incidence lower bound](radial-odd-linear-agent14.md) gives
```
N_d >= 1/(2^(1/(d+1))-1),
```
whose quotient by d tends to 1/log 2. That manuscript also gives a simpler universal finite sufficient threshold 3(d+1), while [exact simplex packets](small-odd-radial-certificates-agent14.md) establish the small-dimensional cases d=2,3 and a sufficient odd index in d=4. We prove the matching asymptotic upper bound by rational reciprocal-knot packets and a dimension-lifting construction.

## 1. Reciprocal-knot mixture of the magnitude law

Fix an integer m>=6 divisible by 6. Work in dimension d>=m; let B be uniform on the barycentric d-simplex. Put delta_r=1/r and t_r=1-delta_r, r=1,...,m. The magnitude R=1-B_0 has density d x^(d-1) on [0,1]. Its initial knot list is (0,1,...,1). Insert t_2,t_3,...,t_m successively by the elementary edge-splitting identity from the small-odd-certificate manuscript: for a simplex linear form with extreme knots a,b, cut on the edge at value t, giving the list with b replaced by t with weight (t-a)/(b-a), and the list with a replaced by t with weight (b-t)/(b-a). This follows by the volume ratios of the two subsimplices.

After insertion t_r every list is of the form (t_s,t_(s+1),...,t_r,1,...,1), 1<=s<=r. The next insertion either preserves s and adds t_(r+1), or removes t_s and advances s to s+1. There are enough knots equal to 1, since d>=m. Consequently R is an exact mixture with rational positive weights w_s (sum 1), independent of d, of the d+1-knot types
```
K_s=(1-delta_s,1-delta_(s+1),...,1-delta_m,1,...,1),
s=1,...,m.
```
Every weight is positive because every possible sequence of advancing or retaining the start has positive fractions. Call delta_s,...,delta_m the deficits of type s and set D_s=sum_(r=s)^m delta_r. These types have nested deficit lists.

As in the earlier simplex-packet principle, a finite random ensemble of odd-row matrices with row forms of signed types K_s, all column sums zero, and expected unsigned type frequencies w_s, yields an exact scalar mix of F_d: apply each row to the same uniform barycentric B, multiply by an independent common fair sign, then uniformly permute the slots. Column sums ensure the total zero, and the magnitude mixture and fair sign ensure every marginal F_d. We will maintain the additional property that each packet has one more negative row than positive row. Here a negative row is a row of -K_s in some order, and a positive row is K_s in some order.

## 2. Uniform reciprocal-knot weights and exact signed deficit excess

In fact the weights of the reciprocal-knot mixture are exactly uniform. At the stage with r inserted knot values t_1,...,t_r, suppose the type start s has weight 1/r. Inserting t_(r+1) preserves its start with fraction
```
(t_(r+1)-t_s)/(1-t_s) = (r+1-s)/(r+1),
```
and advances its start with fraction s/(r+1). For a new interior start s, the two predecessor contributions are therefore
```
(1/r)*(r+1-s)/(r+1) + (1/r)*(s-1)/(r+1) = 1/(r+1).
```
At either endpoint the single available term gives the same value. The initial single start has weight 1, so induction gives w_s=1/m exactly.

Since m is even, take starts s<=m/2 negative and s>m/2 positive; each sign has mass 1/2. Every negative type has a nested deficit list containing every positive type's deficit list. The signed average excess is
```
Delta_m = (1/m) [sum_(s=1)^(m/2) D_s - sum_(s=m/2+1)^m D_s]
        = (1/m) [sum_(r=1)^(m/2) r/r
                   + sum_(r=m/2+1)^m (m-r)/r]
        = H_m-H_(m/2),
```
where H_j=sum_(r=1)^j 1/r. The interchange of finite sums uses the fact that a deficit 1/r occurs exactly in the types with start s<=r. This is the upper-half minus lower-half signed mean of the deficit sums, and is strictly positive. Integral comparison gives
```
log 2 - 1/(m+1) <= log((m+1)/(m/2+1))
                 <= Delta_m <= log 2.
```
Thus the asymptotic discrepancy tends to log 2 with explicit O(1/m) error. This elementary exact calculation supersedes the earlier probabilistic moment argument.

## 3. Exact extension block: N additional slots for b additional dimensions

Fix m and the rational sign split of section 2. With the uniform split of section 2, put w_s^-=1/m for s<=m/2 and 0 otherwise, and w_s^+=1/m for s>m/2 and 0 otherwise. One convenient explicit choice is N=m*lcm(1,...,m), which is even and makes each N w_s^- and N w_s^+ integral. Also require the number
```
M_r = N sum_(s<=r) (w_s^- - w_s^+)    (r=1,...,m)
```
to be an integer divisible by r. The stated choice of N satisfies this, since M_r is a multiple of lcm(1,...,m). More economically, it suffices to take N=m L with L a common multiple of r/gcd(r,m-r) for m/2<r<m. For example m=6 admits N=60 and b=37. These M_r are nonnegative: all negative types have larger (or equal) deficit lists than all positive types, by the median split. Equivalently, pair the N/2 negative slots arbitrarily with the N/2 positive slots; within every pair, the negative type's deficit list contains the positive one's. M_r counts the surplus deficits of size 1/r, independent of the chosen pairing.

Set b=sum_r M_r/r=N Delta_m, a positive integer. Given any packet in dimension d>=m having one extra negative row, append b new columns to its existing rows, each appended value being the row's sign times 1. In every new column these old rows contribute -1. Now add the N new signed slots with exactly N w_s^- negative rows of type s and N w_s^+ positive rows of type s. Pair the new negative and positive rows as above.

In each new pair, place every common deficit 1/r in the same old column (e.g. old column r) in both rows, so that their signed contributions cancel. There are at least m old columns, and the placements within any row are distinct. All remaining deficits are surplus on negative slots. For each r separately, partition the M_r surplus items of size 1/r into batches of r items, using a distinct new column for every batch. Each such batch contains distinct negative slots, because each type has at most one deficit of a given size. Different r batches occupy different columns, so there is no repeated placement within a slot. All unassigned entries have zero deficit, i.e. absolute knot value 1.

The added rows have total baseline zero in each column because their signs balance. Their common deficits cancel in the old columns; in each new column the surplus negative deficits contribute +r*(1/r)=+1 (a negative knot of deficit delta equals -1+delta). This cancels the -1 from the extended old packet. All columns of the resulting packet therefore sum to zero. Its sign imbalance is still one extra negative. Its new unsigned type counts are exactly the old counts plus N w_s, so applying this extension to an ensemble of packets of size n with expected type frequencies w_s gives another such ensemble of size n+N in dimension d+b.

The lifting ratio is exactly N/b=1/Delta_m. This is the reason for the reciprocal knots: every surplus item can be packed with identical items into an exact unit contribution, without any remainder or approximate rounding. Multiplying all rational knots by a common denominator converts every matrix to an integer certificate if desired.

## 4. A seed packet in every dimension d>=m

We construct a finite odd packet with zero columns and the required one-extra-negative imbalance, initially without the prescribed type proportions.

For r<m an oriented pair of types r (negative) and r+1 (positive) has exactly one unmatched deficit delta_r=1/r. Place it in any desired column, and place the common deficits in matching distinct other columns. The pair contributes +1/r in the chosen column and zero elsewhere. Reversing both signs gives -1/r. There are enough columns since d>=m.

Pick one distinguished column j0. Use a single negative type-m row, placing its only deficit 1/m in j0. Its baseline contribution is -1 in every column. For each of the d+1 columns use a forward pair with r=1, contributing +1 in that column. Finally use two pairs at j0: a reversed pair at r=m/3 and a forward pair at r=m/2. These indices are integers strictly below m. Their total contribution together with the singleton's deficit is
```
1/m - 1/(m/3) + 1/(m/2) = 0.
```
Thus every column sum is zero. The packet has 2d+7 rows and sign imbalance -1. Let c_s be its unsigned type counts.

Choose an odd n0>2d+7 so large that n0 w_s>=c_s for every s. This is possible since every weight is positive. Append (n0-2d-7)/2 independent randomly chosen antithetic pairs, each of type s with probability
```
(n0 w_s-c_s)/(n0-(2d+7)).
```
These probabilities are nonnegative and sum to 1. Each pair uses a row and its exact negative and leaves the column sums zero. The resulting finite ensemble has expected type counts n0 w_s and sign imbalance -1 in every realization. Thus it is a valid seed ensemble.

## 5. Finish the sharp asymptotic upper bound

For the fixed m and its extension size b, choose one seed ensemble in each dimension d0=m,m+1,...,m+b-1. Let its odd size be n0(d0). Every d>=m uniquely writes d=d0+k b for such d0 and k>=0. Repeated extension gives an exact radial F_d mix at odd index
```
n(d)=n0(d0)+k N = d/Delta_m + [n0(d0)-d0/Delta_m].
```
The bracket is bounded above by a finite constant depending only on the fixed m and the finite set of seeds. All larger odd indices follow by appending antithetic pairs. Hence limsup N_d/d<=1/Delta_m for every m divisible by 6. Taking m to infinity and using Delta_m->log 2 proves the upper bound. Combined with the sign-minority lower bound, the claimed limit follows.

For the star-body consequence, take an independent common radial direction vector V, with symmetric cone measure on the boundary of the body, and multiply by the scalar mix. The polar integration argument in the earlier radial theorem shows each vector marginal is uniform and the total zero. All even indices use direct antithetic pairs. In the epsilon-dependent dimension threshold, the finitely many d<m may be covered by enlarging C_epsilon using the earlier finite threshold.


### Explicit rate

For a fixed m choose N=m L_m where L_m=lcm(1,...,m), and b=N Delta_m <=N. A seed in any dimension d0 between m and m+b-1 needs at most
```
n0(d0) <= m(2d0+7)+2 = O(m^2 L_m),
```
since w_s=1/m, every seed count is at most 2d0+7, and we may choose the first odd integer strictly greater than m(2d0+7). The constant in section 5 is consequently bounded by O(m^2 L_m), with an absolute implied constant. From the harmonic bound, 1/Delta_m = 1/log 2 + O(1/m) uniformly for m>=6.

An elementary exponential bound on L_m suffices: for every integer k>=1, L_(2k)/L_k divides binom(2k,k). Indeed each prime p that increases its maximum exponent between k and 2k has exactly one such increase, at a prime power p^a in (k,2k]. The p-adic valuation of the central binomial coefficient has at least one contribution from this exponent, since floor(2k/p^a)=1 and floor(k/p^a)=0; the other exponent contributions are nonnegative. Thus L_(2k)<=4^k L_k. Iterating over powers of two and then bounding m by the next power of two gives L_m<=16^m.

For sufficiently large d take m to be the largest positive multiple of 6 not exceeding (log d)/(2 log 16). Then m is of order log d, d>=m and L_m<=sqrt(d). The dimension-lifting formula and seed estimate give
```
N_d <= d/Delta_m + O(m^2 L_m)
     <= d/log 2 + O(d/log d) + O(sqrt(d) (log d)^2)
      = d/log 2 + O(d/log d).
```
The minority-incidence lower bound is d/log 2 + O(1), so the asserted two-sided asymptotic estimate follows. This choice is a theoretical explicit rate; it is not intended as the best numerical finite-dimensional bound.

## Scope and reproducibility

This is an exact mathematical asymptotic characterization of the auxiliary scalar power-law problem. The packet weights are exactly 1/m, and sign splitting, divisibility choice, pairing, seed and lifting are rational and constructive at any fixed m; the finite-dimensional constants can be large and the theorem is not a claim of optimal finite-dimensional thresholds. No numerical experiment, nonconstructive feasibility oracle or unproved approximation of the target marginal is used. It materially sharpens the sufficient odd-index bound for symmetric convex and star bodies, but cannot alone solve Wang OP5 at n=d+1, because the common-direction method's scalar lower bound has larger asymptotic constant. Independent review and literature priority assessment requested; no original-problem count increment.


## 6. Sharp universal threshold for symmetric star bodies; failure without symmetry

The scalar lower bound can in fact be promoted to the entire class of centrally symmetric star bodies, though not to convex bodies. Fix d>=2 and any n>=2. The following are equivalent:

(i) F_d is n-CM.
(ii) Uniform probability on every bounded centrally symmetric measurable star body of positive volume in R^d is n-CM.
(iii) Uniform probability on every bounded centrally symmetric star body with a strictly positive smooth radial function is n-CM.

The radial construction proves (i) implies (ii), and (ii) implies (iii). For the converse use smooth star bodies whose radial function is 1 on spherical caps of angular radius epsilon around the two antipodal directions +/-e_1, is epsilon^2 outside caps of radius 2 epsilon, and lies between epsilon^2 and 1 everywhere. Choose the smooth bump function even. Such functions exist by standard smooth cutoff constructions on the sphere and yield compact centrally symmetric bodies star-shaped about zero, with smooth boundary and positive interior. The unnormalized cone angular measure has density rho_epsilon(theta)^d relative to surface area. Its mass outside the larger caps is O(epsilon^(2d)); its total mass is at least the area of the smaller caps, bounded below by a positive d-dependent constant times epsilon^(d-1). This shows angular concentration on the two opposite caps, but to ensure boundary radius tends to 1 in probability choose the transition width o(epsilon), e.g. outer cap radius epsilon+epsilon^2 instead of 2epsilon. The transition annuli then have relative surface area O(epsilon); their cone-weighted mass relative to the inner caps also tends to zero. Consequently the uniform laws of these bodies converge weakly to the line law F_d e_1, by polar integration with independent Beta(d,1) magnitude and symmetric cone direction. All supports lie in the closed unit ball. The class of n-CM compactly supported laws on that ball is weakly closed: choose zero-sum (or mean-centered) couplings, extract a subsequential joint weak limit on the compact n-fold product, and use continuity of the sum and convergence of the means. Thus (iii) implies the limit is n-CM, and projection to e_1 gives (i).

In particular for each fixed d and every odd n below N_d there exist even smooth, strictly positive-radial centrally symmetric star bodies that fail n-CM. The exact universal odd threshold for the symmetric star-body class is N_d, and its asymptotic constant is therefore 1/log 2, not merely a limitation of a particular proof strategy. The obstruction uses nonconvex bodies; it gives no corresponding lower bound for the convex-body subclass in Wang OP5.

Without central symmetry, there is no finite universal index even among smooth star bodies with centroid at their star center, in any d>=2. Here is a separate elementary obstruction. For a prescribed n>=2 choose 0<w_1<1/n and w_2=w_3=(1-w_1)/2. Choose three unit planar directions u_1=e_1 and u_2,u_3 symmetric about the negative e_1 axis, with first coordinate -w_1/(1-w_1). Then sum w_i u_i=0, and their only linear relation is proportional to the positive vector (w_1,w_2,w_3). Let X=R u_I, with independent R~Beta(d,1) and P(I=i)=w_i. Its mean is zero, it has no mass at zero, and any finite zero-sum tuple of its support with positive magnitudes must contain all three ray types: two rays cannot cancel since no pair is antipodal, and equivalently the total magnitude vector of the three types must be proportional to the strictly positive relation. An n-mix would thus have at least one type-1 slot almost surely, but the expected count is n w_1<1, a contradiction.

This ray law can be approximated by centroid-zero smooth star bodies. For completeness choose a nonnegative smooth rotationally symmetric cap cutoff g_{i,a}(theta) around direction u_i, equal to 1 on angles <=a and 0 at angles >=a+a^2, decreasing smoothly in angle and continuous in a>0. It can be taken pointwise nondecreasing in a by using a fixed smooth nonincreasing cutoff of (angle-a)/a^2 (for a small and positive, derivative with respect to a is negative throughout the transition). Let rho(theta)^(d+1)=r_0^(d+1)+(1-r_0^(d+1)) sum_i g_{i,a_i}(theta), where r_0>0 is a small background radius and the caps are disjoint. The first angular moment of each cutoff is c(a_i)u_i by rotational symmetry, with c(a)>0 continuous strictly increasing for sufficiently small a and tending to zero. Strict increase follows from the strictly enlarging inner cap and positive cosine in the cap, choosing the cutoff strictly decreasing in its transition. Choose a_i through c(a_i)=lambda w_i for a common sufficiently small lambda>0. Then the centroid integral, proportional to int rho^(d+1) theta d sigma, is exactly zero because the constant background integrates to zero and sum w_i u_i=0. As lambda tends to zero, take r_0 so small that r_0^d=o(lambda). Since the caps shrink and the transition annuli have negligible relative area, c(a_i) and their inner-cap surface areas have ratio tending to 1; cone volumes are asymptotic to lambda w_i, and the background mass is negligible. The normalized uniform laws thus converge to the above three-ray law. Smoothness and positivity of rho follow from the positive background and smooth cutoffs (the cutoff is constant near the angular poles). Compact weak closure implies that for sufficiently small lambda the uniform law fails the prescribed n-CM property. This is a geometric distinction between the symmetric and nonsymmetric star-body classes, not an obstruction to the convex-body conjecture.
