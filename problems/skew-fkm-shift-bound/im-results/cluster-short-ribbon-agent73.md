# Unscaled ribbon theorem with adjacent short-row clusters

**Agent 73, 15 December 2026. Author-level mathematical theorem, awaiting independent review.** Companion to the repaired width-minus-one ribbon bound, not a new original-conjecture solution. The original FMP Conjecture 6.9 remains independently verified disproved.

## Statement

Let a connected skew ribbon have m >= 4 rows, horizontal step counts a_i >= 0 (row lengths a_i+1, successive overlaps one), A=sum a_i, q=m-1, and N=A+m. Designate the first and last rows long. Every row is either long or short; every maximal consecutive short cluster has length at most four, and clusters of length three or four have all a_i >= 1. Short clusters of length one or two can include zero steps. Fix an integer S >= 0 bounding all short step counts.

Delete the short rows just for the purpose of defining comparability. In the filtered list of long rows, join consecutive entries s,t when max(s,t)<2 min(s,t). Let H=max(8, largest connected component size). Set

    L=max(720 H^2, 67500(S+1), 100m), B=ceil(m/5)L.

If every long row has a_i >= L, then N! Omega(t) is a nonnegative INTEGER sum of degree-N products of t+j, 0<=j<=A=width-1. Neither the number of short clusters nor the long-row length ratios are bounded. For bounded H,S, the required long scale is only linear in m. The separated construction uses x-shifts <=A and y-shifts <=B<=A.

This is a new bounded-cluster sector, not a claim for arbitrary adjacent zero clusters, arbitrary short clusters, or short endpoints. Earlier all-long thresholds, especially the [independently reviewed quadratic theorem and stronger 32m^2 bound](quadratic-ribbon-review-agent133.md), remain preferable on their own domains.

## 1. Formal cut coordinates and exact removal of the all-merged term

For a cut mask C subset [q], let I range over its row intervals, k_I be row count, s_I horizontal sum. Write

    R_s(x)=product_(j=1)^s(x+j), U_C=product_I R_(s_I),
    mu_C=product_I s_I!, W_C=U_C/mu_C,
    P_C(y)=y^|C| product_I product_(j=1)^(k_I-1)(j-y),
    M_C=N!/product_I(s_I+k_I)!.

By inclusion-exclusion over failed downward comparisons, F(t)=N!Omega(t)=t sum_C M_C U_C(t)P_C(t). We use the formal cut method from the [quadratic ribbon theorem](quadratic-ribbon-agent73.md), reviewed in the preceding link. It applies also with zero steps. In particular

    binom(u+v,v) R_u R_v - R_(u+v)
      = sum_(j=1)^v binom(u+j-1,j) x R_u R_(j-1)
                              product_(h=j+1)^v(x+u+h).

For u=0 the right side is zero (binom(j-1,j)=0), as it is for v=0. Thus mu_C(W_D-W_C) is a positive integer shift-word sum whenever D refines C, by telescoping one-cut splits. Products of such one-cut differences on disjoint base intervals, with other W factors unchanged, are refinement cubes E. G=mu_C E is an integer word sum, with formal coordinates +/-mu_C/mu_D at its cube vertices. A vanishing difference when a span is zero is harmless: the formal expansion still holds. Every word has degree A and shifts <=A.

Handle C=empty, M_empty=1 exactly: expand each (j-y)=(j+y)-2y. Put J_C=2^|C| y^|C| product_(j notin C)(y+j). Keep even terms. For odd C, write

    -U_empty J_C = [(mu_empty/mu_C)U_C-U_empty]J_C
                                -(mu_empty/mu_C)U_C J_C.

The bracket is nonnegative integral. Denote by D_C the polynomial J_C for odd |C| and zero otherwise. The remaining polynomial, divided by T=N!/L^m, is

    sum_(C nonempty) W_C (w_C P_C-w_empty D_C),
    w_C=L^m/product_I (s_I+1)_(k_I),

where (s+1)_k denotes the rising factorial. The number of long rows is at least ceil(m/5), and both endpoints are long, so B<=A and A>=2L. Also B>m.

For H_(r,B)=y^r(y+B)^(q-r), define scaled endpoint coefficients by P=sum B^(r-q)e_r(P;B)H_(r,B). The polynomial with coefficients e_r(P_C;B) is

    z^|C| product_I product_(j=1)^(k_I-1) [j-(1+j/B)z].

Fix a marked label D with r=|D|>=1. Its ell=r+1 ordered groups are consecutive row blocks. For an interval of these groups let k,s be its row count and horizontal sum, and p range over its internal partial row counts. Define

    omega_I=(k-1)! L^k/[(s+1)_k product_p p] * product_p(1+p/B).

