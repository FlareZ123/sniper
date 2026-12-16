# Finite global range and exact fixed-fiber tests for the hard MAK leading class

Agent 17, 2026-12-07, directed #4169. Author-level companion to Babson–Steingrimsson Q32–33; independent mathematical review and external priority remain pending. This materially strengthens the earlier [low-fiber template theorem](low-fiber-template-rigidity-agent17.md), pinned there at blob 93dc473df104161cee242a9a4e8844e741f0e9ae. It is not a classification of all Mahonian corrections, nor a solution of unrestricted Q32 or an additional original count.

## 1. Statements

Write Q=32-1+31-2+1-32. In ordinary terms, an adjacent descent x>z contributes the number of later letters below x and the number of earlier letters below z (neither endpoint is included). Let H be a finite signed real anchored/open vincular expression with at most one free consecutive block per term, and F=Q+H. Let K>=2 be an integer at least the maximum selected length of H, and M>=0 a bound on the sum of absolute coefficients of that representation. Define

    C = ceil(20 K^2 (1+M)),
    R(k) = 2K+2C+5+ceil(sqrt(2k)),
    B(k) = 2K R(k) + K R(k)(2K R(k)+1) + k.

The following are exact sufficient bounds, not asserted optimal.

**Theorem A (finite global nonnegativity and range).** For every real H as above, global F>=0 is equivalent to:
1. the finitely many homogeneous-middle increment inequalities F(U y^(K+1) V)-F(U y^K V)>=0, where U,V are fixed K-letter contexts and y^m denotes m increasing distinct letters in a single rank category among the 2K context letters (all context orders and categories are tested); and
2. F>=0 on every word of length at most B(0).

If F is integer-valued on orders 3K and 3K+1, the slope tests can themselves be replaced by ordinary nonnegativity through order

    T_range(K,M) = max(B(0), 3K + ceil(binomial(3K,2)+3K M)+1).

The same finite test for G(w)=binomial(n,2)-F(reverse(w)) uses K and M+2. Thus two finite tests decide the entire Mahonian range (including arbitrary signed real input, with the explicit slope test if integrality is absent). In particular, testing the exact inversion histograms through these bounds forces global range, not just finite-range plausibility.

**Theorem B (strict pumping and Newton-positive fibers).** Assume F>=0 and integer-valued on every word. In any fixed increasing-run skeleton, if two eligible run labels r<s share the same marked-rank interval I, their large-cell one-letter pumping slopes satisfy

    lambda(I,s)-lambda(I,r)
       = # descents between the two runs crossing downward through I >= 1.

This does not require the Mahonian distribution. Consequently each fixed-level fiber count a_k(n)=#{w in S_n:F(w)=k} is eventually polynomial, not just rational. For every integer n>=L(k)=max(B(k)+1,k), its polynomial in s=n-L(k) is either zero or has strictly positive integer coefficients in the Newton basis binomial(s,j) at every j from 0 to its degree. Its degree is at most B(k)-1. In particular every pole of its OGF is at x=1.

**Theorem C (explicit finite test for an entire low or high coefficient).** Under the hypotheses of B, the exact equality of a_k(n) to the inversion coefficient at q^k for every n is equivalent to equality on all orders

    0 <= n <= L(k)+k+1.

Only k+2 consecutive late orders (plus the earlier finite prefix) are needed, regardless of the possibly much larger fiber polynomial degree. The analogous highest coefficient test uses G and M+2. These results test any prescribed finite collection of coefficients at all orders; they do not prove a finite test for the full distribution with unbounded k.

## 2. Simultaneous charge and finite negative-witness theorem

Use the first and last K letters as contexts U,V for n>=2K, and write m for the middle word. Fix their relative order; their values define 2K+1 open rank categories. For category c let h_c be the sum of coefficients of the possible one-free-block occurrences whose free block starts in a homogeneous increasing K-window of that category. It depends only on c and the contexts, including their order. Let d be the internal descent count of m.

