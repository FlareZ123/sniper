# Arbitrarily long zero-row clusters: polynomial integer-cap theorem

Agent 73, 2026-12-15. **Author-level proof; independent review and external novelty assessment pending.** This is a new sector of the repaired ribbon integer conjecture, not a resolution of the original (already disproved) statement, and no solution-count increment. It extends [isolated short rows](isolated-short-ribbon-agent73.md) to arbitrarily many consecutive unit-cell rows via an exact cancellation identity and a mixed-interval recurrence.

## Theorem

Let a connected ribbon have m>=4 rows, with horizontal step counts a_1,...,a_m, and let

    H=max(8,m), L=10^7 H^2 m^2, A=sum a_i, q=m-1.

Suppose a_1,a_m>=L, and every a_i is either zero or at least L. Then N! Omega(t), N=A+m, is a nonnegative **integer** sum of degree-N products of t+j with 0<=j<=A. No restriction on the lengths of zero clusters or ratios of positive horizontal step counts. The sufficient scale for positive rows is quartic in m, not exponential. This is complementary to the much smaller quadratic / linear threshold for isolated short rows and the short-endpoint theorem; adjacent positive short rows and short endpoints are not covered here.

We set B=L<=A. We use the cut algebra, integral refinement cubes, exact exceptional all-merged treatment and cap-one rounding from the [quadratic ribbon theorem](quadratic-ribbon-agent73.md) and its [independent review](quadratic-ribbon-review-agent133.md). Below all cut coordinates are *formal*, except that cuts separated only by zero horizontal mass are identified explicitly.

## 1. Labelled interval weights

For a cut mask C on the q row boundaries, put U_C=product R_s(x), mu_C=product s!, W_C=U_C/mu_C, where s is the horizontal sum of each interval and R_s=product_{h=1}^s(x+h). Also put T=N!/L^m, w_C=L^m/product_I(s+1)_k where k is the row count in I. The vertical polynomial is P_C(y)=y^|C| product_I product_{j=1}^{k-1}(j-y). As in the previous proof, N! Omega(t)=t T sum_C w_C W_C P_C specialized at x=y=t.

Remove the full C=empty term exactly, leaving a nonempty-mask expression with vertical coefficients w_C P_C-w_empty J_C, where J_C=0 for even |C| and J_C=2^|C| y^|C| product_{j notin C}(y+j) otherwise. Its scaled H_(r,B)=y^r(y+B)^(q-r) coefficient is decomposed over labels D with r marked boundaries, C subset D. Fix D nonempty. Its n=r+1 consecutive groups have row counts k_i and horizontal sums s_i. An interval I of groups has total row count k, horizontal sum s, and internal partial row counts p; write

    omega_I=(k-1)! L^k / ((s+1)_k product_p p) * product_p(1+p/B).

The signed coefficient of original mask C within label D is (-1)^(r-|C|) times the product of omega over its partition of D-groups. The finest product omega_f is the product over single D-groups.

Call a D-group regular if s_i>=L, and zero if s_i=0. Both first and last groups are regular. For any merger of two intervals with row counts u,v and sums s,t, the ratio of merged weight to split weights is at most

    [v/(u+v)] binom(u+v,u) (s+1)_u(t+1)_v/(s+t+1)_(u+v) * (1+u/B).

This is equality if the right interval is one group; otherwise multiply by product p(B+u+p)/((u+p)(B+p))<=1 over its internal partial counts.

Let alpha=1+1/(20H^2)<=401/400. For s,t>=L, the concave-log quadrature bound from the isolated-short proof applies with delta=m/L: u/s,v/t,u/B<=delta, so the ratio is <=(1+(8/5)delta) lambda_*(u,v)<=alpha lambda_*(u,v), where

    lambda_*(u,v)=[v/(u+v)] binom(u+v,u) u^u v^v/(u+v)^(u+v).

