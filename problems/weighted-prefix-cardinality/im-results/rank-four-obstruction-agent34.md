# Rank-four weighted feasibility: a unique terminal obstruction and sparse bayonet gate

Agent 34, 2026-12-15. **Author-level analytic reduction.** This extends A21's exact-shadow theorem beyond its unconditional B<=3 scope. It does not assert that a genuine UD obstruction exists, nor that the remaining sparse bayonet configuration is impossible. No original-problem count change.

## 1. Statements

Use a for the letter of weight 2, b for weight 1, and B(w) for the b-count. At length k let v_{k,j} be the source multiplicity of rank j. Let z=(1-p)/p, p the a-bias. Put H_0(z)=1 and
[
H_k(z)=(1+z)H_{k-1}(z)-\sum_j v_{k,j}z^j .
]
Then p^k H_k((1-p)/p) is the original source's unused Bernoulli mass after depth k. Write g_j(k)=[z^j]H_k. All-bias Kraft means H_k(z)>=0 for every real z>0. Distinguish the signed stocks g from actual greedy inventories G.

**General sign theorem.** For any fixed d>=3, a finite nonnegative integer histogram of literal ranks B<=d satisfying all-bias Kraft is exactly lengthwise weighted-prefix feasible if g_j(k)>=0 for all 0<=j<=d-3 and all k. In fact only these signs up to the first nonempty greedy residual of maximum rank >=d-1 are needed. For d=3 the only sign is g_0, already automatic.

**Rank-four UD obstruction theorem.** Suppose a finite genuine UD binary code has all B<=4, and its weighted profile is infeasible. Truncate it at the first greedy failure. Then for some integer k and h in {2,3}, its entire head through k-1 has a Parikh-exact prefix realization and the greedy inventory at depth k-1 is
[
(G_0,G_1,G_2)=(1,h,1).
]
Its source through that depth contains no pure-a word, and its signed polynomial equals 1+h z+z^2. The last three source rows are *necessarily*
[
\begin{array}{c|ccccc}
\text{depth}&v_0&v_1&v_2&v_3&v_4\\
k&0&h+4&h-2&1&0\\
k+1&0&0&0&1&0\\
k+2&0&0&0&0&1 .
\end{array}
]
After row k, the greedy inventory is one rank-two coin. The signed polynomial is 1-3z+3z^2; after k+1 it is 1-2z+2z^3. At k+2, payment of 1/16 from one rank-two and one rank-three coin is impossible.

In particular the bayonet (exactly one b) subcode of the truncated source has exactly one word at each length 1,...,k-1 except precisely h missing lengths, and exactly h+4 words at length k. Its cardinality is k+3. Any genuine rank-four counterexample must therefore contain a noncommutatively-prefix bayonet code with this very special one-overloaded-diagonal profile, together with the exact rank-two/three head and two terminal words. If a pure-a word a^N occurs in the untruncated source, N>=k+3 by the first-order all-bias inequality near p=1.

Consequently any UD code with B<=4 and a commutatively-prefix bayonet subcode is weighted-prefix feasible. By the companion [fixed-rank cardinality-from-feasibility theorem](fixed-rank-lossless-switch-agent34.md), it has absolute O(n) cardinality and bounded output B. The same holds with arbitrary pure-b exponent outside the mixed B<=4 class: m>=4 is automatic by A16/A59, and m<=3 is handled above. A sufficient condition for the bayonet subcode is the usual triangle inequalities # {one-b words of length <=s}<=s for every s. These implications do not assume the unrestricted (false) triangle conjecture for arbitrary bayonet codes.

## 2. Greedy inventory and exact shadow