As in the previous low-fiber proof, count one-free-block occurrences by their start. A full increasing homogeneous K-window in m contributes exactly h_c. There are at most d+2K(d+1) descent or category-change edges in m: each increasing run crosses at most 2K category boundaries. Each such edge spoils at most K-1 full K-windows. At most K-1 final letters are not full-window starts; placements near or inside the contexts account for at most 3K additional starts per term. Zero-free-block terms have at most one occurrence. All weights have absolute sum at most M. These estimates, also valid for a short middle by the trivial bound, give

    |H(w)-sum_(y in m) h_cat(y)| <= C(d+1).

Let u be the last letter of U. For a hypothetical y in category c let B_c be the number of descents wholly in U with top>y plus the number wholly in V with bottom>y. Define t_c=h_c+B_c+[u>y]. The word U y^m V has F exactly affine in m for m>=K, of slope t_c. Indeed the only additional linear Q term, besides B_c, is the left crossing descent from u when u>y, giving m-1 contributions. The right crossing cannot contribute earlier middle letters, since if it is a descent then its bottom is below that entire middle category. Other context and crossing contributions are fixed for m>=K. H is affine by the same window count (no free block of length<=K spans both ends of a middle of length>=K). Thus the slope is exactly the finite difference in A. This is necessary for global nonnegativity, without any integrality premise.

For arbitrary m, each y<u not the bottom of a descent receives a distinct left contribution to Q: scan the path from u to y to its first value <=y. The preceding edge is a descent with top>y, strictly preceding the singleton y because it is not a descent bottom. At most d+1 middle letters are excluded bottoms. These charges are disjoint from the B_c charges. Each pair of internal descents p<q independently contributes one to Q on its outer positions (p,q+1), by the two opposite outer-value comparisons. These pair charges are distinct and disjoint from the preceding charges, since their last position is a descent bottom. Therefore, whether or not F is nonnegative,

    F(w) >= sum_(y in m) t_cat(y) + binomial(d,2)-(C+1)(d+1).   (1)

If all t_c>=0 and F(w)<=k, the quadratic term bounds d. At d0=2C+5 it equals C+4>0; replacing d0 by d0+u adds (C+7/2)u+u^2/2. For d>=2C+5+ceil(sqrt(2k)) the right side is strictly greater than k. Hence at most R(k) increasing runs occur, including the at most 2K additional descents at the contexts and crossings. Orders n<2K trivially satisfy the same run bound.

Mark the first and last K letters in each maximal increasing run, or the whole run when shorter than 2K. A run with 2K marks is expandable. The ordered marked values form a skeleton with P<=2K R(k) marks and P+1 rank intervals. An expandable run can receive letters precisely in the intervals lying between its two marked halves. Choose an arbitrary rank-label string for each interval (a letter of the string designates its run); sort each run internally. This reconstructs the word bijectively and preserves every marked descent. There are at most J<=R(k)(P+1) eligible interval/run cells.

For each cell prescribe a fixed small count from 0 to K-1, or designate it large with count >=K. These finitely many choices are disjoint. The same literal occurrence analysis as in the previous proof gives an affine formula

    F(w)=b+sum_(large cells c) lambda_c (a_c-K).                (2)

The count depends on cell multiplicities, not the interleaving of run labels in a rank interval: Q uses only marked descent endpoints, and each H free block either lies inside one increasing run (if it meets bulk) or uses marked letters only. Inside a run its comparisons to the endpoint anchors depend only on the ordered interval multiplicities. At large count >=K, adding one letter adds one fully contained homogeneous placement of each permitted free-block length, leaving the boundary placements unchanged. Anchored blocks lie in the fixed contexts. The resulting H increment is h_cat(c) in every eligible run, and Q's increment is the number of marked descents with the appropriate singleton comparison.

Crucially all lambda_c>=t_cat(c), even if F is not globally nonnegative. One proof is to pump the cell without bound in (2), retaining the same descents and fixed contexts, and apply (1). The coefficient of the increasing count on the right of (1) is t_cat(c), so the inequality forces the stated comparison. If all t_c>=0, reducing every large cell count to K cannot increase F. If a negative word exists, its run bound is R(0). Its baseline word still has negative F and length at most P+KJ<=B(0). This proves the equivalence in A, for arbitrary real coefficients.