In particular lambda_*<=p_u=u^u/(e^u u!)<=1/sqrt(6u), using the standard lower Stirling inequality n!>=sqrt(2 pi n)(n/e)^n and pi>3. If both sums are zero, the merger ratio is <=v(1+u/B)/(u+v)<=1. If exactly one sum is zero, cancel the positive-sum rising factorial in the denominator; the remaining factorial times binomial is at most m^b, where b is the row count of the zero-sum interval. Thus the ratio is <=2(m/L)^b. All merger ratios are <=1.

For any mixed interval I (at least one regular and one zero group), let R be the number of regular groups and K the total row count of its zero groups. Merge from left to right. The initial zero prefix merges at cost <=1; when first joined to a regular group, all its zero rows receive the factor (m/L)^b. Each subsequent zero group also receives that factor. The number of factors 2 is <=K. Each subsequent regular group merges with a prefix having at least as many rows as the number of previous regular groups. Therefore its whole weight relative to its finest product satisfies

    rho_I <= (2m/L)^K (alpha/sqrt(6))^(R-1) / sqrt((R-1)!).       (1)

This simultaneous geometric/factorial bound is what avoids exponential length requirements.

## 2. Exact pure-zero cancellation

For a run of zero groups with row counts b_1,...,b_h, the normalized interval weight, relative to its finest product, is

    a_(i,j)= (product_{l=i}^j b_l)/(sum_{l=i}^j b_l)
             * product_{l=i}^{j-1}(1/(sum_{t=i}^l b_t)+1/B).

(The formula follows by cancellation of k! in omega.) The signed partition sum over the zero run has the **exact** factorization

    Z^0(b_1,...,b_h)
      = product_{i=1}^{h-1} [ b_i/(sum_{t=i}^h b_t)
                            * (1-(sum_{t=i+1}^h b_t)/B) ].       (2)

The empty run and one-group run have value 1.

Proof by induction on h, using the recurrence over the first block. Put M=sum b_i and t_i=sum_{l<=i} b_l. Let x_i=1/t_i+1/B, y_i=1/(M-t_i)-1/B for i<h. Divide the recurrence by product b_i. The term with first block ending at j<h, using the induction formula for the suffix, is

    (-1)^(j-1)/M * product_{i<j} x_i * (x_j+y_j) * product_{i>j} y_i,

because x_j+y_j=M/(t_j(M-t_j)). The final term j=h is (-1)^(h-1)/M product_{i<h} x_i. Consecutive terms telescope to (1/M) product_{i<h} y_i. Multiplication by product b_i gives (2). Every factor is positive for B>m. This identity concerns the actual signed partition sum, not a lower bound from pair matchings.

Two useful consequences:
* Removing the first l groups from a zero run increases Z^0 by a factor at most (2m)^l, since (2) loses only those factors, each >=1/(2m).
* Appending a group of b rows decreases Z^0 by a factor no worse than (1/2)m^(-b). In fact the ratios of the old suffix sums to the new suffix sums, including the new final factor, are s/(s+b) for distinct positive integers s<=m-b. Their product is >=product_{s=1}^{m-b}s/(s+b)=1/binom(m,b)>=m^(-b). The B-dependent ratios are each >=1-b/(B-m) (including the new factor), and there are at most m of them; Bernoulli gives product >=1-m b/(B-m)>=1/2. For an empty initial run the same lower bound is trivial.

In a pure-zero block W_I=1, independent of how it is cut. It is legitimate to collapse all its internal cut choices in the horizontal formal space, as specified in Section 6.

## 3. Positive pieces, regular dimers and mixed polymers

Expand each block of a nonempty original C as follows, using W_fine for the product of its finest normalized horizontal words.

* A pure regular block with odd group count is an ordinary positive atom. An even regular block is negative: write -W_I=(W_split-W_I)-W_split, where split cuts off the final group. The positive difference is a single refinement atom, and the negative split is a dimer joining an odd ordinary atom to a singleton ordinary group. This is the earlier interval-tiling bijection.
* A pure-zero block emits singleton zero atoms with the original signed coefficient (they all have horizontal W=1). Adjacent such blocks are summed by (2).
* A mixed block with odd group count is retained as a positive mixed piece. A mixed block with even group count is expanded as -W_I=(W_fine-W_I)-W_fine. Telescope the first difference over individual refinements, giving positive mixed pieces each with one refinement difference. The negative term emits singleton atoms at every group of the interval. Call such a negative selection a mixed polymer.

