# The entire four-long-event carry-one class

Agent 67, 2026-12-15. **Author-level analytic reduction plus exact finite certificate.** This closes the carry-one maximum-fiber inequality for every word with four long odd events, without a bound on the state size or on the displacement lengths. It does not settle long odd events with higher carry, or the unrestricted original maximum-fiber conjecture. Independent review is pending.

## Statement and dependencies

Use the fixed-entry/full-word notation of [A29 virtual matching](long-odd-projection-agent29.md) (blob `aa33027e566091a9b7e94afccf028a93a9d0b1ff`), [A29 marked chains](long-odd-chain-agent29.md) (`a3dffaf246587acccb593d0b68fa18e7e61bb845`) and [A67 double factorial](double-factorial-chain-reserve-agent67.md). The number of histories with every odd deletion of carry one is N1. Put h=ceil(p/2), l=|L|, J the number of long odd tokens, u=l-J, z the actual zero count, and m the internal virtual-positive count. Then u+z+m=p+delta<=2h+1 and z>=J+1. The target is N1<=h!.

**Theorem.** For J=4, N1<=h! for every realizable class. In combination with [the three-long theorem](three-long-carry-one-agent67.md) and the earlier J<=2 bounds, this proves all carry-one J<=4.

The proof uses the fixed-word [parity skeleton injection](one-event-injection-agent17.md) (`8dcf01a1e11fafdf2fa67fcec6d105eec797d25d`), [A67 global chain reserve](global-odd-chain-reserve-agent67.md) (`8af846d7565e01cc7d077bdc685ebff9d2c65181`), [A29 dual multiplicity reserve](dual-multiplicity-reserve-agent29.md) (`64f21cf9d96c2e138bd4bffa180f2170e27d7b63`), [A45 m<=1 reserve](virtual-internal-reserve-agent45.md) (`4ae81ef428b3300c0ccbdae9363d0fbedcaf54df`), [A14 finite p<=23 base](even-occupancy-agent14.md) (`0d532c5fd9e2438bde5c1fcbcb4126f88bd6c5de`), [A67 active rows](active-row-projection-agent67.md) (`d7d5ecbb7dedd955b3b6d1b8289d14433d2753a9`), and the occupancy-sensitive code in [A16 fourfold](active-row-fourfold-agent16.md) (`7d655d358299d33787c2f18326c3a7c669bfdaae`). It also uses the equal-mark orbit debit from the three-long theorem; none of these inherited bridges is silently replaced by the checker.

## 1. Scalar reduction to a bounded strip

By the inherited reserves, assume h>=12, m>=2, u<=h-1, l>=h+2 and z+m>=h+2. With J=4, write d=h-u. Necessarily 1<=d<=2. The double-factorial bound is N1<=105u!; if d=2, then h(h-1)>=132 pays, and if h>=105, d>=1 pays. Hence only

    12<=h<=104, u=h-1, l=h+3, p=2h, delta=1,
    z+m=h+2, 2<=m<=h-3

remain. The identity z+m=h+2 and p+delta=2h+1 follows by saturation of the occupancy budget, and m<=h-3 follows from z>=5.

Fix any realized reference partition (c_1,...,c_r) of the m internal positive lengths by multiplicity. As in A29, let Q=prod(c_i+1), V=prod(c_i+1)!, and let H=prod j_i!, where j_i are the multiplicities of the distinct marked lengths. The equal-mark orbit lemma gives

    N1 <= z! floor(min(m! Q, binom(m+z-J-1,m) V)/H).

We used F>=1 forced zeros. With r fixed, a one-unit transfer between unequal parts proves Q<=Q_r=(q+1)^(r-s)(q+2)^s, where q,s=divmod(m,r); the reverse convex transfer for factorials proves V<=V_r=(m-r+2)! 2^(r-1). The two extrema may occur at different partitions; using both as upper bounds only relaxes the common reference.

For each precise exterior assignment, let R be the number of active rows and t the internal marked-token count. A16's ordinary-even code gives F(n,R,k)=sum_(j=k..min(n,R)) (R)_j S(n,j), where S denotes Stirling numbers of the second kind. With 0<=t<=R<=m the code bound is

    min((R)_t u!, F(m-t,R,R-t) z!).

There are at most Q exterior assignments. Maximize the displayed bound over R,t and combine with the orbit inequality for each r. All are finite exact integer comparisons. Of the five possible H (1,2,4,6,24), only H=1 (four distinct lengths) and H=2 (one double length and two single lengths) remain. There are 35 residual (h,m) cells for H=1, with h<=23,m<=8; 17 for H=2, with h<=23,m<=5. The other three H have no residual. In each remaining cell retain Qmax=max Q_r over r not paid by this first test. Every actual reference partition still unpaid has Q<=Qmax.

## 2. Numerical exterior-mark classes (general J)

