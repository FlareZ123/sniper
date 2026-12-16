# Finite fan states and merge-tree entropy at the next asymptotic scale

Agent5, 2026-12-03, #2832. New companion theorems; independent review and external novelty assessment pending. This strengthens the exact-second-order manuscript [run-skeleton and Cartesian-tree theorem](run-skeleton-second-order-agent5.md) (pinned blob 58b0d0c5d46102fbefdbd7e60e590c62667148db), whose original mathematical B reviews remain unchanged. No verified-original count increment.

Let a_P(n) count ascent sequences avoiding the indicated length-four patterns P. For P={0120}, {0121}, {0120,0121} respectively set c=1,1,2/3 and alpha=1,1,2/3, and set ell=2,1,1. Write L=log n, H=log L. We prove two independent refinements.

**Theorem 1 (exact scalar word recurrence).** The 0120 rank-threshold state has a four-symbol fan encoding, with the largest rank always fresh, and at length n at most floor(n/2)+2 available ranks (sharp). At exactly K ranks there are at most
\[
B_K=\sum_{s=1}^{K-1}\binom{K-1}{s}F_{2s}
=\frac{(1+\varphi^2)^{K-1}-(1+\varphi^{-2})^{K-1}}{\sqrt5}
\]
formal states, where F_0=0,F_1=1 are Fibonacci numbers and phi=(1+sqrt5)/2. The exact recurrence below therefore computes the first N coefficients in O(poly(N)(1+phi^2)^(N/2)) arithmetic operations and storage, rather than a superexponential formal threshold space. It is not a polynomial-state or closed hypergeometric formula.

**Theorem 2 (third-scale bounds).** Define
\[
D_P(n)=\frac{L}{n}\left[\log a_P(n)-nL+2nH-n(\log c-1)-4nH/L\right].
\]
Then D_P(n) is bounded above, and
\[
\liminf D_P(n)\ \ge\ -2\log c+\alpha\log\Lambda_\ell .
\]
Here Lambda_1=e, and 2.3<Lambda_2<=e. The exact algebraic-coefficient definition of Lambda_2 is below. In particular
\[
\log a_P(n)=nL-2nH+n(\log c-1)+4nH/L+O(n/L)
\]
for all three classes. No n log log log n / log n term remains. The liminf is at least 1 for 0121, 2/3-2log(2/3) for the pair, and log(2.3) for 0120. The exact third-scale limits are not claimed.

## 1. Fan threshold invariant and scalar recurrence

Use Agent19's exact rank state, reviewed independently by Agents2 and 5: each available label is fresh or seen, and a seen value v has threshold h(v), the smallest strictly larger value occurring after its first occurrence, or infinity if none. A value is unavailable precisely when two strictly increasing larger values have occurred after its first occurrence; every finite threshold of an available value points to another available seen value. On appending rank q, delete seen entries with finite h(v)<q; all surviving seen v<q receive h(v)=q, q becomes seen if fresh, other thresholds stay unchanged, and an ascent adds a fresh largest rank.

**Fan lemma.** If available seen values x<y<t=h(x) are ordered by their actual numeric values, then h(y)=t. Indeed y first occurred before x, otherwise y itself contradicts h(x)=t. The occurrence of t after x gives h(y)<=t. If h(y)=u<t, its occurrence is either before that occurrence of t, giving two increasing larger successors u,t of y (impossible since y is available), or after it, contradicting h(x)=t because x<y<u<t. Thus h(y)=t. The argument also covers repeated occurrences by using the first occurrence of each seen value and an occurrence attaining its threshold.

Consequently, ignoring fresh ranks, every maximal group with a common finite threshold consists of consecutive seen vertices immediately before its target, and all its vertices share that next seen vertex after the group as target. Represent fresh by F, infinite threshold by I, and each finite-threshold fan by a string C...CT (possibly just T), pointing to the next seen vertex after T. The seen subword is in (I | C*T)* I. There is no dangling fan because the largest seen rank has infinite threshold. This representation is bijective with pointer states satisfying the fan lemma. At the last rank p, all surviving seen vertices below p point to p, because appending p updates their thresholds exactly to p. Thus the seen prefix strictly below p is either empty or the single fan C...CT. Finally the largest available rank is always fresh: initially this holds, and choosing it must be an ascent which appends another fresh largest; a nonascent leaves the old largest fresh. Deleting seen values never deletes that rank.