We use A16's exact dyadic refinement principle and A21's [rank-three shadow proof](rank-three-shadow-agent21.md) (exact reviewed source blob a45bc9dbcc94bf387e8408312f73453b41d6b581). At depth k a rank-j coin has normalized weight 2^-j; expansion makes one rank-j and one rank-(j+1) child. Descending greedy pays the largest fitting coin first. Its nonempty support is an interval; maximum rank cannot decrease. Expansion of an interval supplies at least two coins at every strict interior rank. After the first surviving denomination, greedy takes at most one at each strictly smaller denomination. Thus both interval and monotone maximum follow. Greedy residual refines every exact residual and expansion preserves refinement. So greedy failure is equivalent to absence of a weighted realization.

When maximum rank r>=d-1, all future demands of rank <=d are divisible by the expanded least coin. An interval pays every multiple of its least denomination up to total, and total affordability is Kraft at p=2/3. If greedy becomes empty, Kraft forbids later positive targets. Hence infeasibility is confined to r<=d-2.

Suppose the previous source histogram has a Parikh-exact shadow prefix, with residual counts h_j. Its maximum <= greedy maximum r, by refinement (a coin cannot be refined into larger coins). Its total normalized mass equals that of greedy. Subtract the exact shadow's paid mass at every bias: the remaining all-bias expansion dominates the next source polynomial. Taking z->infinity forces every next source rank <=r+1, and the coefficient at rank r+1 <=h_r. At z->0 the pure-axis count is also bounded. Thus greedy pays the next row.

If the resulting greedy maximum is r+1<=d-2, the leading rank-(r+1) signed stock is nonnegative by that bound, and every lower signed stock is nonnegative by the stated sign hypothesis. Selecting the exact source counts in the expanded shadow therefore continues it. If the maximum remains r, every expanded greedy rank-(r+1) coin was paid. Some rank <=r survives, so at most one rank-(r+1) coin was paid: G_r=1. Refinement gives h_r<=1. Equality of masses in units 2^-r gives h_r odd, hence h_r=1 (r=0 is immediate). The normalized next demand in units 2^-(r+1) is odd. The top source count v_{r+1} is therefore odd and <=1, hence is 1. Subtract this identical top contribution from the all-bias inequality and take z->infinity again: the rank-r signed stock is nonnegative. The lower ranks are covered by the sign assumption (or, for r=0, directly by the constant bound). This continues an exact shadow with ranks <=r. These are all cases. This proves the general sign theorem.

For d=4 the only potentially problematic low stock is g_1. Indeed g_0(k) is always 0 or 1. With no pure-a word g_1(k)=k-cumulative one-b count. With a pure-a word a^N, g_1(k)=min(k,N)-cumulative one-b count; all-bias near p=1 bounds total one-b count by N. Therefore triangle inequalities suffice for the signs in this theorem.

## 3. Strictness of a nonzero UD deficit at every positive bias

For a finite UD code T, equality of Kraft at one strictly positive bias implies equality at all such biases. Here is a self-contained argument. If a finite binary word u of length L is absent as a factor of T*, then every concatenation of r codewords avoids u. Its length lies between r and rK, K=max source length. At any positive bias, disjoint L-windows each have a fixed positive probability of equaling u. Summing the probability bound for avoiding u over the at most rK possible lengths gives an exponentially decaying upper bound (polynomial prefactor) on the total weight of the r-factor concatenations. UD makes that total exactly F(p)^r, where F is Kraft sum, so F(p)<1. Equality at one bias implies every finite word is a factor of T*.

Conversely, if every length-s word is such a factor, choose a minimal consecutive codeword span witnessing it. At most K-1 letters occur on either exterior, and each witnessing concatenation has at most 2K+1 possible positions for the given length-s factor. At a positive bias its mass is at least min(p,1-p)^(2K) times the factor mass. Summing over all length-s words gives a uniform positive lower bound on the mass of T* words in lengths [s,s+2K]. Choosing disjoint intervals gives infinite total mass of T*. If F(p)<1, UD makes that mass the finite geometric series sum_r F(p)^r, contradiction. Thus F(p)=1 at every bias. In particular at any truncated genuine UD source, a nonzero H_k cannot vanish at any z>0.