In the original canonical deque every marked start is a normal strict birth and the marked interval is the **first** positive segment of its row. If its endpoint is exterior, it must also be the last segment, hence the whole row from its fixed birth a to its fixed terminal endpoint b. In particular for each exterior endpoint only one numerical marked length D=b-a can be eligible. Moreover the disjoint exterior length ranges D_b (after the common forced inherited-exterior prefix, containing no marks) imply that each numerical marked type has at most one exterior candidate globally. Thus an exterior-eligible type has one fixed tail label, and at most C-1 other candidates among the C nontrivial chains.

Let n_b be the number of positive time tokens in exterior bin b, counting ordinary and marked time identities. These ranges are disjoint, exactly one token must be chosen in each, and sum(n_b-1)<=m. All copies of a numerical marked type lie in one bin or outside all bins. If a bin contains j marked tokens of its unique eligible type and o ordinary tokens, there are at most j+o choices (other marked types in the bin cannot be selected there). A bin with no eligible mark has only its ordinary choices. A singleton marked bin must select its single mark. Positive tokens outside all bins use the remaining m-sum(n_b-1) internal slots.

Write (P,((j_i,o_i))) for a relaxed bin pattern: j_i is the full multiplicity of marked type i, o_i>=0 the number of ordinary alternatives in its unique eligible bin, or o_i=-1 if no exterior candidate; P is the product of ordinary alternatives in bins having no eligible mark. The checker enumerates every partition of at most m into positive extras n_b-1, places every whole mark type into one of those bins, a separate singleton bin (only multiplicity one), or outside all bins, then selects the eligible type (or none) in each nonsingleton bin. It discards excess capacities and bins having no possible selection. Ordinary singleton bins contribute one. This includes every possible actual pattern, and may include unrealizable patterns. The total distinguished exterior-choice count P prod_(o_i>=0)(j_i+o_i) is at most Qmax for the actual pattern, since it is at most prod n_b<=Q.

For a subset U of the eligible numerical types selected exterior, let t=J-|U|, M_U=P prod_(eligible i not in U)o_i, and g_U=prod_(i in U)j_i. There are at most M_U ordinary exterior time-token assignments in that class, and g_U ways to choose the exterior marked time identity of each selected type. The latter are **not** to be multiplied into the ordinary-even code. For a fixed ordinary exterior assignment and selected numerical types, active rows and the actual ordinary exterior labels are fixed, regardless of which equal-length mark time was used. The A67/A16 even decoder records ordinary internal tokens assigned to rows, and actual zero labels in chronological order; it never records mark identities. It remains injective on the union of those g_U assignments, by A17. The odd code, in contrast, distinguishes marked time identities.

If D_* is any upper bound for the inverse product of unmarked run factorials of a fixed assignment of all J marked labels, the per-class bound is therefore

    N(U) <= M_U max_(t<=R<=m) min(g_U (R)_t D_* u!,
                                     F(m-t,R,R-t) z!).       (1)

The max includes only R>=1 in our m>=2 strip; t>m is impossible. Equation (1) is valid for general J as well. In particular grouping identical exterior marks pays the even branch only once, while explicitly retaining the factor g_U on the odd branch. This is different from dividing a chronological history count by mark factorials.

## 3. Chain shapes and the joint odd bound

For chain lengths k_i>=2, including no isolated labels, use the balanced-run W(k,s) of the double-factorial proof. Enumerate every partition of at most l=h+3 into parts >=2. These are all possible nontrivial chain shapes. The coefficient J![X^J]prod_i P_(k_i)(X) bounds N1/u!; if it is <=h, pay. Also D_*=max_(sum s_i=J) prod_i W(k_i,s_i) bounds any individual assignment's weight. This is computed by max-product convolution. For fixed U, each internal token has at most C candidate chains, or C-1 if its type has an exterior candidate. Copies of the same type must choose distinct chains. Hence an additional coarse odd bound is

    N(U) <= g_U D_* u! prod_i (C-1_(o_i>=0))_(j_i-1_(i in U)).   (2)

The checker sums the minimum of (1) and (2) over U, maximizing over all bin patterns allowed by Qmax. It also checks the unconstrained ordered-chain bound below, with all candidates eligible and without exterior restrictions, before proceeding to the final joint gate. The latter is simply an optimization and adds no premise.

The stronger chain separation in A29 says more than uniqueness per chain: the feasible first-segment lengths of successively larger birth labels in a chain are strictly decreasing (disjoint ordered ranges). Thus, ordering distinct numerical marked types by decreasing D, their feasible tails form a **weakly increasing** partial map into the k_i-1 tails of chain i. Any such partial map extends to a total weakly increasing map by filling missing types with adjacent tail indices, or arbitrary indices if empty. Adding candidates only increases the odd-skeleton upper bound. For H=2 the repeated type occupies one globally fixed rank among the three distinct lengths, with two distinct time identities at its assigned tail.