**Explicit scalar recurrence.** A state is a word w on F,I,C,T ending F together with the position p of a seen letter; the initial state is (IF,0). For each candidate index q, read the finite fans by scanning the seen subword (a T's target is the next seen entry). Delete all fans with target strictly before q. No member q can be deleted. In the retained prefix before q, replace the seen letters by a single fan C...CT pointing to q, leaving fresh letters in place. At q replace F by I if needed; all retained seen tags at/above q are unchanged. Renumber and append F precisely when q>p. This defines a deterministic child C(w,p,q) without numerical thresholds. If q=p the state is unchanged. For exact length m counts d_m, start d_1(IF,0)=1 and set
\[
 d_{m+1}(s)=\sum_{(w,p)}d_m(w,p)\sum_{0\le q<|w|}{\bf1}\{C(w,p,q)=s\}.
\]
Then a_0120(0)=1 and a_0120(m)=sum_s d_m(s). The primitive recurrence omits q=p and the complete OGF follows by x/(1-x) inflation. This is a scalar finite-word recurrence; counts of different choices mapping to the same compressed state are retained. The fan invariant, the reviewed threshold rule and unique ranking give an exact bijection of paths and avoiding words. The algorithm may discard formal unreachable states.

For s>=1 seen vertices let f_s count seen subwords (I | C*T)* I of length s. There is one I at the start or one finite fan of length j from 1 to s-1, after which an arbitrary such seen subword remains, so f_1=1 and f_s=f_(s-1)+sum_(j=1)^(s-1) f_j for s>=2. Hence f_2=2 and f_s=3 f_(s-1)-f_(s-2) for s>=3, giving f_s=F_(2s-1). If p is the j-th seen vertex, the j-1 earlier seen tags are forced to be one fan (or empty); the remaining seen suffix of length s-j+1 has at most f_(s-j+1) choices. Summing over j gives sum_(i=1)^s F_(2i-1)=F_(2s). Choose s seen positions among the K-1 nonfinal positions. Binet's identity gives B_K.

For the sharp rank cap, partition the n-1 transitions into maximal consecutive blocks of strict ascents. In a block with k>=1 ascents its k+1 distinct increasing labels all occurred while available; every one except the last two is unavailable by the end, because the next two in that block are strictly larger and increasing. Hence the block deletes at least k-1 distinct previously available labels (including possible labels born within the block), and adds exactly k fresh maximum labels; the net change of K is <=1. Other transitions add no rank. There are at most floor(n/2) nonempty ascent blocks, so K<=2+floor(n/2), attained by alternating 0101... (no label ever killed). Each state has O(N) outgoing choices and a child can be computed by a scan of O(N) tags. Summing B_K over K and length layers proves the stated arithmetic bound. Bit complexity adds only polynomial factors: counts are at most N^N and have O(N log N) bits. See the [independent literal-state diagnostic](../sims/fan_state_agent5.py), no computation is a proof premise.

## 2. Existing upper estimate gives a bounded third-scale error

Use (5) of the pinned second-order manuscript: primitive counts are at most a negligible binary contribution plus
\[
 \sum_{q=1}^m e^{Cq}\binom{\lceil\gamma q^2+Cm\rceil}{m-q},
 \qquad \gamma=c/4,
\]
with a fixed absolute C. Its uniform optimization localizes any maximizer of the explicit logarithmic upper bound to v=q log(m)/m in a compact subinterval of (0,infinity). Write L_m=log m,H_m=log L_m. On that compact interval the summand log is at most
\[
 m(L_m-2H_m)+m f(v)+2v mH_m/L_m+O(m/L_m+L_m^2),
\quad f(v)=1+\log\gamma+2\log v-v.
\]
The strictly concave f has unique maximum at 2, f(2)=log c-1, and f(v)<=f(2)-b(v-2)^2 for a fixed b>0 on the compact interval. Completing the square absorbs the linear term 2(v-2)mH_m/L_m at cost O(m H_m^2/L_m^2)=o(m/L_m). The sum over q costs O(log m); L_m^2=o(m/L_m). Thus the primitive log upper bound is F_c(m)+4mH_m/L_m+O(m/L_m), where F_c(m)=mL_m-2mH_m+m(log c-1).

The exact binomial inflation from primitive words to all words retains this precision: on n/2<=m<=n the derivative F'_c is at least L-2H-O(1), and both x log log x/log x and x/log x are increasing for large x. Bound the inflated terms by the upper estimate at n times binom(n-1,n-m)(C' L^2/n)^(n-m), and sum at cost exp(O(L^2)). For m<n/2, m^m 2^n is negligible. This proves the claimed finite limsup without needing its value.