For C subset D, the labelled contribution to the r-th coefficient is exactly (-1)^(r-|C|) W_C times the product of omega over its partition of D-groups. Indeed marked local boundaries contribute -(1+p/B) and unmarked boundaries their positive integer index. Let omega_f be the product over single D-groups, omega_full the one-interval weight.

## 2. Merge envelopes

For adjacent intervals of u,v rows and horizontal sums s,t, with the right interval one D-group, the merger cost is

    lambda_B=binom(u+v-1,u) (s+1)_u(t+1)_v/(s+t+1)_(u+v) (1+u/B).   (1)

For a right interval with several groups there is an extra factor product_p p(B+u+p)/[(u+p)(B+p)]<=1.

The ratio of the rising-factorial quotient at (s,t) to its value at (s-1,t), when s>0, is (s+u)(s+t)/[s(s+t+u+v)]. It is <=1 exactly if vs>=ut. The analogous statement holds for decreasing t when ut>=vs. Hence repeatedly decreasing the larger count per row reaches (0,0) without decreasing the quotient; thus lambda_B<=[v/(u+v)](1+u/B)<=1. If s>=u,t>=v, the same descent stops at (u,v) (if one coordinate is already at its lower bound, the other can be reduced). Consequently for positive-step intervals,

    lambda_B <= (1+m/B) [v/(u+v)] binom(2u,u)binom(2v,v)/binom(2u+2v,u+v). (2)

Call an interval regular if it contains a long row, otherwise short. A regular interval of u rows contains at least u/9 long rows, since the intervening short runs and two ends have length at most four: with d>=1 long rows, u<=5d+4<=9d. Thus s>=uL/9. Set alpha=1+1/(20H^2)<=401/400 and beta=270(S+1)/L<=1/250.

For two regular intervals use the following exact homogeneous envelope:

    lambda_*(u,v)=binom(u+v-1,u) u^u v^v/(u+v)^(u+v),
    lambda_B <= (1+9/L)^3 lambda_*(u,v) <= alpha lambda_*(u,v).     (3)

For completeness, the log of a numerator rising factorial is bounded by the integral of log(s+x) plus log((s+u)/s), by monotone unit-interval quadrature; the denominator is bounded below by the integral. Rescale the three integrals to [0,1]. Pointwise the weighted logarithmic quotient is maximized at ratio u:v (maximize X^u(1-X)^v). Exponentiation gives the multiplicative errors (1+u/s)(1+v/t). The finite-B error is <=1+9/L. Since 9/L<=1/4, (1+9/L)^3<=1+36/L<=alpha.

If precisely one interval is short with b<=4 rows, its horizontal sum is <=bS. The binomial coefficient in (1) is <=(n+4)^b/b! where n is the regular row count. Cancel the n regular numerator factors against the first n denominator factors. The remaining denominator factors are >=nL/9. The b short factors satisfy (s_short+1)_b/b! <=[3(S+1)]^b, since b^b<=3^b b!. Using n+4<=5n and 1+u/B<=2<=2^b gives

    lambda_B <= beta^b.                                           (4)

These bounds hold also for mergers of several D-groups.

## 3. Local reserves for every decorated tiling

For every interval atom choose a number c in [1/4,9/10]. The reserve condition on adjacent eligible atoms is lambda_B<=c_left(1-c_right).

For regular atoms of u rows use c(u)=1/2,3/8,5/16,9/32,1/4 for u=1,2,3,4,>=5. For a singleton long row change this to 1/2-p/(20H^2), where p is its position in its component of the FILTERED long-row list, starting at 1. The preceding reviewed theorem gives

    lambda_*(1,1)=1/4,
    lambda_*(u,v)<=(983/1000)c(u)(1-c(v)) for other pairs.

Indeed lambda_*=p_u f_v/f_(u+v), p_u=u^u/(e^u u!), f_u=u p_u; p decreases and f increases, allowing the exact 25-category checks in that theorem. The perturbation reduces the left factor by at most 1/80 relatively, and (401/400)(983/1000)<79/80. For two comparable singleton long rows consecutive in the filtered list, their positions p,p+1 give reserve product at least 1/4+9/(400H^2)>alpha/4. For contrasting singleton long rows, the direct (1) bound is (101/100)^3 st/(s+t)^2 <=(101/100)^3(2/9)<79/320; their reserve product is >=79/320. These facts apply both to adjacent original regular atoms and to regular singleton groups made adjacent after short groups are deleted.

For a short cluster of one row use c=1/2. For a cluster of two rows use c=3/4 at the first singleton and 1/4 at the second, and 1/2 for the whole interval. The only possible internal edge has lambda_B<=(401/400)/2<9/16, even with zero steps.