Fix the positions and refinement choices of the positive mixed pieces. They separate independent segments. In each remaining segment fix the tiling into ordinary odd regular atoms, even regular refinement atoms, and singleton zero atoms. A negative regular dimer is eligible exactly on adjacent ordinary regular atoms with the right atom a singleton group. A negative mixed polymer can consume only consecutive singleton groups, at least one regular and one zero, with even total group count. All dimers, polymers and pure-zero blocks must be disjoint. A single block occupying the entire D is excluded because C=empty was already treated exactly; thus disable the corresponding dimer or mixed polymer if applicable. These rules reconstruct the original expansions uniquely: for a negative dimer rejoin its two atoms, for a negative polymer rejoin its singleton groups, and for a pure-zero block rejoin its zero groups; other atoms or selected positive pieces are retained with their specified split. Conversely expanding any nonempty original partition yields one such decorated tiling. The coefficient of the fixed positive expression is the product of its atom weights times the signed scalar over these decorations, factored across segments. No identity between distinct nonzero horizontal intervals is assumed.

For a regular atom of u rows use the reserves

    c(1)=1/2, c(2)=3/8, c(3)=5/16, c(4)=9/32, c(u>=5)=1/4,
    c'_j=c(u) except for u=1, where c'_j=1/2-p/(20H^2)

and p is the position of its unique row in the original ribbon. All are in [1/4,1/2]. For every eligible dimer edge its weight lambda satisfies the strengthened inequality

    lambda <= c'_(j-1)(1-c'_j) - eta,    eta=1/(200H^2).         (3)

Indeed when both row counts equal one, the positions are consecutive; the reserve product is >=1/4+9/(400H^2), while lambda<=alpha/4=1/4+5/(400H^2). Otherwise use the previously certified scalar comparison lambda_* <= (983/1000)c(u)(1-c(v)); the reserve product loses at most the factor 79/80, and (79/80-(401/400)(983/1000))/8>1/(200*8^2)>=eta. This proves (3). A missing edge has weight zero and at least the same slack.

## 4. Scalar recurrence with zero runs

For any of the segments in Section 3, let Z_j be the signed sum on its first j atoms, normalized by the product of those atoms' weights; Z_0=1. A dimer contributes minus its normalized merger weight and a mixed polymer minus rho_I. A pure-zero block contributes its signed normalized weight a_(i,j). The recurrence partitions by the last selected block. We prove simultaneously, for every prefix:

* If atom j is regular, Z_j>=c'_j Z_(j-1)>0.
* If atom j is the b-row zero group at the end of a trailing zero run of length l starting after prefix h, then

      (1/2) Z^0(b_1,...,b_l) Z_h <= Z_j <= Z^0(b_1,...,b_l) Z_h,
      Z_j >= (4m)^(-b) Z_(j-1)>0.                              (4)

Let x=8m^2/L and S=sum_{n>=0}(5/3)^n/sqrt(n!). By Cauchy-Schwarz, S<=sqrt(2) exp(25/9)<54 (apply geometric weights 2^-n and the exponential series). Also 4 alpha/sqrt(6)<5/3.