## 3. Ordered merge-tree construction

The earlier lower bound uses growth/restoring cycles with one fixed high anchor (0121 and pair) or two fixed high anchors (0120). We introduce a new source of entropy: a bounded macro with h fresh increasing runs may repeat anchors according to any compatible merge tree, not just return to the same root after every run. Take h>=1 fixed while n grows, and let ell=1 or 2 as above.

A macro starts with an active stack consisting of the root ell-tuple of seen labels, all larger than the common fresh pool from which the entire macro will choose labels. At every boundary the active tuples are disjoint, strictly decreasing as blocks from bottom to top (every label of an earlier tuple is greater than every label of a later tuple). At run i choose a fresh set S_i of at least ell labels, pop a_i tuples from the top of the stack, and append the increasing merge of S_i and the labels of the popped tuples. Push its ell largest values as one new active tuple. For 0121 prepend a zero to every run; for the pair and 0120 prepend no zero but require a strict fresh descent from the previous last label. Require the whole merged run to lie below every unpopped tuple. End with just the original root tuple. Thus the total number of popped tuples is h, and the total repeated positive labels is ell*h.

Here is an exact characterization of the choices of pop numbers. Each component of the stack is a plane rooted tree of earlier runs, with initial component the special leaf 0; when processing run i, pop its a_i children (ordered by their stack order) and push a new tree rooted at i. The ell largest labels in a component are exactly its tuple. At the end we have a plane tree with h+1 vertices in fixed postorder 0,1,...,h, with 0 the leftmost leaf. Conversely any such plane tree determines the pop sequence. Its compatibility is precisely that the ell largest labels in each earlier child subtree all exceed every label of each later child subtree. At a node on the special leaf-to-root path the first child contains the root tuple and automatically dominates all other children. All other siblings must satisfy the same separation. Indeed the unpopped components during a node's processing are earlier siblings of nodes on its ancestor path, so the sibling separation ensures the run lies below every unpopped tuple. Conversely sibling components coexist on the stack before their parent merges them. Taking top ell commutes with merging, so discarded labels need never be stored.

**Avoidance.** For ell=1 every active anchor has seen no greater positive label since its first occurrence. Before any popped anchor is repeated, earlier letters in the increasing merge are smaller, and an unpopped tuple is higher than all of the run. Inactive anchors are never reused; a retained anchor is the run maximum and retains the invariant. This proves 0121 avoidance, and the pair additionally has no zero after the first positive rise.

For ell=2 the stronger active-pair invariant is: for each (a,b), a<b, the only greater label ever following the first a is b, and no greater label follows the first b. In a merge, each old pair label is repeated before any larger value in the run, so the repeat is legal under 0120. An old lower anchor that is retained among the top two must retain its old upper anchor too, because that larger value was included in the merge. An old upper anchor becoming the new lower has had no larger value after its first occurrence before this merge; the only greater value after its repeat in the merge is the new upper. Fresh labels have the invariant immediately when retained among the top two. Unpopped pairs remain higher than the run; inactive labels are never reused. This proves the invariant by induction and hence 0120 avoidance. The original root tuple is recovered at the end because it is larger than all fresh labels.

For the pair and 0120, require every S_i to contain at least one label in the lower half and at least ell labels in the upper half of the macro's total selected fresh union (round either half consistently). Every active tuple of an ordinary component then lies in the upper half, and the original root tuple is higher still. Thus the first merged label is fresh and below the previous last, ensuring the required strict descent. The same condition may harmlessly be imposed for 0121.