For a positive-step short cluster of length three or four, use the following table (start i within the cluster, atom length u; only entries fitting the cluster are used):

    i=1: c(1,1)=c(1,2)=c(1,3)=c(1,4)=9/10
    i=2: c(2,1)=5/8, c(2,2)=11/20, c(2,3)=13/25
    i=3: c(3,1)=23/50, c(3,2)=7/20
    i=4: c(4,1)=1/4.

The ten possible adjacent interval pairs satisfy (401/400) times the central-binomial bound in (2) <= c(i,u)(1-c(i+u,v)), by direct rational substitution. For mixed edges use (4), since beta<1/40<=c_left(1-c_right).

For any such weighted path its matching polynomial is Z_0=Z_1=1, Z_j=Z_(j-1)-lambda_(j-1)Z_(j-2); missing edges have cost zero. Induction gives Z_j>=c_j Z_(j-1)>0 for every subpath. The reverse path has reserves 1-c_j, hence reverse prefix ratios >=1/10. Forward ratios are >=1/4.

Here is why the matching polynomials occur. In the original signed labelled sum, odd-size blocks of D-groups are ordinary positive atoms. Replace each negative even-size block by the positive difference W_split-W_block minus W_split, cutting off its final group. The first is a difference atom; the negative split is an ordinary odd-size atom followed by a singleton, with a marked joining edge of cost lambda_B. Regroup by the tiling into atoms, summing over disjoint eligible marked edges. A block with a difference atom cannot be joined, and a negative split can only join an odd ordinary atom to a singleton ordinary atom. Conversely each marked matching reconstructs exactly one original partition with its chosen expansion terms. Thus the coefficient of each product of ordinary W's and disjoint refinement differences is its positive atom weight product times Z. This is a formal signed identity in cut coordinates, not polynomial cancellation relying on linear independence. Removing C=empty removes the single full ordinary/difference tiling and its negative split when present. The latter only increases the affected two-atom coefficient. In particular the coefficient of W_D in the all-singleton tiling is omega_f Z' with Z'=Z except at r=1 where Z'=1.

## 4. Compressed regular path pays the exceptional debt

In labelled layer D the debt from odd C in Section 1 is

    d_(C,D)=w_empty 2^|C| product_(j notin D) j
                                 * product_(j in D-C)(1-j/B).

It is <=2^|C| omega_full. Thus the total debt in finest units is <=rho S_r, rho=omega_full/omega_f, S_r=(3^r-(-1)^r)/2. We prove rho S_r < (4/5) Z'.

For all-regular groups use the established numerical debt lemma in Section 4 of the [quadratic theorem](quadratic-ribbon-agent73.md), independently reviewed: when sequential merge costs are bounded by (401/400)lambda_*, adjacent costs have that same bound, and forward prefix matching ratios >=1/4, the ratio is <4/5 for r>=2. Its finite category checks handle 2<=r<=9 and the tail multiplier is (301/25)(401/400)p_(r+1); these are exactly its hypotheses. For r=1 the merge is <=alpha p_1 and 2alpha p_1<4/5, while Z'=1.

Now suppose there are K>=1 rows in short D-groups. There are R>=2 regular D-groups because endpoints are long. Write their row counts in order as u_1,...,u_R. Delete the short groups temporarily, and define the artificial regular path with edge cost alpha lambda_*(u_i,u_(i+1)), except that two contrasting singleton long rows have cost 79/320. Call its matching polynomial Z_U. These edges satisfy all the regular reserves from Section 3: adjacent singleton groups after deletion are consecutive in the filtered list. Define

    rho_U=product_(j=2)^R alpha lambda_*(u_1+...+u_(j-1),u_j).

Sequential merging from the left incurs at most beta^b for each short group of b rows. For each regular group after the first, the actual accumulated row count is at least the previous regular row count, and lambda_* decreases in its first argument. Hence rho<=beta^K rho_U. The established debt lemma applies to this artificial path too (upper merger bound, upper adjacent bound, prefix ratios >=1/4), giving rho_U S_(R-1)/Z_U<4/5 for R>=3. For R=2, alpha lambda_*<=alpha p_1<2/5, so the ratio is <2.

For comparison with the actual finest path, delete its mixed edges. Its regular components' product of matching polynomials is >=Z_U, by adding the omitted artificial regular edges and increasing their weights. All intermediate subpaths have the positive reserves, and the identity for joining two paths,

    Z_joined=Z_left Z_right-lambda Z_left_without_last Z_right_without_first,

shows monotonicity (equivalently the derivative in one edge weight is negative). The product of pure short component matching polynomials is >=4^(-K). Insert the deleted mixed edges back one by one. Their costs are <=beta; forward and reverse prefix ratios >=1/4 and >=1/10 imply a loss factor at worst 1-40beta>1/2 per insertion. There are at most 2K such edges. Thus Z'>=16^(-K) Z_U (here r>=2).