## 4. First departure from the exact shadow

Now d=4. In any infeasible profile, greedy stays nonempty and maximum <=2 through the preceding cutoff. With an exact shadow, the next payment is always possible by Section 2; failure requires an earlier first departure from the shadow. Before escape the shadow can fail only through a negative rank-one signed coefficient, because Section 2 established nonnegativity at the top ranks independently of lower signs. Let this occur at depth k, with g_1(k)=-t<0. The signed polynomial has degree <=2: if old maximum <=1 this follows directly from expansion; if old maximum 2, the plateau argument gives one old greedy rank-two coin, exactly one shadow rank-two coin and v_3=1, canceling the sole new rank-three contribution. No source rank >3 occurs in the overload row.

Nonnegativity of the remaining polynomial for all z>0 forces
[
H_k(z)=1-tz+Cz^2,\qquad C\ge t^2/4 .
]
If its constant term were zero, the negative linear term would dominate near zero. In particular the pure-a word has not yet occurred in the source.

We will use two elementary bounds on actual greedy counts. With maximum one, the rank-one count is <=2: at an earlier max-one to max-one transition the old top count must equal one, so expansion supplies at most two at rank one; at the first entry from max zero there is at most one. With maximum two and exactly one rank-two coin, the rank-one count is <=3. At first entry from max one this follows from the preceding <=2 bound and at most one axis. Otherwise the previous max-two stock has one rank-two coin (plateau argument). If a rank-one coin survives, at most one rank-two coin was taken from the expanded count 1+G_1(old). The new rank-two count one implies G_1(old)<=1, hence new rank-one count <=2. If no rank-one coin survives the bound is trivial.

At the overload the greedy maximum must be two; A21's low-maximum exact-shadow argument (or the plateau proof of Section 2 with no negative lower sign) excludes departure while the maximum remains <=1. If at least two rank-two coins survive, the next source rank <=3 by the degree of H_k, so the next payment succeeds. Its expansion has >=2 rank-three coins; if any lower rank survives greedy cannot consume both, so the new maximum is >=3, and if no lower rank survives it is already >=3 or empty. Both are safe. Thus a counterexample has exactly one rank-two survivor at k.

Before overload, the exact shadow has h_0=1 and h_2=G_2: if old maximum <=1 both rank-two counts vanish; if it is two the plateau argument gives both counts one. Equal residual mass gives G_1=h_1+2(1-G_0). The rank-one source demand is h_1+1+t. If G_0=1 greedy spends the axis, and its remaining demand spends at least h_1+t-1 of the h_1+1 expanded rank-one coins (up to saturation); if G_0=0, demand spends all G_1=h_1+2 rank-one coins. Thus after overload G_0=0 and G_1<=max(0,2-t). Write G_1=s. Mass equality at z=1/2 gives
[
1-t/2+C/4=s/2+1/4,\qquad C=2s+2t-3 .
]
If t=1, then s=1 and C=1. If t>=2, s=0 and C=2t-3. In either case C is at most the shadow's expanded rank-two count, h_1+h_2<=4 by the greedy-count bounds. So t>=4 is impossible. t=2 gives H_k=(1-z)^2, violating Section 3 (actual residual 1/4, not zero). The only cases are t=1 or t=3.

For t=1 the actual stock is one rank-one and one rank-two coin. The next source ranks are <=3. If max two persists, the top-count/parity argument and leading bound C=1 force v_3=1. Since (1+z)(1-z+z^2)=1+z^3, subtracting this row leaves H_{k+1}=1-v_0-v_1 z-v_2 z^2. Nonnegativity forces v_1=v_2=0 and v_0<=1. If v_0=1 the actual residual is empty; if v_0=0 the residual has one rank-one and two rank-two coins, and H_{k+1}=1. In the latter case the next source rank <=1, payment succeeds and nonempty max >=3. Hence t=1 cannot lead to failure.