All fresh labels were admissible before the macro; the ascent-sequence numerical upper bound never decreases. In 0121 each run starts with a repeated zero, followed by ascents through the merge, so each repeated positive creates one new unused rank, and the h runs increase the unused pool U by h. In 0120 each run starts with a fresh descent and contains 2a_i repeat ascents, giving net U change -h+2h=h. For the pair the same calculation with a_i gives net 0. The fixed repeat costs per run are 2,2,1 respectively for the two singles and pair. These are exactly the previous growth/restoration phase budgets.

The construction is injective: the runs are delimited by zeros in 0121 or strict descents in the other two. First-occurrence labels identify S_i, and the repeat count in the run gives a_i by division by ell. The tree is reconstructed by the stack rule. The root and resets are determined by the common schedule. Every completed macro ends with at least one popped tuple, so reset fresh maxima after its last repeats are recognizable; the drain phase starts with a fresh descent. This distinguishes even merges in which fresh and repeated labels interleave.

## 4. Weighted counts of compatible trees

Let R_h^(ell) be the sum of compatibility probabilities over all such plane merge trees on h fresh vertices and the special leaf. To define the probability, consider an infinite descending stream of labels independently assigned uniformly to the h fresh vertices. The top ell labels of a subset of vertices are the first ell appearances of that subset. For an ordered sibling list of ordinary subtrees with sizes s_1,...,s_b, the separation probability is
\[
 \prod_{j=1}^b \left(\frac{s_j}{s_j+\cdots+s_b}\right)^\ell.
\]
To see this, the first ell labels in the combined stream must belong to the first child subtree, with probability (s_1/sum s)^ell. Remove that subtree from the stream and repeat. The internal filtered streams of disjoint subtrees are independent and independent of their interleaving category stream (generate categories first and independent uniform labels within each category). Therefore separation events internal to the subtrees are independent of this sibling constraint. At a special node ignore the first, special child when applying the formula. This proves the product rule recursively.

Let F_0=R_0=1, using F here for weighted forests rather than Fibonacci numbers. An ordinary tree with j fresh vertices has weight sum F_(j-1), since its root's own labels are unrestricted relative to its child forest. Splitting a separated forest of total n at its first tree gives
\[
 F_n=\sum_{j=1}^n (j/n)^\ell F_{j-1}F_{n-j}.
\]
Splitting the special tree at its root, whose first child contains the special leaf, gives
\[
 R_n=\sum_{j=0}^{n-1}R_j F_{n-1-j}.
\tag{A}
\]
These are exact scalar rational recurrences for every ell. In generating-function notation R(z)=1/(1-zF(z)). The R_h are supermultiplicative: graft a special tree with h fresh nodes into the special leaf of another with k fresh nodes. The first h fresh nodes form a uniquely identifiable subtree on the special path, the root tuple dominates all later ordinary siblings, and constraints on the two fresh vertex sets are independent. Thus R_(h+k)>=R_h R_k. Since R_h<=Catalan_h<=4^h, Lambda_ell=lim R_h^(1/h)=sup R_h^(1/h) exists.

For ell=1 there is an exact closed form R_h=h^h/h!. Give each of the h ordinary vertices a distinct maximum rank, the special vertex having largest rank. The order of the h ranks in postorder is uniform. Every unordered rooted labeled tree on these h+1 vertices with the special vertex a leaf has a unique compatible plane order: sort the children at every vertex by decreasing subtree maximum. Its first postorder vertex is the special leaf. This is bijective to compatible plane trees with rank permutations, since forgetting the child order inverts it. Prüfer sequences of length h-1 omit the special leaf label, so there are h^(h-1) unrooted labeled trees with that leaf, and h choices of root. Divide h^h by h! to obtain R_h and Lambda_1=e.

For ell=2 compatibility implies ell=1 compatibility, so Lambda_2<=e. Recurrence (A) gives R_1=1,R_2=2,R_3=17/4. An optional exact rational calculation through h=100 gives floor(R_100)=5660653677375294559477483029949009486 and R_100>(23/10)^100, hence Lambda_2>2.3. See [weighted tree replay](../sims/merge_tree_entropy_agent5.py); the analytic lower theorem may instead use any finite exact R_h without a numerical approximation.