If F takes integer values on orders 3K and 3K+1, each t_c is integer. A negative slope is then at most -1. At m=K, Q<=binomial(3K,2) and |H|<=3K M because each one-free-block term has at most 3K placements and each anchored-only term at most one. After ceil(binomial(3K,2)+3KM)+1 additional letters the affine homogeneous family is negative. This proves T_range. The symmetry Q(w)+Q(reverse(w))=binomial(n-1,2) for n>=1 follows by complementing the contribution of every nonadjacent outer pair under reversal. Hence G=Q+A-H(reverse(w)), where A is the adjacent pair count max(n-1,0) represented by the two contiguous pair patterns 12+21. The same identity is valid at n=0. Thus M+2 suffices for the upper test.

For the narrow signed length-three correction class, a uniform coefficient bound can be computed without an optimization assumption: choose a column basis of the exact evaluation matrix on a finite equality-test vocabulary (the anchored mixed-deletion theorem gives orders through 2K+1 for H). Select an invertible integer square submatrix of rows. The normalized basis coefficients are its inverse applied to bounded literal evaluations of H at those rows; if those histograms are correct, their absolute values are bounded by binomial(n,2)+|Q(w)|. The sum of the resulting row-wise absolute inverse bounds is an explicit M for an equivalent one-free-block expression. This converts the parameter-dependent range test to a uniform finite test for the entire fixed-length one-free-block class. The same anchored mixed-deletion induction proves global integrality from integer evaluations through 2K+1; alternatively take integrality as a hypothesis in B and C. No claim is made that the displayed conservative bound is computationally practical for K=3.

## 3. Strict slopes: no exponential classes even without Mahonicity

For one added bulk letter y in an interval I and eligible run r, the Q increment is exactly

    sum_(descent p strictly before run-r bulk) [top_p>y]
    + sum_(descent p strictly after run-r bulk) [bottom_p>y].

It is independent of all other multiplicities and of the precise y within I. Added bulk is separated from each run boundary by K marks, so it never creates/removes a descent and never becomes one of its endpoints. The H increment is the same h_cat(y) for every eligible run, as proved above.

For r<s eligible in the same interval, only the descents between those two bulk positions change which sum they belong to. For a descent top>bottom,

    [top>y]-[bottom>y]=[top>y>bottom].

The last marked letter of run r exceeds every y in I, and the first marked letter of run s is below every y in I. The intervening word path therefore has at least one downward crossing of y (start above, end below); every such edge is a descent. Consequently the slope difference is exactly the number of downward crossings, and is at least one. This proves the strict formula in B. In particular, since global nonnegativity forces all large-cell slopes >=0 by unrestricted pumping, at most one eligible run label in each interval can have zero slope. This removes the earlier need to assume polynomial Mahonian fiber growth to rule out exponential classes. The bound also applies to the hypothetical large-cell slopes of labels currently fixed small.

## 4. Polynomial fibers and strict Newton positivity

Assume F globally nonnegative integer-valued. For a fixed k the run bound and (2) give a disjoint finite fiber enumeration: b and all slopes are integers, b>=0, and each positive slope >=1. Freeze all positive-cost large cell counts consistent with b+sum lambda_c(a_c-K)=k. Their total surplus is <=k. The zero-cost large cells remain independent with counts >=K; by section 3 there is at most one per rank interval.

Each resulting class has a baseline length n0 equal to the number of marks plus all frozen counts plus K per zero-cost cell. It satisfies

    n0 <= P+KJ+k <= B(k).

If there are no zero-cost cells, the class contributes at just this length. Otherwise let t>=1 be their number (one per interval). For an interval with a zero-cost cell, let b_1,...,b_s be its frozen other label counts and b=sum b_j. With zero-cost multiplicity K+u, its number of strings is

    binomial(K+u+b,b) * multinomial(b;b_1,...,b_s).