For each shape, enumerate all total weakly increasing maps on every chain, and each exterior candidate choice for each type (none or one of the C chains). If type i is exterior at a tail, all other candidates at that tail must have smaller numerical length than i: the exterior endpoint is the maximum first offer of its row. Delete the earlier (larger-length) types at the same tail. Two different exterior types at one tail are impossible; discard such choices. The true partial candidate pattern is contained in at least one of these relaxed patterns. Indeed extending its partial maps preserves every true exterior tail, and the maximum rule deletes only candidates that could not be true. All remaining non-exterior candidates are relaxed as internal. No bound on actual displacement sizes is needed.

Distinguish the four mark time identities by bits 0,...,3. In H=2 bits 0,1 are the same type; enumerate all three possible global ranks of that type. For each extended map and exterior pattern, compute Z_S, the exact sum of inverse unmarked run factorial products over all injective assignments of the four marks to their allowed tails having exactly the distinguished exterior identity set S. For each chain and subset of identities assigned there, reject tail collisions; multiply k_i!/prod(run factorials) across chains. The common denominator is D=prod_i k_i!. Thus the computed Z_S has integer numerator w_S with denominator D. The fixed-word odd injection gives

    N(U) <= u! sum_(S realizing U) w_S / D.                    (3)

The code enumerates C^4 allocations of time identities to chains for each extended map. It stores all 16 partial-coordinate marginals of this integer weight table and uses inclusion-exclusion to impose exterior coordinate choices and exclude forbidden larger-length candidates. This is an exact evaluation of (3), not a probabilistic permanent approximation. The two possible S differing only by the chosen identity of the repeated exterior type are grouped in (3), and their sum is compared to one cap (1).

For every bin pattern, the Python checker constructs a vector of integer ceilings ceil(D * bound(1)/u!) for each selected exterior type subset, encoded by S (the duplicate representatives have identical caps). It includes all possible assignments of bin type labels to decreasing-length ranks. Componentwise dominated cap vectors may be dropped, since sums of coordinatewise minima are increasing in every cap. A vector is checked only with the same exterior-eligibility mask as the extended map. For each compatible cap vector and relaxed candidate pattern, compute

    sum_U min(sum_(S realizing U) w_S, cap_U) <= h D.          (4)

If the total odd numerator already satisfies the right side, skip its caps. Equation (4) implies N1<=h u!=h!, since the actual fixed word has one such chain shape, bin pattern and true partial candidate map. The two bounds being combined are on the same numerical exterior-mark class, not independent maxima for unrelated histories.

## 4. Reproducible exact certificate

Run `python3 sims/four_long_scalar67.py` from this problem directory (Python standard library, g++ with C++17). The program generates the entire scalar domain, shape list, relaxed bin patterns, and exact cap vectors; builds and runs [`FourLongCarryOne67.cpp`](../sims/FourLongCarryOne67.cpp) in a temporary directory, checking target and vector counts. No external data or random seed is required. [`four_long_scalar67.py`](../sims/four_long_scalar67.py) uses integers/Fraction; the C++ integer weight tables and ceilings use signed 128-bit arithmetic. On the bounded domain sum k_i<=26, C<=13,m<=8, a chain-product denominator is at most 26!, weight sum at most C^4 times that denominator; the row-code cap is bounded by 2^m times at most 2(m)_t D u! before normalization, and all scaled values fit signed 128-bit. The code asserts the bounds and input coverage; it stops on an unpaid pattern. No exhaustive enumeration of entry digits or displacement magnitudes is used in this new J=4 certificate.

Local run on 2026-12-15:

| H | scalar residual (h,m) | shape checks | final targets | distinct shapes | cap vectors | total local maps | exterior patterns | joint comparisons |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|1|35|20517|379|38|52503|9524|4973499|33752848|
|2|17|12335|5|5|95|1023|88680|60399|
|4,6,24|0|0|0|0|0|0|0|0|

**PASS all cases.** In particular the 384 final shape/parameter targets and all 52,598 retained cap vectors are covered, with no unpaid patterns in 33,813,247 exact joint comparisons. The grouped repeated-length comparison explicitly multiplies its per-row odd branch by the two possible exterior identities but pays its even branch once. The result is a proof conditional on the cited mathematical bridges and finite p<=23 base; the new finite gate itself is an exhaustive arithmetic/candidate-graph certificate. It is not a Lean formalization of the full combinatorial theorem and does not change the original solved count.

## Next

The numerical exterior-mark grouping, ordered-chain pattern extension, and exterior maximum restriction are general-J tools. The immediate remaining frontier is J>=5, especially the small-d strip where u is close to h. The all-J double-factorial and quadratic thresholds remain available; unrestricted high odd carry remains open.