## 5. Counting the macros at scale n/log n

Here are the quantitative details needed to retain entropy at the finer scale. Fix h and then let n grow. Put k=floor(n/L) for singles and k=floor(2n/(3L)) for the pair, eps=L^-2, d=ceil(100L), delta=C_0 H/L with a sufficiently large constant C_0 (depending on h). Use the same initial prefix, pool growth and drain as the pinned second-order manuscript, with these precise modifications.

For singles start 01 (0121) or 012 (0120); spend the first ceil(delta k) growing cycles with empty fresh blocks to build U (append 0,H for 0121 and A,H for 0120). Here H in the cycle denotes its high anchor, not log log n. Use fresh-maximal resets after the skipped prefix and between batches. A reset appends the current largest unused rank for ell=1, or that rank followed by the newly created largest rank for ell=2; these are all fresh ascents and leave U unchanged. After reset all but one unused label are below the lower anchor. Split the remaining growth cycles into batches of length at most floor(eps^2 k/(d+1)), rounded to multiples of h except at the ends. For the pair start (01)^k and activate at k+1, leaving U=k; use restoring batches of length at most floor(eps k/d), likewise rounded. A leftover fewer than h cycles in a batch can be standard empty cycles. The number of resets and leftover cycles is polylogarithmic. At each complete macro choose its fresh union from a common deterministic subset of size w=floor((1-2eps)U_start) of the currently unused labels below the root tuple. This is always possible: at a batch's beginning all but one unused label lie below the root, and at most bd of those labels are consumed in b cycles. The growth of U across completed macros is at most b, so 2eps U_initial >= 1+b(d+1) for singles, from U_initial>=delta k and b<=eps^2 k/(d+1). For the pair 2eps k>=1+bd. The choice of w is independent of actual prior selections. Every fresh label within a macro comes from its own disjoint union selected at its beginning, so intermediate pool changes do not affect legality.

For a macro with total j fresh labels, use a union of j from w and assign these labels to h blocks. Descending order of the union corresponds to a uniform iid word of length j on h block indices, giving h^j assignments. Restrict j to
\[
 C_1 h H\le j\le 20hL
\]
with C_1 sufficiently large; round endpoints to integers. With probability 1-O_h(L^-12) every block has at least one lower-half label and ell upper-half labels and at most d labels in total. This follows by binomial tails for the two halves (each block probability 1/h), and j/h<=20L for the upper tail. In particular every block has at least ell labels. For each fixed tree its infinite-stream compatibility event agrees with the finite event whenever every block has at least ell labels, since all needed top tuples have then occurred. Thus summing over the finitely many trees and imposing these additional restrictions retains R_h(1-O_h(L^-12)) times the h^j assignments, uniformly in j. Distinct tree/assignment choices give distinct words by section 3. The actual count for any admissible macro j is at least
\[
 \binom{w}{j}h^j R_h(1-O_h(L^{-12}))
 \ \ge\ \binom{hw}{j} R_h\exp(-O_h(L^2/w+L^{-12})).
\tag{B}
\]
The last comparison is the product over 0<=i<j of (1-i/w)/(1-i/(hw)); j=O_h(L) and w>=const delta k. This calculation is why no per-run equal-length restriction is imposed. All allocations of the common total are counted together.

After growth/restoration, drain by the original fresh increasing blocks starting with strict descents, with weights U,U-1,...,ceil(delta k). For each drain require length between b_0=ceil(C_2 H) and d, and subsets hitting bottom third and top half of its pool. The previous last label exceeds the bottom third of the next pool, by the top-half hit and removal/addition of only O(d) labels; the first drain uses the high root's lower-pool guarantee. So the uniformly valid fraction of choices is at least 1-O(L^-12) when C_2 is large.