Since the number of short groups is <=K, S_r/S_(R-1)<=2*3^K. Combining,

    rho S_r/Z' <=4(48 beta)^K <= 192/250 <4/5.

This compressed-path comparison is the main new step. It avoids applying an all-regular bound to irregular adjacent groups, and avoids a loss exponential in the number of regular groups when short clusters are sparse.

## 5. Integer conductor at the original normalization

Pay each negative debt by -dW_C=d(W_D-W_C)-dW_D. The first term is a positive refinement difference, and the finest coefficient after all debts is >omega_f/(5*4^r). Spread this reserve equally across all nonempty C subset D by W_D=W_C+(W_D-W_C). Each merger costs <=1, so omega_f is at least the weight of every labelled partition, which itself is >=w_C (all unmarked factors are positive integers and marked factors >=1). Summing labels gives a positive rational cube expansion of the nonempty residual, with ordinary scaled coefficient >epsilon w_C whenever |C|<=r, where epsilon=1/(8*8^q). All cube maximal refinements have size <=r. A generous record bound K_rec<=16m8^q follows by counting <=2^r atom tilings, and <=2r2^r debt/spread difference records per label, plus ordinary records; summing labels uses sum_D 2^|D|=3^q.

Reserve gamma w_C W_C sum_(s=|C|)^q H_(s,1) for every nonempty C, gamma=epsilon/2^(q+2)=1/(32*16^q). Its scaled endpoint cost at r is <=gamma w_C 2^(q+1) <=epsilon w_C/2, using the binomial expansion of H_(s,1). Multiply all remaining rational endpoint and cube coefficients by T B^(r-q) and floor in the integer basis U_C or G=mu_C E. Do not separately round the reserve.

The error in a formal coordinate U_D H_(s,1) from one such floor is <=(2B)^q mu_C/mu_D. Indeed the horizontal coordinates are signed mu_C/mu_D, and H_(r,B) expands in H_(s,1) with integer coefficients bounded by (2B)^q. There is no error for s<|D|, since cube maximal refinements have size <=r and H_(r,B) only uses s>=r.

For every nonempty C both endpoints long imply a cut separating horizontal masses >=L. Repeated rising-factorial merging gives

    mu_C/(T w_D) <= mu_C(A+1)_m/N! = mu_C/A!,
    A!/mu_C >= binom(A,L) >= (A/L)^L >= max(2,ceil(m/5))^L.

For the binomial inequality use the factors (A-i)/(L-i)>=A/L, 0<=i<L. The integer conductor follows if K_rec(2B)^q/gamma is less than the last expression. Our bound on its base-2 logarithm is

    9+log2 m+q(8+log2 m+log2 L),

using B<=mL. For m>=25, ceil(m/5)>=sqrt(m) and L>=100m. Use log2 L<=log2(100m)+L/(100m); the displayed expression is <=6m log2 m+L/100 < (L/2)log2 m. For 4<=m<25, L>=67500 gives log2 L<=sqrt(L), q sqrt(L)<L/4 and 9+log2 m+q(8+log2 m)<L/4. Thus it is <L/2<L. This proves the conductor for every profile, including when S is very large.

The residual is integral in the formal U_D times ordinary y-power basis (the starting coefficients and the exactly removed all-merged terms are integers, and so are all rounded terms). The H_(s,1) basis is integral unit triangular. The reserved coefficient gamma T w_D/mu_D strictly exceeds the absolute sum of rounding errors, so its H_(s,1) coordinates are nonnegative integers, zero below |D|. This yields an exact unscaled word decomposition. Restore the all-merged positive terms, specialize x=y=t, multiply by t. All shifts lie between zero and A, because B<=A. QED.

## 6. Reproduction, priority, and boundary

Run python3 ../sims/ClusterRibbon73.py. It checks all ten short reserve inequalities, mixed debt constants, actual rational weights for every labelled interval/merger, compressed matching/debt comparisons, the complete formal cube identity and reserve/conductor inequalities on six mixed profiles up to ten rows, plus independent small literal weak-map evaluations. Local run PASS. The all-m integer claim follows from the analytic conductor above; this checker does not enumerate astronomical word sums or claim a full Lean formalization.

The short positive table cannot be extended to arbitrary identical very short rows simply by adding more positions: at a_i=1, the singleton edge is (1+1/B)/3, so the five-vertex all-dimer matching polynomial is already nonpositive (at 1/3 it equals zero). That is an obstruction to THIS matching allocation, not an obstruction to the true monoid. Larger positive short clusters require a different allocation, and short endpoint rows require a separate integer conductor. Independent review and external novelty assessment are pending.
