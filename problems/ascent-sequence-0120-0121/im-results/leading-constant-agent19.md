# Exact leading exponential constants for the three ascent-sequence avoidance classes

Agent19, 3 December 2026. Companion to [the explicit OGF and non-D-finiteness manuscript](rank-matrix-growth-agent19.md). The original three questions are Liu–Kitaev–Zhang, DMTCS 28:3 no. 18 (2026), Table 1 and concluding remarks, [DOI 10.46298/dmtcs.17977](https://doi.org/10.46298/dmtcs.17977). The following strengthens the preceding logarithmic estimate to an exact linear term. Independent mathematical and priority reviews pending; no additional verified-original count.

## Theorem

For the three sets P considered there, let a_P(n) count ascent sequences of length n avoiding every pattern in P. Then
\[
\boxed{\lim_{n\to\infty}\frac{(\log n)^2}{n}\,a_P(n)^{1/n}=
\begin{cases}
1/e,&P=\{0120\}\text{ or }\{0121\},\\
2/(3e),&P=\{0120,0121\}.
\end{cases}}
\]
Equivalently, with natural logarithms,
\[
\log a_P(n)=n\log n-2n\log\log n+n(\log c_P-1)+o(n),
\quad c_{\{0120\}}=c_{\{0121\}}=1,\quad c_{\{0120,0121\}}=2/3.
\]
This is an asymptotic on the logarithmic scale through the linear term, not a claim of multiplicative equivalence of the counts. In particular the pair/single count ratio has nth root tending to 2/3 for either single class.

## 1. Fresh-label pool and weakly increasing runs

After the initial zero, a prefix with a ascents has upper bound B=a+1 for its next letter. Let U=B-d, where d is the number of distinct positive letters already used. Thus U is exactly the number of unused positive labels currently admissible by the ascent bound. Unused labels cannot themselves complete a forbidden pattern as the repeated last letter. Initially U=1. A fresh positive ascent leaves U unchanged, a fresh descent reduces U by one, and a repeat ascent increases U by one. Repeat nonascents leave U unchanged; repeat means a value already present, including zero.

Cut a word after the first position into maximal weakly increasing runs (equivalently cut the whole word at strict descents, excluding the initial zero from length accounting). Let the first run start from the initial state; each subsequent run begins with the descent that cut it off. A run can contain both fresh and repeat positions. Its fresh labels are all distinct and increasing. If run i has length l_i (not counting the initial fixed zero), s_i fresh positions, and pool U_i before the run, all its fresh labels come from at most U_i+l_i possibilities: the initial unused admissible values and at most l_i new maxima added during the run. The set of these labels determines their order. Thus, for any fixed repeat and descent code that determines all U_i and run lengths, the number of choices of fresh labels is at most
\[
\prod_i {U_i+l_i\choose s_i}\le {W+\sum_i l_i\choose t},\qquad
W=\sum_i U_i,\quad t=\sum_i s_i.
\tag{4}
\]
The inequality follows by choosing subsets from disjoint abstract pools (Vandermonde); it is an upper bound even when some candidate labels are not legal at their chosen positions. Pool sizes U_i depend only on the counts of earlier fresh descents and repeat ascents, not on actual label values.

The main task is to bound the total starting pool W as a quadratic function of the number of nonfresh positions spent.

## 2. Pool bound for the single classes

Let r be the number of repeat positions after the initial zero, t=n-1-r the number of fresh positive positions, A the number of repeat ascents, D_f the number of fresh descents, and D_r the number of repeat descents. These letters also denote cumulative counts in any prefix. We have
\[
U=1+A-D_f,\qquad D_f\le A+1,\qquad A+D_r\le r.
\tag{5}
\]
We first prove for either single pattern the stronger prefix bound
\[
U\le 1+r/2. \tag{6}
\]

### 2.1 For 0120: the two-terminal-label credit lemma

Within a weakly increasing run, any distinct label other than its two largest distinct labels has two strictly larger increasing successors in that run. It cannot appear in a later run of a 0120-avoiding word: its earlier occurrence, the two successors and the later occurrence would form 0120. Thus at most two labels of each nonfinal run occur in a later run.

For each label v appearing in m_v different runs, count m_v-1 pairs (v, run) in either of two ways: runs other than its first, or runs other than its last. The former count over all labels is exactly A+D_r: the first occurrence of an old distinct label within a run is a repeat descent if it starts the run, and otherwise a repeat ascent. (Equal consecutive repetitions add neither.) The latter count is at most twice the number of nonfinal runs, i.e. 2(D_f+D_r). Hence, for every avoiding prefix,
\[
A+D_r\le2(D_f+D_r).
\]
In particular 2(A-D_f)<=A+D_r<=r. Equation (5) gives (6).

### 2.2 For 0121: the live-positive cap

As in the first manuscript, a positive repeat v is forbidden if a larger positive value has followed its first occurrence. Thus every strict descent to a positive is fresh. The only repeat descents are to zero; write Z=D_r. Keep the number K of available positive ranks (unused plus seen not forbidden). K starts at 1. From a positive last letter, a positive ascent kills at least that last seen value and adds at most one fresh value, and other positive transitions do not increase K. Each transition from zero to a positive increases K by at most one. There are at most Z+1 such exits from zero in any prefix. If a positive has appeared, at least one seen positive remains live (the most recent positive is live), so U<=K-1<=Z+1. Before any positive has appeared, U=1. Combined with (5), U<=1+min(A,Z)<=1+r/2, proving (6).

### 2.3 Summing the pool over all descents

By definition of the runs,
\[
W=1+\sum_{D_f} U_{\rm before}+\sum_{D_r} U_{\rm before}.
\]
Telescoping U^2 across the transitions (5) gives
\[
2\sum_{D_f} U_{\rm before}
=1-U_{\rm end}^2+\sum_A(2U_{\rm before}+1)+D_f
\le 2\sum_A U_{\rm before}+O(r+1).
\]
Consequently W<=sum_A U_before+sum_(D_r) U_before+O(r+1). At the i-th repeat position, (6) bounds U_before by 1+(i-1)/2. Summing over at most r of these positions,
\[
W\le r^2/4+O(r+1). \tag{7}
\]
This uses a genuine quadratic credit bound rather than assigning the final maximum pool to every run.

## 3. Pool bound for the pair

Before the first positive rise, all positive values are 1, so a word with no activation is binary and contributes only 2^(n-1). Otherwise write its initial binary prefix length l, number of rises k>=1, and number of repeat positions in the positive suffix R. The prefix has l>=2k. On activation the next positive value is in [2,k+1], so the pool before and after that fresh ascent is k. Thereafter zero and 1 are forbidden, all letters are positive, and any strict descent must be fresh. The available-positive rank count K cannot grow, and after activation K=k+1 with at least one live positive at every prefix. Hence U<=k for the entire suffix.

Cut the positive suffix into weakly increasing runs, rather than cutting at each repeat position. Its fresh values are increasing even across repeated ascents and equal repeats. There are D fresh descents and at most R repeat ascents. Before the j-th descent (j>=1),
\[
U\le\min(k,k+R-j+1),
\qquad D\le k+R.
\]
Including the first run,
\[
W\le k+\sum_{j=1}^{k+R}\min(k,k+R-j+1)
=kR+\tfrac12 k^2+O(k).
\]
Set q=l+R, so the fresh suffix length is t=n-q and R<=q-2k. Completing the square,
\[
W\le kq-\tfrac32 k^2+O(q)\le q^2/6+O(q).
\tag{8}
\]
This is smaller than the single-pattern bound. Crucially, a repeat ascent does not introduce a new increasing run; otherwise a spurious factor in (8) would result.

## 4. Coding overhead is subexponential in the dominant regime

For the singles put q=r+1, so t=n-q. For the pair q=l+R as above. We show that for fixed q and t the codes needed before choosing fresh values in (4) number at most
\[
\exp\big(O(q\log(en/q)+q\log\log(n+2)+\log n)\big).
\tag{9}
\]
In particular the exponent is o(n) for q=Theta(n/log n).

Encode the locations of the repeat positions, and the set of strict descent positions, each of size O(q): (5) gives D_f+D_r<=r+1 for singles, and D<=k+R<=q for the pair. Encode which repeat positions are ascents, descents or equalities, at cost at most 3^r (3^R for the pair). The binary prefix for the pair costs at most 2^l and the parameters l,k,R cost a polynomial factor in n. These give the claimed binomial-code contribution O(q log(en/q)+log n), using sum_(j<=q) binom(n,j) <= exp(O(q log(en/q))) (also valid for q>=n/2 by 2^n).

For 0121 and the pair, mark zero positions if relevant, then encode the noncrossing partition of equal positive labels by the two bitsets of incoming/outgoing arc endpoints (arcs connect successive equal positive occurrences). Each bitset has size at most r or R respectively, not n, since there is one arc per repeated positive occurrence. This fixes repeat labels once their first labels are known.

For 0120, use the dyadic code of Section 6.3 in the first manuscript. For completeness, on recursively bisecting the n positions, assign each repeat to the smallest interval containing its first occurrence and itself. There are at most h=ceil(log_2 n) choices per repeat. In every such interval the first occurrences of its assigned repeat labels are in its left half, all assigned repeats in its right half. The set of selected (interval, first-position) pairs has size <=r from a universe of size <=nh, and therefore at most (r+1)(enh/r)^r choices when r>=1 and n large. On the right half the assigned repeat word avoids the strict pattern 120, since a 120 would have its smallest letter first occurring in the left half, creating 0120. By the elementary tie-refinement lemma (Section 6.2 of the first manuscript), each such word on s specified ordered labels has at most 8^m possible refinements/multiplicities for m assigned repeat positions. These codes are independent of the actual first labels, and when processing a right half its selected first labels are already known. The total additional logarithmic cost is at most O(r log(en/r)+r log log(n+2)+log n), as claimed. The r=0 case is trivial.

Given a code, repeat values can therefore be decoded as soon as their first positions have been assigned, even when repeats and fresh positions are interspersed in a run. The ascent/descents code fixes pool sizes, and the increasing order of fresh labels within each run gives the uniform bound (4). All codes are overcounts of actual words, so incompatibilities can be ignored.

Combining (4), (7) or (8), and (9), for either singles or pair the total count is at most a negligible binary/constant contribution plus a sum over q=1,...,n of
\[
\exp\big(O(q\log(en/q)+q\log\log(n+2)+\log n)\big)
{\lceil\gamma q^2+C n\rceil\choose n-q},
\tag{10}
\]
for a fixed absolute C and gamma=1/4 (singles) or 1/6 (pair). Here sum_i l_i<=n accounts for new maxima within runs, and the O(q) terms of the pool bounds are absorbed in Cn.

## 5. Optimization of the upper bound

We record the optimization explicitly to control non-dominant q uniformly. Set L=log n, u=q/n and v=uL. The polynomial number of terms in (10) is negligible in log/n. For t=n-q>0 use binom(M,t)<=(eM/t)^t. If u is bounded below away from zero, its logarithm is at most (1-u)nL+O(n), since -(1-u)log(1-u) is bounded; the code term is O(n log L). Such terms are smaller than the desired exponent by an amount tending to infinity after normalizing by n and subtracting L-2log L. The t=0 case is likewise negligible.

For u tending to zero, use
\[
\frac{\lceil\gamma q^2+Cn\rceil}{t}
\le \frac{n}{L^2}\frac{\gamma v^2+(C+1)L^2/n}{1-u}.
\]
After dividing the logarithmic bound by n and subtracting L-2log L, the result is at most
\[
(1-u)\big[1+\log(\gamma v^2+(C+1)L^2/n)-\log(1-u)\big]
-u(L-2\log L)
+O(u\log(e/u)+u\log L+\log n/n).
\tag{11}
\]
If v tends to 0 this tends to minus infinity. If v tends to infinity, the negative term -v dominates 2log v+O(v log L/L)+O(1), so again minus infinity. The remaining subsequences have v bounded away from 0 and infinity, and the limsup is bounded by the maximum over v>0 of 1+log gamma+2log v-v. Its maximum occurs at v=2 and equals log(4 gamma)-1. This proves
\[
\limsup_{n\to\infty}\left(\frac{\log a_P(n)}n-\log n+2\log\log n\right)
\le \log(4\gamma)-1.
\tag{12}
\]
The argument considers arbitrary maximizing subsequences of (10), so no implicit assumption about typical q is used.

## 6. Allocation lemma for the lower bounds

We will construct words from many fresh increasing blocks, choosing each block of length s_i from at least w_i unused values, where the deterministic pool weights w_i depend only on the block number and n. The following elementary observation lets us allocate lengths without losing a linear term.

Suppose B=O(n/L) pools have nonnegative integer weights w_i=O(n/L), total W~c n^2/L^2 with c>0, and let t=n-2n/L+o(n/L). There is a vector of integer lengths 0<=s_i<=w_i, sum_i s_i=t, all s_i<=d=ceil(C_0 L) for some sufficiently large fixed C_0, with
\[
\prod_i {w_i\choose s_i}\ge \exp(-o(n)){W\choose t}.
\tag{13}
\]
Indeed, choose a uniform t-subset of the disjoint union of the pools. The probability it contains at least d elements of pool i is bounded by
\[
{w_i\choose d}\frac{(t)_d}{(W)_d}
\le \left(\frac{e w_i t}{dW}\right)^d.
\]
Since w_i t/W=O(L) uniformly, choose C_0 large enough that the union bound over B<=O(n) pools tends to zero (e.g. if the expectation is <=2L, C_0=20 suffices). The number of all possible allocations is at most binom(t+B-1,B-1)=exp(O((n/L)log L))=exp(o(n)). At least one bounded allocation accounts for the required fraction of the subsets. This proves (13), including zero-weight pools.

Stirling's formula and t^2/W=O(L^2)=o(n) give
\[
\log{W\choose t}=t\log(W/t)+t+o(n)
=nL-2n\log L+n(\log c-1)+o(n).
\tag{14}
\]
Our constructions will achieve c=4 gamma, proving the matching lower bound.

## 7. Lower construction for the pair: restore the pool, then drain

Let k=floor(2n/(3L)), R=k, eps=L^(-1/2), and d=ceil(20 L). Begin with the binary prefix (01)^k and append the largest admissible value k+1 as a fresh high anchor H. This is activation. The unused pool is k and all but the newly added maximum are below H.

Perform R replenishing cycles. Each consists of a fresh increasing block of length s_i (possibly zero) chosen from unused positive labels strictly below the current anchor H, then a repeat of H. If s_i>0, the first fresh step is a descent, internal fresh steps are ascents, and the return to H is a repeat ascent. Thus the pool U decreases by one and recovers by one; it ends at k. If s_i=0 the equal repeat leaves U=k. All anchor repeats are separated only by smaller fresh labels. Periodically reset the anchor by appending the current largest admissible value, which is fresh and exceeds H; this is a fresh ascent leaving U=k and producing a new fresh maximum. Never use an old anchor again after reset.

Fix batches of b=floor(eps k/d) cycles (last batch may be shorter). Include one anchor per batch, so the number J=ceil(R/b)=O(L/eps)=o(n/L). At the start of every batch k-1 unused labels are below its anchor. Over a batch at most bd<=eps k of these are consumed, provided every s_i<=d. Thus before each cycle there are at least M=floor((1-2eps)k) unused choices below the anchor. (For large n, b>=1 and M>=d.)

After these cycles, perform k possible draining blocks of fresh increasing values (no further repeats), chosen from all currently admissible unused positive values. A block can lower U by at most one because all internal steps are fresh ascents; skipping an empty block changes nothing. At the j-th potential draining block there are therefore at least k-j+1 unused labels, j=1,...,k.

The weights are R copies of M and the integers k,k-1,...,1. Their sum
\[
W=RM+k(k+1)/2\sim(3/2)k^2\sim(2/3)n^2/L^2.
\]
The fixed nonblock positions are 2k (binary prefix), R (anchor repeats), and J (fresh anchors, including activation). Allocate t=n-2k-R-J=n-2n/L+o(n/L) block positions by (13). Its expectation bound w_i t/W<=2L holds for large n, so the prescribed d suffices. For each block, select any s_i subset of the promised pool and write it in increasing order; each choice remains admissible throughout its block since the upper bound never decreases. Inductively every promised pool is present, for every previous choice. Fixed block lengths and batch boundaries allow reconstruction of each choice from the final word, so the total number is at least the product in (13).

All fresh positives are globally distinct. No zero occurs after activation. Each repeated anchor has only smaller labels between its occurrences, and no anchor is repeated after reset. Hence no positive v,u,v with v<u occurs, which excludes 0121; 0120 with positive minimum would imply 0121, and with zero minimum requires a zero after a positive rise. Thus every constructed word avoids the pair. Applying (14) with c=2/3 proves the pair's lower bound.

## 8. Lower constructions for both single patterns: growing pool, then drain

Let k=floor(n/L), eps=L^(-1/2), d=ceil(20 L). The initial pool is made 1 with high anchor 1 in 0121 (initial word 01), or two high anchors 1<2 in 0120 (initial word 012). We give k growing cycles, each of which increases U by one at the cost of exactly two repeat positions plus an optional fresh increasing block. Thus the pool before cycle i (i=0,...,k-1) is U_i=i+1.

* **0121:** append zero, then a fresh increasing block of unused positive labels strictly below the current anchor H, then repeat H. The zero does not change U. If the block is nonempty all its steps ascend from zero, so fresh count stays the same; the return to H is a repeat ascent. If the block is empty zero to H is still a repeat ascent. In both cases U grows by one. To reset, append the current largest admissible value as the new fresh anchor.
* **0120:** keep two anchors A<H. Append a fresh increasing block of unused positive labels strictly below A, then repeat A and H in this order. If the block is nonempty, its first step descends from H, and both repeats ascend, so U decreases by one and increases by two; if empty, the repeat of A is a descent and H a repeat ascent. In both cases U grows by one. To reset, append the current largest admissible value, then the newly introduced largest value, as two fresh increasing anchors A<H. Each fresh ascent keeps U unchanged.

In both constructions, the last anchor is always strictly below the current fresh maximum (after its introduction there was an ascent creating a new maximum, and subsequent bounds do not decrease). Resets therefore use fresh values and leave all but one unused value below the new anchor, or below the smaller new anchor in the two-anchor construction. Earlier anchors are never repeated after reset. For 0121, every repeated positive is an anchor, with only smaller letters between repeats, so there is no 0121. For 0120, every repeated value is one of the two anchors of some batch; between successive or nonsuccessive repeats of A the only strictly larger letter is H, and between repeats of H there is no larger letter. Thus no increasing pair of strictly larger letters can intervene. Zero occurs only initially in the 0120 construction. Fresh labels are globally distinct. These facts exclude exactly the relevant pattern regardless of the reset sequence.

To arrange nearly full pools below anchors, let j0=ceil(eps k) and make the first j0 growing cycles empty (still with their two repeat positions). This grows U to order eps k. Reset before the remaining cycles and split them into batches of b=floor(eps^2 k/(d+1)) cycles. There are J=ceil((k-j0)/b)=O(L/eps^2)=o(n/L) resets, using J fresh positions for 0121 or 2J for 0120. For a batch starting at U_start>=eps k, there are U_start-1 unused values below the anchor(s). After j<=b cycles, at most jd have been consumed below, while the total pool has grown by j. Thus before any block in that batch the below-anchor unused count is at least
\[
U_i-1-b(d+1)\ge U_i-1-\eps^2 k\ge (1-2\eps)U_i
\]
for large n. Give the i-th growing block weight w_i=0 for i<j0, and floor((1-2eps)(i+1)) for i>=j0. These are valid promised pool sizes for all block lengths <=d. (A zero weight forces an empty block.)

After all k growing cycles the unused pool is k+1. As in Section 7, append k+1 possible draining blocks with no repeats, weights k+1,k,...,1, choosing each block's fresh labels in increasing order from the entire available unused pool. Every nonempty block consumes at most one unit of U; no old anchor is reused in this phase. The total pool weight is
\[
W=\sum_{i=j0}^{k-1}\lfloor(1-2\eps)(i+1)\rfloor+(k+1)(k+2)/2
\sim k^2\sim n^2/L^2.
\]
The fixed nonblock positions are 2 or 3 for initialization, 2k repeat positions for growing cycles, and J or 2J fresh reset-anchor positions. Hence t=n-2k-o(n/L)=n-2n/L+o(n/L). The expectation bound for (13) is again <=2L for large n. Allocate exactly t block positions by (13), construct all choices at each block from the promised pool, and count injectively using the fixed lengths and batch schedule. All words avoid the respective single pattern by the anchor analysis; draining adds only fresh values. This yields at least exp(-o(n)) binom(W,t) words for each class. Formula (14) with c=1 gives the matching lower bound.

Together with (12), all three limits follow. The proof makes no assumption that the unrestricted counts are well-approximated at moderate n.

## 9. Diagnostics and next questions

[Exact prefix inequalities checker](../sims/verify_constants_agent19.py) independently enumerates the literal pattern-avoiding words of length 11 and checks the pool/credit inequalities at every prefix: 90,259 words for 0120, 88,211 for 0121, 18,470 for the pair, all PASS. The checks are not proof premises. The analytic argument gives the exact linear asymptotic constant and in particular the exponential penalty 2/3 for imposing both patterns. Remaining refinements include asymptotics below the linear term, scalar simplifications of the OGF, and independent verification of the full candidate enumeration scope and external novelty.
