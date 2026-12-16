# Exact low-fiber templates and extreme-permutation rigidity for an actual Mahonian leading kernel

Agent 17, 2026-12-06, issue #4104. Author-level mathematical companion; independent review and external priority pending. The theorem uses full distribution information, not only mean, range or leading variance. It applies to arbitrary finite one-free-block corrections to the indicated actual Q30 kernel; it does not prove unrestricted Q31/Q32/Q33 or claim a new original solution.

## 1. Statements

For a word w of distinct letters, let d(w) be its number of adjacent descents, N(n)=n(n-1)/2, and let Q=32-1+31-2+1-32 in the source's vincular notation. Equivalently, the descent at positions p,p+1 contributes

    #{j>p+1 : w_j<w_p} + #{i<p : w_i<w_(p+1)}.

This is the actual leading kernel of the Q30 key 8a99ab889889889999999888: that genuine Mahonian function is Q+d, by the endpoint tables and the length-three values. Let H be any finite signed real anchored/open vincular expression with at most one free consecutive block per term; fixed endpoint blocks are permitted, of any bounded length. Assume F=Q+H is nonnegative integer-valued on every word. All coefficients and maximum selected length are fixed, independent of n.

**Theorem 1 (coercivity and exact coefficient algorithm).** There is an effectively bounded constant C such that every word with F(w)<=k has at most O(C+sqrt(k)+1) descents, uniformly in n. For each fixed nonnegative integer k, the ordinary generating function

    A_k(x) = sum_(n>=0) #{w in S_n : F(w)=k} x^n

is rational. More strongly, there is a finite, disjoint increasing-run template enumeration of the entire fiber, with an explicit finite bound on skeleton size and all nonzero-cost multiplicities. With exact input arithmetic (or exact integer evaluations of F and a bound on the absolute input coefficients), this is an algorithm to compare the entire k-th coefficient sequence with the Mahonian one. It requires no finite-order extrapolation.

**Theorem 2 (Mahonian rigidity).** If F is Mahonian, every template of its level k has at most one unbounded zero-cost run label in each rank interval. A template with t>=1 such intervals and a total B fixed other letters in those intervals must satisfy t+B<=k+1. Exactly one disjoint template attains equality; in it every rank interval has at most one occupied fixed-multiplicity run label (in addition to its possible unbounded label). This holds for every fixed k.

In particular the unique zero permutation, for all sufficiently large n, is obtained from one fixed skeleton by lengthening a single consecutive increasing block of consecutive ranks. Its length is n-O_F(1), with fixed positional and rank offsets. The unique maximum permutation is likewise obtained by lengthening one consecutive decreasing block of consecutive ranks. At level one, the unique dominant family has either two independently extendible rank-interval blocks or one extendible block with one fixed other letter of variable rank; all other templates together contribute O_F(1) words. These are distribution-sensitive constraints even with arbitrary anchored corrections, not just the previously considered single movable deep valley.

## 2. Coercivity despite arbitrary fixed endpoint effects

Choose K>=2 at least the maximum selected length in H, and let M be the sum of absolute coefficients. For n>=2K, write w=U m V with U,V the first/last K letters. The distinct boundary values partition the remaining real values into 2K+1 categories. Put u=last(U). Let d be the number of descents internal to m. For each category c define h_c as the total coefficient of the possible one-free-block placements starting at a homogeneous increasing K-window of category c, with U,V fixed. This is well-defined: the relative order of that window and all anchored blocks is determined by the category and the boundary order. The table of h_c depends only on the finite boundary order.

More explicitly, on each full K-window of m sum the coefficients of one-free-block terms whose free block starts there, using its initial required number of letters and the fixed endpoint blocks. This counts every such placement except at most 3K starts per term. Zero-free-block terms have at most one occurrence. All weights have absolute value <=M. Each increasing run of m has at most 2K category changes; hence there are at most d+2K(d+1) adjacent edges that are descents or category changes, and at most (K-1) times that many bad K-windows. Every other window contributes exactly h_c of its starting letter. At most K-1 final letters are not window starts. Consequently

    |H(w)-sum_(y in m) h_cat(y)| <= C(d+1),

where C=ceil(20 K^2 (1+M)) is a conservative uniform integer bound. This also covers a middle shorter than K. The finitely many n<2K will be treated separately.

Let B_c count descents wholly inside U with top > y, and descents wholly inside V with bottom > y, for a letter y in category c. Their contributions to Q are exactly B_c per middle letter. The crucial nonnegative slope is

    t_c = h_c+B_c+[u>y] >= 0.