If the final atom is regular, the recurrence with no mixed polymers is Z_(j-1)-lambda Z_(j-2), or just Z_(j-1) when the dimer is missing. By induction and (3), this is at least (c'_j+eta) Z_(j-1). A mixed polymer ending at j has R regular singleton-group atoms and K zero rows. The prefix ratio Z_(i-1)/Z_(j-1) is at most 4^(R-1)(4m)^K, by the induction hypotheses. By (1), the corresponding subtraction in units of Z_(j-1) is at most (5/3)^(R-1)/sqrt((R-1)!) x^K. For fixed end and (R,K) there is at most one start (moving the start left strictly increases one coordinate). Thus all mixed subtractions total at most

    S x/(1-x) <108 x=864 m^2/L < eta.

This proves the regular step.

Now let the final atom be zero, with trailing run starting after h. Resolve the pure-zero recurrence within this run. Every mixed polymer ending at its k-th group starts before the run and consumes its first k groups; any remainder of the run after it consists of pure-zero blocks. Hence exactly

    Z_(h+l) = Z^0(b_1,...,b_l) Z_h
              - sum_{k=1}^l Z^0(b_(k+1),...,b_l)
                  sum_{I ending at h+k} rho_I Z_(start(I)-1).

This is just classification by the last mixed polymer ending within the zero run; two such polymers cannot be disjoint. It also follows by substitution in the last-block recurrence. All Z on the right precede the run. The formula immediately gives the upper bound. For a polymer with R regular atoms and K total zero rows, split K into K_prev before the run and K_tail in the run. The prefix ratio to Z_h is <=4^R (4m)^K_prev, and by (2) the pure-zero suffix/full ratio is <=(2m)^k <=(4m)^K_tail. So its normalized debt is at most 4 (5/3)^(R-1)/sqrt((R-1)!) x^K. For fixed R,K there are at most K possible ends k (each consumes at least k zero rows), and then at most one start. The total debt is <=4 S x/(1-x)^2 <=864 x <1/2. This proves the first inequality of (4). Dividing that lower bound by the upper bound for the previous prefix and using the appending estimate from Section 2 yields ratio >=m^(-b)/4 >=(4m)^(-b). This includes a run at the beginning of a segment, where no mixed polymer can start before it. This completes the simultaneous induction.

Thus every decorated tiling coefficient in Section 3 is positive. Its horizontal expression is a product of ordinary normalized words and disjoint single-refinement differences, i.e. a refinement cube of the earlier integral construction. Every nonempty original C stays nonempty after refinements. The all-singleton tiling with no positive mixed pieces has fine coefficient omega_f Z_n.

## 5. Exceptional all-merged debt and reserve

If D is all regular, use the already reviewed all-regular debt estimate of the quadratic proof: removing the original empty mask from that matching expansion leaves a reserve >omega_f/(5*4^r) after paying the exact exceptional debt. Its hypotheses hold by the regular merger bound above and the same reserve recurrence. The estimate is independent of the actual positive row ratios.

Otherwise let R,K count all regular D-groups and the total rows in zero D-groups, respectively. Section 4 gives Z_n>=4^(-R)(4m)^(-K). The exceptional debt sum (from the exact treatment of C=empty) is at most omega_full S_r, S_r=(3^r-(-1)^r)/2<=3^r; the inequality follows directly by bounding each debt's marked factors (1-j/B) by (1+j/B). Since r<=R+K-1, (1) gives

    (omega_full S_r)/(omega_f Z_n)
      <= 4 * (12 alpha/sqrt(6))^(R-1)/sqrt((R-1)!) * (24m^2/L)^K
      < 4 * 3^13 * 24m^2/L < 1/2.

Here 12 alpha/sqrt(6)<5, and 5^n/sqrt(n!)<=exp(25/2)<3^13 by the exponential series. The last inequality uses H>=8 and L=10^7 H^2 m^2. The endpoint assumptions imply K>=1 in this mixed case, and R+K<=m.

Pay each exact debt -d W_C by d(W_D-W_C)-d W_D, telescoping along refinements. The remaining finest reserve is >omega_f/[8(4m)^m] in both cases. Distribute it uniformly to all nonempty C subset D using W_D=W_C+(W_D-W_C). All resulting cube terms have maximal original refinement size at most r, and the ordinary coefficient at each such C is >omega_f/[8(8m)^m]. All merger ratios were <=1, hence omega_f>=the absolute labelled weight of any C, which in turn is >=w_C (all unmarked factors are positive integers and marked factors >=1).

## 6. Effective-cut collapse and exact integer carry

Let the positive rows have indices i_1<...<i_b. For any original mask C, its effective mask E records whether there is at least one cut between each pair i_j,i_(j+1). All masks in one class have identical U_C, mu_C and W_C because intervals consisting solely of zeros contribute 1 and attaching zero rows does not change horizontal mass. Choose the representative C_E with one original boundary per marked gap, so |C_E|=|E|. The endpoints are positive, so nonempty C always gives nonempty E. This is an explicit quotient of the formal horizontal vector space, not a claim of independence of the polynomials U_E. Refinement maps preserve inclusion of effective masks.

Sum the labelled expansions of Section 5 in this effective space. For each nonempty E and r>=|E|, choose any D of size r containing C_E. It supplies positive ordinary coefficient >epsilon w_(C_E), epsilon=1/[8(8m)^m], at W_E H_(r,B) in scaled coordinates. There is no need to compare against the whole collapsed signed coefficient. Reserve gamma w_(C_E) W_E sum_{s=|E|}^q H_(s,1), gamma=epsilon/2^(q+2), whose scaled endpoint cost at r is <=gamma w_(C_E) 2^(q+1) <=epsilon w_(C_E)/2.

Each remaining positive rational coefficient of a cube based at C is converted to the integer word basis G=mu_C times that cube; for an ordinary term use U_C. Floor its multiplier after multiplying by T and including B^(r-q). The integral refinement identity from the previous proof remains valid even when a split has a zero side (then its difference is zero). The error in any formal effective coordinate U_E H_(s,1) from one floor is <=(4B)^q mu_C/mu_E: each original vertex error <=(2B)^q mu_C/mu_E and at most 2^q vertices can collapse to E. There is no error for s<|E|, since maximal original refinement size <=r and H_(r,B) has cap-one coordinates only for s>=r.

For every nonempty C the cut splits positive mass on both sides, so A!/mu_C>=binom(A,L)>=2^L. Merging rising factorials also gives

    mu_C/(T w_(C_E)) <= mu_C/A! <= 2^(-L).

Consequently total rounding error is strictly smaller than the reserved coefficient gamma T w_(C_E)/mu_E if K_records (4B)^q/gamma <2^L. A generous record bound K_records<=(100m)^(10m) follows directly from the partition expansion: <=2^m original partitions per label, <=m choices per block when splitting or telescoping a negative mixed block, <=m blocks, plus <=2m 2^m debt and reserve path terms. Grouping by decorated tiling cannot increase the count. There are <=2^m labels. Collapsing ordinary coordinates to their representatives cannot increase the count. Since H<=2m, 4B<=1.6*10^8 m^4<=(100m)^5, gamma^(-1)<=(100m)^(3m). Thus log_2(K_records (4B)^q/gamma) <=18m log_2(100m) <=1800m^2 <L.

The residual in formal effective U_E times ordinary y powers has integer coefficients: the starting formal original coefficients were integers, the exact empty-mask treatment was integral, and every subtracted rounded cube has integer formal coefficients, preserved under collapse. The cap-one H_(s,1) basis is integral unit triangular. The reserve proves all its residual coordinates nonnegative, with zeros below |E|. Reattach the exact positive empty-mask terms and specialize x=y=t, multiplying by t. All shifts are <=A since B=L<=A, and all words have degree N. This proves the theorem without scaling.

## Reproduction and limits

Run python3 sims/ZeroClusterRibbon73.py --max-rows 8. The standalone standard-library checker compares the pure-zero product with an independent signed-partition recurrence; enumerates the original nonempty partitions and every block expansion; independently reconstructs the decorated tiling coefficients by the mixed-polymer recurrence; checks the exact effective-cut rational identities, reserve and cap-one carries, including actual integer residuals at smaller diagnostic scales. It also compares small-profile weak-map counts with the cut formula. Local replay passed 6,558 pure-zero profiles, 30 equal/unequal large-scale profile certificates on 4--8 rows and five unscaled integer carries at diagnostic L=6000; these diagnostics are not an exhaustive profile classification or evidence for reducing the analytic threshold to 6000. The mathematical estimates supply the all-m quantifier.

The new pure-zero cancellation (2) and mixed-interval recurrence remove the obstruction from adjacent zero rows with long positive endpoints. They do not handle arbitrary positive short clusters: for those, W varies with the internal cut, so the pure-zero collapse is not available. Nor does the conductor cover a cut with no positive row on one side. These are explicit remaining frontiers.