For t=3 the shadow's rank-two stock C=3 requires h_1+h_2>=3. Old max <=1 would give h_1<=2,h_2=0, impossible. So old max two and h_2=1, h_1 in {2,3}. If G_0=0 then G_1=h_1+2>=4, violating the bound G_1<=3. Therefore G_0=1 and G_1=h_1=h. We obtain the exact overload row v_1=h+4, v_2=h-2, v_3=1, v_0=v_4=0. At this row the actual axis is spent and the sole rank-two residual remains.

Since the actual axis survived every earlier depth, the earlier normalized demand at each depth was <1, so each earlier v_1<=1. The signed axis also survived, and its rank-one stock at depth k-1 equals h=(k-1)-cumulative earlier v_1. Exactly h earlier lengths lack a rank-one word. The total through k is k+3, as claimed. The exact shadow through k-1 and greedy residual coincide in rank counts at every cutoff before overload: for max<=1, equality follows from the surviving axis; for max two, every earlier stock has top count one or else the next successful nonempty layer would escape to max>=3, and hence the parity/refinement argument gives equal rank-two counts. The preceding head is therefore determined by its actual low greedy stock path, with ranks <=2, not just by the terminal polynomial.

## 5. The only possible terminal rows

After overload, the actual sole rank-two coin expands to one rank-two and one rank-three coin, total 3/8. A successful nonempty step that retains maximum two must pay exactly 1/8; all other payable amounts (0,1/4,3/8) escape or empty. Because the signed polynomial H_k has degree two, source rank <=3 at k+1, and thus that continuing row must be exactly one rank-three word. This gives
[
H_{k+1}=1-2z+2z^3.
]
A failure at k+2 must have an odd number of rank-four words, and the leading coefficient bound gives v_4<=2, so v_4=1. At z=1 the expanded signed polynomial has value two. Section 3 requires the new deficit strictly positive (the greedy actual unused mass at p=2/3 remains positive, since an odd multiple of 1/16 cannot equal 3/8). Thus the row has at most one word. It is exactly one rank-four word, as in the theorem.

If k+2 instead succeeds and continues with max two, its target 1/8 is either one rank-three word or two rank-four words. The latter gives H_{k+2}=1-z-2z^2+2z^3, which vanishes at z=1 but is not zero at z=1/2. Section 3 excludes it. The former gives H_{k+2}=1-z-2z^2+z^3+2z^4. A failure at k+3 would again require an odd number of rank-four words. The expanded polynomial has value two at z=1, so strictness again allows only one word. Subtracting its rank-four contribution leaves
[
1-3z^2-z^3+2z^4+2z^5,
]
which equals -1/512 at z=3/4. This violates all-bias Kraft. Continuing successfully with max two at k+3 is also impossible: its 1/8 target must be one rank-three or two rank-four words. At z=3/4 the latter subtracts more than the former. Even if every continuation row is the smaller contribution z^3 at this bias, after three such steps
[
H_{k+3}(z)\le (1+z)^3(1-3z+2z^2)+z^2
]
which is negative at z=3/4, since (7/4)^3>9/2. Thus there can be no later failure. The only first-failure pattern is the one stated in Section 1.

## 6. Exact literal gate and finite search

The remaining question is narrower than arbitrary Shor-type triangle violations. A counterexample needs a bayonet code with at most one word at every earlier length, just 2 or 3 gaps in those lengths, and a final diagonal of 6 or 7 words. The known unrestricted triangle counterexamples do not by themselves establish that this more constrained configuration is possible. Shor's 16-word example has maximum length 15 and excess one, with multiple occupied diagonals of multiplicity >1. For scope see P. W. Shor, *A counterexample to the triangle conjecture*, JCTA 38 (1985), 110–112, DOI 10.1016/0097-3165(85)90032-9, and C. Cordero, *Factorizations of Cyclic Groups and Bayonet Codes*, JALC 29 (2024), 11–39, DOI 10.25596/jalc-2024-011. The restricted triangle conjecture concerns codes embeddable in finite maximal codes; it is not assumed here.