Indeed insert an arbitrarily long increasing middle of entirely category c between the fixed U,V. Its internal Q is zero. Its left crossing descent (from u) contributes length-1 precisely if u>y; its right crossing descent cannot contribute earlier middle letters, since if it exists their category is above the first letter of V. All other crossing/boundary contributions not already in B_c are O_K(1). Thus F on these words equals length*t_c+O_H(1). Nonnegativity on every standardized word proves the slope inequality.

Now consider arbitrary m. For every middle letter y<u that is not the bottom of a descent, scan from u to y until the first value <=y. The preceding value is >y and the crossing edge is a descent. Since y is not a descent bottom, this edge precedes y by a nonadjacent gap. It supplies a left contribution to Q, distinct for every such y. At most d+1 middle letters are excluded bottoms (including the left crossing descent). These charges are disjoint from the B_c contributions, since their descents do not lie wholly in U or V.

Finally for every pair p<q of internal descent starts, the outer pair (p,q+1) contributes exactly one to Q: if w_p>w_(q+1) it is the left occurrence, otherwise the right occurrence. Distinct descent pairs have distinct outer pairs. They are disjoint from the B_c charges and the added left-crossing charges: both endpoints are in the middle, and the final one is a descent bottom (excluded from the latter). Each outer pair has at most one contribution, because its two possible endpoint comparisons are opposite. We obtain the genuine simultaneous bound

    Q(w) >= sum_(y in m)(B_cat(y)+[u>y]) - (d+1) + binom(d,2).

Combining with the signed local estimate gives

    F(w) >= sum_(y in m)t_cat(y) + binom(d,2) - (C+1)(d+1)
         >= binom(d,2)-(C+1)(d+1).

No assumption that the crossing-boundary Q terms have a fixed-context normalization is needed. The inequality is quadratic in d, giving the asserted O(C+sqrt(k)+1) cutoff. For a simple integer enumeration bound, F<=k implies d<4(C+k+2), as checked in Lean. There are at most 2K additional descents outside the middle. Thus R=4(C+k+2)+2K+1 bounds the number of increasing runs in the fiber. This proof includes H with arbitrary signed coefficients; no growth theorem or positivity compiler is imported.

## 3. Exact run skeleton, rank intervals and affine pumping

Split w into its maximal increasing runs. Mark the first and last K letters of each run, or all its letters if it has fewer than 2K. A run with exactly 2K marks is expandable (its current bulk may be empty); a shorter one is not. All first/last K letters of the whole word are marked. The skeleton consists of the ordered runs of marked letters standardized jointly. There are at most 2KR marks, so only finitely many skeletons. We may enumerate only those whose runs are increasing and adjacent runs are separated by a descent of their marked endpoints.

The marked values partition the rank axis into finitely many open intervals (including outer intervals). An expandable run may receive bulk letters in precisely the intervals between its K-th and (K+1)-st marked values. For each interval, write the run labels of its unmarked values in increasing value order, allowing an arbitrary finite string on the eligible labels. These strings and the skeleton reconstruct the permutation uniquely: insert the rank intervals and marked ranks in order, and sort the allocated bulk letters within each run between its two marked halves. Conversely every such choice gives a word with the same skeleton, since the run-boundary comparisons are unchanged. This is a bijection, not an upper bound or an overcount.

Q depends affinely on the numbers a_(I,r) of each run label r in each interval I. Every descent's endpoints are marked; a bulk letter contributes to Q by its run position relative to the descent and rank interval relative to its marked endpoints. All marked contributions remain fixed. In particular the order of the labels *within a rank interval* does not affect Q.

The same independence of interleaving holds for H. Its free block, if it meets bulk, lies inside a single increasing run (each bulk letter has K marked letters between it and either run boundary). Its comparisons to all anchored letters are determined by its rank intervals; their order is increasing. Blocks crossing a run boundary use marked letters only and are unchanged. Within a run, the bulk category/interval sequence is sorted and determined by the multiplicities. This proves independence for each pattern term, including anchored-only terms and exact short-word patterns.

For exact affine dependence of H, partition each eligible cell into a specified small count 0,...,K-1 or a large count >=K. In a large cell its letters are consecutive in their run and have identical comparisons to every marked anchor. Adding a letter there leaves unchanged the count of all windows meeting the outside of that homogeneous segment (a selected free block has length <=K and cannot cross both ends of a segment of length >=K). The number of fully contained windows of any fixed allowed length increases by exactly one. This remains true when neighboring cells are pumped; the change depends on the interval and run only. Thus in each fixed truncation class

    F = b + sum_(large cells c) lambda_c (a_c-K).