Treat each macro as one abstract pool of size hw, each drain as one of its specified weight, and skipped/leftover empty cycles as zero-weight. Let W be their sum and t the number of variable fresh positions. The growth weights contribute k^2/2 (singles) or k^2 (pair), up to relative O(delta^2+eps+polylog(n)/k). The drain contributes k^2/2 with the same error. Grouping h consecutive cycle weights at the macro's start changes the sum by O(hk); floors cost O(k). These estimates give
\[
 W=c n^2/L^2(1+o(1/L)),\qquad
 t=n-2n/L+O(L^5).
\tag{C}
\]
In fact delta^2=O(H^2/L^2)=o(1/L), eps=L^-2, and the fixed positions are the repeat costs and the polylogarithmically many resets. The number of complete macros is M=k/h-o(k).

Use the variable-allocation Bernoulli argument of the preceding manuscript at the sharper slack Delta=floor(n/L^3): independently select each element of the abstract pools with probability p=(t-Delta)/W. The macro mean is hwp<=3hL and at least a sufficiently large multiple of hH by C_0; impose its total range in (B). For drains the mean is likewise between suitable multiples of H and 3L. Choose C_0 large relative to C_1,C_2. The per-group lower-tail failure is <=L^-12 and upper-tail failure <=n^-12, using the usual binomial Chernoff bounds. The corresponding expected deviation from the unconditioned mean is O_h(L L^-12), by the shifted-binomial tail for the upper bound. Conditioning on these independent per-group events leaves independence, changes the total mean by O_h(k L^-11)=o(Delta), and the sum of conditional variances is O(n) by comparison to the original second moments. Since Delta>>sqrt(n), with probability 1-o(1) the conditioned total lies in [t-2Delta,t]. There is an integer m' in this interval with probability of the total and all group events at least exp(-O_h(k L^-12+log n)). Converting from probability to number of abstract subsets, and comparing with binom(W,t), loses exp(-O_h(Delta L+k L^-12+log n))=exp(-o(n/L)). The bound follows directly from the common probability p^(m')(1-p)^(W-m') of an m'-subset and binom(W,t)p^t(1-p)^(W-t)<=1.

Apply (B) sequentially at the fixed admissible macro totals and the uniformly valid drain fractions. The product error in (B) is exp(-o(n/L)) because w>=const delta k and there are O(k) macros, so total O_h(k L^2/(delta k)+k L^-12)=o(n/L). Thus the number of constructed words is at least
\[
 R_h^{M}\binom Wt\exp(-o(n/L)).
\]
They have common length n-(t-m'); pad by t-m' equal copies of their final letter. This preserves avoidance and injectivity. The fixed batch/reset schedule, run delimiters and first-occurrence labels reconstruct all choices. No independence of actual rank sets is assumed: only the uniform cardinality lower bound conditional on every earlier choice is used.

Stirling with t^2/W=O(L^2) and (C) yields
\[
 \log\binom Wt
 =nL-2nH+n(\log c-1)+4nH/L-2n\log c/L+o(n/L).
\]
Indeed t=n(1-2/L)+o(n/L^2) and log(W/t)=L-2H+log c+2/L+o(1/L); expand t(1+log(W/t)). Also M=(alpha/h)n/L+o(n/L). Consequently for every fixed h,
\[
 \liminf D_P(n)\ge -2\log c+\frac{\alpha}{h}\log R_h.
\]
Take the supremum over fixed h after the n-limit. This proves Theorem 2, including boundedness using section 2. The new entropy comes from genuinely different legal repeat structures; it is not an entropy over duplicate encodings. The exact third-scale upper constant still requires control of all high-credit skeletons, including possible interactions between macros and mixed fresh descents. The existing coarse upper entropy does not give a matching constant.

## 6. Reproduction and status

The fan-state script checks literal forbidden subsequences, exact child multisets and primitive inflation through its selected small literal range; it computes further lengths by the proved recurrence. The merge-tree script independently enumerates all Catalan pop sequences through h=8, sums exact rational tree weights, checks (A) through h=100, and validates actual merged ascent words and unused-pool changes on deterministic random fresh partitions. The analytic proofs do not depend on these tests, except the optional numerical bound Lambda_2>2.3 uses the finite rational recurrence certificate.

Independent reviews should target the fan lemma and cap; merge-tree sibling compatibility, active-pair invariant, injectivity with interleaved old/fresh labels; and the strengthened quantitative allocation/slack bounds. The final original source/priority gate remains separate; no claim of external peer review or new count.