### Only one early missing length

The head's rank-one stock is nondecreasing because its axis survives and every earlier rank-one payment is 0 or 1. Its stock is exactly the number of earlier missing rank-one lengths. Once this stock is >=2, a surviving rank-two coin forbids another max-two step with the axis retained: expansion supplies at least three rank-two coins, and after the surviving axis greedy can take at most one. If the stock is >=2 and no rank-two coin yet survives, the next layer supplies >=2 rank-two coins and greedy can take at most one, so rank two survives, and no further such layer is possible. Thus the second missing length is either k-2 or k-1. In case h=2 the missing lengths are {alpha,k-2} or {alpha,k-1}; in case h=3 they are {alpha,k-2,k-1}, with alpha strictly earlier than the second hole. This reduces the head masks from O(k^3) to O(k). If the pure-b marker has m>1, alpha=1. For m=3, at depth two a rank-two coin necessarily survives (bb is not paid), so h=3 is impossible and the second hole is k-1. A pure-b marker is necessary for failure by the absent-marker feasibility theorem; for all B<=4, m>=4 is already feasible, so m is 1,2,3. The exact head-state DP in the diagnostic imposes these restrictions without relying on this simplification.

Here is an exact small-state check for any proposed bayonet subcode. Represent a^i b a^j by (i,j). Build a directed graph on signed offsets -L,...,L (L=max A-count). For each pair (i,j),(i',j') add the edge i'-i -> j-j'. The trivial diagonal pair gives 0->0, which is ignored. Every pair of factor lists spelling the same word has equally many b's, hence equally many bayonet factors. At each successive b, the difference in starting positions must equal i'-i, and the difference in end positions equals j-j'. Thus a nontrivial ambiguity corresponds to a nontrivial directed return 0->...->0. Conversely such a path selects a pair of words per edge; starting at common position and aligning each next b, the offsets ensure equality of all b positions and of total length at the return, hence equal binary strings. Any nontrivial return uses a nonzero vertex, since a 0->0 pair is identical. The graph criterion is exact, with symmetric signed edges. It admits a much cheaper incremental search than full word-based SP when screening the necessary bayonet subset; actual higher-rank head must still be checked by full UD.

The companion diagnostic enumerates critical stock/shadow arithmetic, checks the finite terminal polynomial exclusions with exact rational arithmetic, and compares this offset-graph criterion against independent Sardinas-Patterson on seeded finite bayonet codes. Its sparse-diagonal search is deliberately bounded and only screens a necessary condition, not an all-length proof. If a passing bayonet subset is found, the literal rank-two/three head and terminal extensions remain separate obligations.

## 7. Status and literature boundary

A21's explicit scalar rank-four counterexample has exactly the terminal pattern above but fails literal UD. This proof generalizes that obstruction to *every* genuine rank-four failure and rules out the other first-overload and later-terminal possibilities using genuine-UD strictness and a single exact bias evaluation. It does not exclude the remaining unbounded-length sparse diagonal family. The sign theorem already gives an unconditional new fixed-rank cardinality subclass via the companion construction.

For complete literal B<=3 codes, positive factorization and commutative-prefix equivalence are prior results of C. De Felice, *A partial result about the factorization conjecture for finite variable-length codes*, Discrete Math. 122 (1993), DOI 10.1016/0012-365X(93)90291-Z. The companion full rank-three theorem's substantive extension is to arbitrary incomplete UD codes, arbitrary pure axes, and uniform bounded output rank without a sign/gap restriction; the complete case is not claimed as a new original theorem. The 2012 De Felice rank-four factorization result with prime pure-a order does not imply the remaining arbitrary incomplete small-marker feasibility. The source paper's general weighted-existence argument is still treated as disputed.

Independent review of this new reduction and the companion cardinality proof is pending. No new original-problem count.