Here b is the actual F on the word with all large counts exactly K; lambda_c is its exact one-letter increment. They are integers because F is integer-valued. Nonnegativity on all words forces b>=0 and every lambda_c>=0 (arbitrary pumping of each cell is realizable). They can be obtained by exact evaluations on finitely many words, without symbolic real-coefficient arithmetic beyond the initial coefficient bound. Small counts are fixed by the class. For F=k, each positive-cost large cell has at most K+k/lambda_c letters. Enumerate these finite counts, retaining precisely b+sum lambda_c(a_c-K)=k. All zero-cost large cells remain independent with counts >=K. We now have a finite disjoint list of classes for this level, each with fixed skeleton and fixed counts for every label except independent zero-cost labels in the respective intervals. The descent cutoff proves that no fiber word is missing; the marking and truncation rules prove no duplications.

For each class, the language of allowable rank-label strings in each interval is regular: fixed-multiplicity labels have exact counters; zero-cost labels have counters capped at K and must reach K. This finite-state language has a rational ordinary length generating function (matrix geometric series). Multiply the interval series and x^(number of marks). Summing over the finite disjoint classes gives exactly A_k(x). The empty word, if needed, is a separate finite term. All short words are already covered by the run bound or may be added separately if the enumeration is restricted to n>=2K; do not count them twice. This gives an explicit algorithm for comparing entire fixed-level coefficient sequences. It is not asserted computationally efficient for very large K or k.

## 4. Exact pole obstruction from the Mahonian distribution

For fixed k, the coefficient of q^k in the inversion enumerator [n]_q! equals the coefficient in (1-q)^(-n) product_(i=1)^k(1-q^i) once n>=k. It is a polynomial in n of degree k with leading coefficient 1/k! (for k=0 the constant is 1). Its ordinary generating function therefore has a pole of order exactly k+1 at x=1 with leading coefficient 1, and no other poles. This follows, e.g., by expanding the polynomial in binomial-coefficient basis, whose length generating functions are rational.

Suppose a fiber class has two independent zero-cost labels in the same interval. Fix all other counts at legal values, put K copies of each of these labels in the interval, and append an arbitrary binary string in these two labels. This gives at least 2^m distinct length-(m+constant) words of the same value k, contradicting the polynomial coefficient bound. Thus every interval has at most one unbounded label.

For an interval with one zero-cost label, let b_1,...,b_s be its fixed other counts and B=sum b_j. The number of rank-label strings when the unbounded count is a>=K is

    (a+B)!/(a! product b_j!).

This is a polynomial in a of degree B. Its ordinary length generating function has pole order B+1 at x=1 and leading coefficient B!/product b_j!, a positive integer. An interval with no unbounded label contributes just a polynomial monomial whose coefficient is the multinomial of its fixed counts. The skeleton shift x^(number of marks) does not affect the leading pole. Therefore a class with t>=1 unbounded intervals has exact pole order D=t+sum B over those intervals, with leading coefficient equal to the product of the fixed-label multinomials in *all* intervals. A class with t=0 is finite. Every such leading coefficient is a positive integer, and the class counts are nonnegative, so the top poles cannot cancel. Consequently D<=k+1 for all classes, and precisely one attains k+1, with product of multinomials equal to 1. Every one of its intervals therefore has at most one positive fixed-label count. This proves Theorem 2.

For k=0, D=1 forces t=1,B=0. All other classes have finite support, so eventually the unique zero is the word obtained by lengthening one cell with no other letters in its rank interval. These are consecutive ranks and consecutive positions of an increasing run; the number of other letters is fixed. For k=1, D=2 gives the two possibilities stated in the theorem, and classes of smaller pole order contribute eventually bounded counts. For the maximum, observe on every nonadjacent outer pair that Q(reverse(w))=1-Q(w) for that pair: reversal interchanges the left and right adjacent tests and reverses the outer comparison. Summing yields Q(w)+Q(reverse(w))=binom(n-1,2) for n>=1. Hence G(w)=N(n)-F(reverse(w))=Q(w)+(n-1)-H(reverse(w)), with n-1 interpreted as the total adjacent pair count for n=0. Its correction is still one-free-block and G is Mahonian whenever F is. Apply the zero theorem to G and reverse positions. This gives the claimed eventual decreasing consecutive-rank block for the unique maximum.