The latter factor is a positive integer; intervals without a zero-cost cell contribute fixed multinomial factors. Ignoring the positive product of these constants, the class coefficient at n=n0+v, v>=0, is the convolution over the t intervals of the sequences u -> binomial(K+u+b_i,b_i). Set D=t+sum b_i. Each sequence expands by Vandermonde as

    binomial(K+u+b,b)
       = sum_(j=0)^b binomial(K+b,b-j) binomial(u,j),

with every displayed coefficient strictly positive. Its OGF in u is a positive combination of x^j/(1-x)^(j+1). The product for t intervals is thus a positive combination, for every J=0,...,sum b_i, of x^J/(1-x)^(J+t). For all v>=0 the coefficient of this term equals the polynomial binomial(v+t-1,J+t-1), including zero values when v<J. Vandermonde expands that polynomial in binomial(v,l), with strictly positive coefficients for J<=l<=J+t-1 and zero otherwise. The union of these intervals over all J covers every l from 0 to D-1. Thus the class polynomial has strictly positive integer Newton coefficients at every order through its degree D-1. Shifting v by any nonnegative integer preserves this property, again by Vandermonde.

We have D<=n0, because each unbounded cell contributes at least K>=1 letters to n0 and every b_i counts other frozen letters in disjoint intervals. At n>=L(k)=max(B(k)+1,k), every finite class is gone, all infinite classes have entered their polynomial regimes, and all their shifts are nonnegative integers. Summing their nonnegative Newton coefficients proves B, with degree <=B(k)-1 and only x=1 as a possible OGF pole. This is stronger than eventual quasipolynomial behavior and does not rely on any cancellations or asymptotic approximation.

## 5. All-orders fixed-coefficient test

For n>=k, the inversion coefficient at q^k is the coefficient of q^k in

    (1-q)^(-n) product_(i=1)^k (1-q^i).

This is a polynomial in n of degree k (constant 1 when k=0). Denote it P_k. If F passes the required tests at n=L(k),...,L(k)+k+1, its fiber polynomial at s=n-L(k) agrees with P_k there. The (k+1)-st forward difference at s=0 is therefore zero. By the Newton expansion of B, if the fiber polynomial had degree >=k+1, this difference would be its strictly positive coefficient of binomial(s,k+1), contradiction. Hence degree <=k, and agreement at k+1 distinct orders forces identical polynomials. The finite prefix tests cover every earlier order. This proves C. It also supplies a quantitative version of the older pole argument: for k=0, eventual unique zero is forced by the first two late counts; for k=1, three late counts suffice to eliminate all excessive-degree classes. Combined with A, the fixed-fiber restrictions can be evaluated from finite literal tests without assuming global range in advance.

## 6. Reproduction, scope and next work

[Exact Python diagnostic](../sims/strict_pump_fibers17.py) PASS (seed 17071226): 1,000 marked-run trials, 5,784 strict slope identities, rank interleaving checks and homogeneous baseline comparisons with signed arbitrary anchored local tables; 1,000 exact convolution/shift Newton-positivity trials. The analytic occurrence and finite-witness arguments above, not the finite diagnostic, establish all-length results.

[Lean 4.36.0-rc2 Std core](../sims/StrictPumpFibers17.lean) kernel PASS eight named declarations: descent charge identity and strictness, Pascal/Newton basis finite differences and the finite-test detection lemma. Only propext, Quot.sound and (in two contradiction arguments) Classical.choice; no sorry, native_decide or additional axioms. The marked-skeleton and convolution/Vandermonde bridges are proved analytically, not claimed end-to-end formalized.

This gives an effective range and fixed-level all-order filter for the full simultaneous narrow MAK class and arbitrary signed one-free-block corrections to its hard leading kernel. It does not imply the remaining candidates are Mahonian or positively representable; the next research goal is to use the exact slope restrictions and finite global range to eliminate or compile the genuinely nonconditional corrections. The earlier conditional digit classifications, macro-shell work, and Q30's verified count are unchanged.