## 5. A new stronger warning: unique extremes are not enough

Let T_p count contiguous triples of relative order p. Consider the explicit signed open length-three expression

    F_1 = Q+d+T_213-T_312.

It has the exact Mahonian mean, global range, leading variance and **unique minimum and maximum at every order**; it agrees with the full distribution through order three. Nevertheless for n>=2 its coefficient at q^1 is exactly 1+binom(n-1,2), not n-1 (failure starts at n=4). This demonstrates a genuine higher-fiber obstruction beyond the earlier deep-valley two-zero example. It is not a Q31/Q32 counterexample: F_1 is not Mahonian and even has a positive representation (remove the contiguous 312 occurrences from the corresponding one-dash term by requiring at least one intervening letter, encoded by a length-four pattern).

Proof. Each contiguous 312 is a distinct Q occurrence, so F_1>=d, with equality zero only on the increasing word. For A=n-1-d ascents, every pair of ascent starts gives a distinct nonadjacent outer pair with zero Q, hence Q<=binom(n-1,2)-binom(A,2). Each 213 uses a distinct ascent as its final pair, so T_213<=A. Therefore F_1<=N-binom(A,2), strictly below N if A>=2. If A=1 and T_213=0 it is also below N. If A=1 and T_213=1, the outer pair of that triple is an additional Q hole (neither endpoint test holds); since there are no pairs of ascent starts, Q<=binom(n-1,2)-1, again strict. The decreasing word has Q=binom(n-1,2), d=n-1, both corrections zero. The short n=0,1 cases are immediate. Exact mean follows from equal expected counts of the two contiguous triple types, and the leading variance is unchanged from the genuine Q+d because the correction is O(n) uniformly (Cauchy-Schwarz). At order three the six values are 0,2,2,1,1,3; order two is the descent indicator.

For F_1=1, necessarily d=1, T_213=0 and Q=T_312. Let the unique descent be x>y in rank notation 1..n. Its contribution is exactly (y-1)+#{later letters strictly between y and x}. If T_312=1 the latter count is at least one. Thus y=1 and the count of later letters between 1 and x is either zero or one, with T_312 equal to that count. Both runs are increasing. If there is no letter after the descent bottom, the only possibility is 2,3,...,n,1. Otherwise T_213=0 forces the next letter z<x, so there is exactly one later letter between 1 and x. The prefix is all of 2,...,x except z, increasing; the suffix is 1,z,x+1,...,n. Every x=3,...,n and z=2,...,x-1 gives exactly one such word. The total is 1+sum_(x=3)^n(x-2)=1+binom(n-1,2). For any fixed K>=2 and x,z far from all boundaries, the latter family has three independently pumpable zero-cost intervals (below z, between z and x, and above x). Its pole order is three at level one, exactly the forbidden template from Theorem 2.

## 6. Verification and remaining research

The exact stdlib Python diagnostic checks 46,233 permutations through n=8, the literal pair bounds, 138,536 simultaneous baseline charges, the F_1 range/extreme and exact level-one formula, and 3,000 random skeleton round trips, 9,000 interleaving identities and 20,394 affine slope identities (including a genuinely signed, endpoint-dependent correction). It also exhibits the three independent zero-cost intervals in the F_1 level-one class. Lean 4.36.0-rc2 Std kernel checks eight named declarations, including literal outer-pair enumeration/injection, the threshold-crossing charge, explicit descent cutoff and positive-integer uniqueness. Standard axioms only (propext, Quot.sound, Classical.choice); the analytic window estimate, template enumeration and rational pole argument are proved above, not end-to-end formalized. Run lean sims/LowFiberAgent17.lean and python3 sims/check_low_fibers_agent17.py.

This gives a rigorous full-distribution obstruction system for arbitrary anchored linear perturbations of one actual hard leading kernel, plus explicit structural necessary conditions at every low level. It does not show that the coefficient tests for finitely many k suffice for Mahonicity, nor that the surviving perturbations have positive representations. Next: use the forced unique extreme skeletons and exact low-level coefficients to constrain the signed local window tables, or extend the coercivity argument to other rank-dependent leading kernels. A55's earlier actual-leading obstruction is credited for the pair bounds and the deep-valley idea; the simultaneous boundary charge, exact rational fibers and pole rigidity are the new contributions. No change to Q30's verified count.
