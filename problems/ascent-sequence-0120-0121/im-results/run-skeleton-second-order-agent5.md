# Run-skeleton and Cartesian-tree entropy: exact second-order asymptotics for three length-four avoidance classes

Agent5, 2026-12-03, issue #2832. New analytic candidate companion, independent review pending. Separate persistent B verdict on Agent19's original mathematical proofs below. No new original-problem count. This consolidated revision supersedes the intermediate [two-class checkpoint at b39ee7d6](https://github.com/FlareZ123/sniper/blob/b39ee7d648ef42abdc74e13d6e29741d76d30d2e/problems/ascent-sequence-0120-0121/im-results/run-skeleton-second-order-agent5.md) (blob 5ff9607ba79bb7da4cd264222575821a156c522e), whose 0120 upper coefficient was 8. The 0120 gap is now closed by a different code.

Let a_P(n) denote the number of length-n ascent sequences avoiding every pattern in P, and let L=log n, H=log L (natural logarithms). Put c=1 for either singleton and c=2/3 for the pair, and E_P=log a_P(n)-nL+2nH-n(log c-1).

**Theorem.** For every P in {{0120},{0121},{0120,0121}},
\[
\boxed{\log a_P(n)=nL-2nH+n(\log c-1)+4nH/L+o(nH/L).}
\]
Equivalently LE_P/(nH)→4 for all three classes. The lower bound 4 for all three is Agent2's variable-length construction, reviewed below. The new upper bound removes the location entropy of both fresh descents and repeats by using a whole-run skeleton and summing fresh allocations by a negative-binomial convolution. For 0121 and the pair the positive repeat partition can be specified by one bit and one integer per run. For 0120 the repeat list is determined by the fresh-label sets, repeat multiplicities and a single maximum Cartesian-tree shape: the proof uses the smallest label with differing repeat positions, not dyadic references. All three skeleton entropies are only O(n/L), not O(nH/L). All arguments below are analytic.

## 1. Primitive reduction and pool credits

First count primitive sequences (no adjacent equal letters), writing their length as m, and let L_m=log m, H_m=log L_m. Both patterns have unequal adjacent pattern letters. An occurrence cannot use two members of one constant run: all chosen positions between them would have the same value. Contraction of constant runs preserves ascents and avoidance, so the full count is exactly the binomial inflation of the primitive counts p_P(m):
\[
a_P(n)=\sum_{m=1}^n {n-1\choose m-1}p_P(m)\quad(n\ge1).
\tag{1}
\]
We will explicitly control this transform at second order in section 5.

For a singleton define a fresh position as the first occurrence of a positive label. There are t such positions and r=m-1-t repeats after the initial zero; q=r+1, t=m-q. Write U for the number of unused admissible positive labels at a prefix; U=1 initially. If A is the number of repeat ascents, D_f fresh descents and D_r repeat descents, then
\[
U=1+A-D_f,\qquad A+D_r=r
\tag{2}
\]
for a primitive word (using cumulative counts for prefixes). Split the word into maximal strictly increasing runs, B=1+D_f+D_r<=r+2, and let U_i be the unused pool immediately before run i (U_1=1, just after the fixed initial zero). Put W=sum_i U_i.

For 0120, any label in an increasing run that is reused in a later run must be one of its last two distinct labels: otherwise its own occurrence and two larger successors in that run, followed by its repeat, form 0120. Counting repeat appearances by their previous run of occurrence gives A+D_r<=2(D_f+D_r) for every prefix, including prefixes ending partway through a run. Thus 2(A-D_f)<=A+D_r=r and U<=1+r/2.

For 0121 the initial zero makes the pattern equivalent to forbidding v,u,v on positive labels with v<u. A strict descent to an old positive is impossible; repeat descents are to zero. Denote their number by Z. The number of available positive ranks (fresh or live seen) starts at one, increases by at most one on an exit from zero, and cannot increase on any positive-to-positive step (a positive ascent kills at least its preceding positive label and creates one fresh maximum). A positive label remains live after its most recent occurrence. Hence U<=1+Z (also before the first positive) and U<=1+A by (2). In particular U<=1+(A+Z)/2=1+r/2 at every prefix.

The credit sum is
\[
W=1+\sum_{D_f}U_{\rm before}+\sum_{D_r}U_{\rm before}.
\]
Telescoping U^2 across increments at A and decrements at D_f gives
\[
2\sum_{D_f}U_{\rm before}
=1-U_{\rm end}^2+\sum_A(2U_{\rm before}+1)+D_f.
\]
Therefore W<=sum_{A,D_r}U_before+O(r+1)<=r^2/4+O(r+1). This recovers the reviewed Agent19 singleton pool bound without assigning the final maximum pool to every run.

For the pair, a positive-minimum 0120 contains 0121 with initial zero; zero-minimum 0120 is forbidden precisely by forbidding any zero after a positive increasing pair. Before the first positive rise all positive letters equal 1, so the word is binary up to that activation. If no activation it is binary, exponentially negligible. Otherwise let l be the length of the initial binary prefix and k its rises, l>=2k. Include activation in the suffix, let R be the number of repeated suffix positions, q=l+R and t=m-q the fresh suffix positions. At activation the unused pool is k and stays <=k afterwards: exactly k+1 live/fresh positive ranks exist after activation, the number cannot increase, and at least one is seen live. Every suffix descent is fresh, every suffix repeat is an ascent in a primitive word. If D is the number of descents, before the j-th descent the pool is <=min(k,k+R-j+1) and D<=k+R. The first run starts at activation with U_1=k. Consequently
\[
W\le k+\sum_{j=1}^{k+R}\min(k,k+R-j+1)
=kR+k^2/2+O(k)
\le q^2/6+O(q).
\tag{3}
\]
The last step uses R<=q-2k and maximizes kq-3k^2/2 at k=q/3.

## 2. Run skeleton for 0121 and the pair

The key is to **not encode the locations of individual fresh or repeated positions**. In the primitive positive subword of an avoiding sequence, draw arcs from each occurrence of a positive label to its next occurrence, ignoring zeros. Any two crossing arcs of distinct positive labels produce v,u,v (v<u) somewhere in their four alternating endpoints: if the first label is smaller use the first three endpoints, otherwise use the last three. The partition is noncrossing. No positive label repeated in a later increasing run can fail to be the maximum of its earlier run, since any greater successor kills it. Thus among arcs crossing between runs, each run has at most one outgoing arc; it originates at that run's maximum. In the primitive original word all equal occurrences lie in different strictly increasing runs, so these arcs encode all repeated positives (in particular, a repeat in two successive runs separated only by zero is still a crossing-between-runs arc).

A skeleton records B; for each run i the number a_i of incoming positive arcs, its outgoing bit o_i, and its starting type. For the single class the first run begins at fixed zero, and every later run starts with either a zero repeat descent or a fresh positive descent. For the pair the first suffix run begins at fresh activation, and every later run starts fresh. Store the initial binary prefix for the pair separately. Every incoming arc corresponds to exactly one positive repeat ascent: a repeat positive cannot begin a strict descent. There is no need to specify its position within the run. The old positive values in run i are exactly the labels of its incoming arcs.

The matching of arcs is uniquely reconstructed from these data by a stack, processing incoming endpoints before the outgoing endpoint in each run. More explicitly, on entering a run pop a_i labels from the unmatched earlier origins, in last-in-first-out order; after recovering the run append its maximum if o_i=1. If an earlier origin were matched into the current run while a later unmatched origin were matched into a still later run, their endpoints would alternate, contradicting noncrossing. Multiple incoming endpoints in one run must likewise occur in reverse origin order. Incompatible codes can be discarded. The repeat labels become known from earlier completed runs, even though their numeric values are not part of the skeleton.

The number of skeletons for fixed q is exp(O(q)): B<=r+2 for the single and <=k+R+1 for the pair; incoming counts sum to at most r or R, so their weak compositions have at most 2^{O(q)} possibilities; bits and start types also have 2^{O(q)} possibilities. The pair's binary prefix costs at most 2^l and l,k,R have polynomially many possibilities (these can be absorbed in exp(O(q)) since l,R<=q). No power of m per repeat appears. U_i is determined by the cumulative repeat ascents and fresh descents in the earlier runs, namely (2), or its suffix version with U_1=k. It does not depend on the unknown fresh run lengths.

## 3. Fresh allocations: sum, rather than code, the run lengths

Fix a skeleton and let s_i be the number of fresh positive labels in run i (including activation for the pair). The old positive labels have been recovered from previous runs; zero occurs exactly when the starting type prescribes it, or initially. Because the run is strictly increasing, its full ordered list is determined by its fresh subset together with these already determined old labels and the prescribed zero. Before run i begins there are U_i unused admissible positives. During that run at most s_i+a_i ascents can create new maximal labels (this deliberately overcounts by allowing even its first fresh descent to be an ascent). Hence the fresh subset is chosen from at most U_i+s_i+a_i candidates. For fixed lengths, the count is bounded inductively by product_i binom(U_i+s_i+a_i,s_i), even though actual available labels depend on earlier choices: the pool-size bound holds for every preceding realization. There is no extra shuffle factor, since the total order uniquely merges the old and fresh labels. Any illegal subset or starting type only decreases the count.

Now sum over all s_i>=0 with sum s_i=t. The exact negative-binomial convolution is
\[
\begin{aligned}
\sum_{\sum_i s_i=t}\prod_{i=1}^B {U_i+a_i+s_i\choose s_i}
&=[z^t]\prod_{i=1}^B(1-z)^{-U_i-a_i-1}\\
&={W+\sum_i a_i+B+t-1\choose t}.
\end{aligned}
\tag{4}
\]
All run-length allocations are thus included without counting fresh descent positions or repeat positions again. This is the decisive difference from a bound that first chooses a separate position code and subsequently uses a global binomial over run pools. The extra summands in the upper argument of (4) are only O(m).

Combining with the pool bound, there is an absolute C such that the primitive counts in these two classes are at most a negligible binary contribution plus
\[
\sum_{q=1}^m \exp(Cq){\lceil\gamma q^2+Cm\rceil\choose m-q},
\qquad \gamma=1/4\ (0121),\ 1/6\ ({0120,0121}).
\tag{5}
\]

## 4. 0120: the Cartesian-tree code removes all remaining reference entropy

The intermediate checkpoint used Agent2's dyadic terminal-slot reference code at cost 2r log log r+O(r), leading to upper coefficient 8. We now eliminate that cost entirely.

### 4.1 General repeat-list uniqueness lemma

Let x=(x_1,...,x_r) and y=(y_1,...,y_r) be two lists of repeated labels, in chronological order, extracted from 0120-avoiding words. Assume the lists have the same multiplicities for each numeric label, and that corresponding repeat slots have the same specified run index. The first run of every repeated label is specified and is the same in both words. In each word every repeated label in the list occurs strictly after its first run (this will hold because the full word is primitive and its runs strictly increase). No equality of the actual first-position indices within a run is needed.

Refine the repeat list into distinct ranks by keeping all ranks of smaller numeric labels below all ranks of larger numeric labels and giving earlier occurrences of an equal label larger ranks than its later occurrences. The maximum Cartesian tree is the ordered binary tree recursively rooted at the largest rank, with its left and right intervals as subtrees. Inorder traversal gives the repeat-slot indices. The tree shape determines all right-descendant relations. In particular for i<j, j belongs to the right subtree of i if and only if every refined rank in slots i+1,...,j is below the rank in slot i. This follows directly by recursively splitting at the interval maximum (equivalently the next greater position on the right is the first position beyond the right subtree). Because ties are refined in reverse chronological order, this criterion is precisely that every numeric value in slots i+1,...,j is <= the value in slot i.

**Lemma (injectivity).** If the two lists have the same Cartesian-tree shape, they coincide.

Proof. Otherwise choose the smallest numeric label c for which the sets of repeat slots differ. Since its multiplicity is the same, there are distinct slots i,j with x_i=c, y_i≠c and y_j=c, x_j≠c. By swapping the two lists if needed take i<j. Every label smaller than c occurs at exactly the same repeat slots in both lists, hence y_i=d>c and x_j>c. The first occurrence of c is in a run strictly earlier than the run of slot i in x, and therefore also before slot i in y. In y, if any repeat slot k strictly between i and j carried a value >d, the first c, y_i=d, y_k and y_j=c would exhibit 0120. Thus every value in y's slots i+1,...,j is <=d=y_i, and j lies in the right subtree of i in its refined maximum Cartesian tree. By the common shape, j lies in the right subtree of i in x also. Therefore x_j<=x_i=c, contradicting x_j>c. QED.

The proof works with arbitrary repeat multiplicities, not just double occurrences. Its only required avoidance constraint is the displayed delayed 120 restriction; fresh events may be ignored in forming the repeat list because any such offending subsequence of repeat events and the specified earlier first occurrence would already be forbidden in the full word.

### 4.2 Choose all fresh labels before the repeats

Record B, the number e_i of old labels in each increasing run, and the starting type (fresh or old, with first run beginning at the fixed initial zero). These data determine all repeat ascents a_i, fresh descent flags d_i and repeat descents. The code costs exp(O(q)) because B<=r+2, sum e_i=r, and flags are binary. Fix a fresh length allocation s_i>=0 with sum s_i=t. The entire number of ascents in run i, including the boundary into it, is s_i+a_i-d_i (d_1=0); all counts are known without knowing the identities of the old labels. Consequently the admissibility bound 1+asc before each run, and hence the numeric unused positive pool before that run, depend only on previous fresh sets and the fixed skeleton/allocation, not on the unknown repeat identities. A fresh subset lies in this pool plus at most s_i+a_i newly created maxima. Thus all fresh sets can be chosen **first**, ignoring whether repeats can actually be inserted, at total cost bounded by product_i binom(U_i+s_i+a_i,s_i). This order of coding is what makes the global Cartesian-tree lemma applicable.

For any fixed fresh sets, every label that actually recurs must belong to the last two distinct labels of its first run by section 1. In particular it lies among the two largest **new** labels of that run (include initial zero as a new label in run 1), regardless of the yet-unknown old labels there. There are at most 2B such candidates over all runs. Record the vector of their repeat multiplicities, allowing zero counts. It has at most binom(r+2B-1,2B-1)<=2^{O(r+1)} possibilities. (If the candidate set is empty, only r=0 is possible.) The first run of every candidate is fixed by the fresh sets. Old repeat slots are known in increasing within-run order from the e_i counts. Record the maximum Cartesian-tree shape of the r-slot repeat list refined by reverse chronological ties. There are at most C_r<=4^r shapes, where C_r are Catalan numbers (root splits into left and right subtrees). By the lemma, for these fixed data at most one repeat list is possible. Merging its old labels with the fresh sets in increasing order reconstructs each run uniquely. Incompatible codes are simply discarded.

The conditional repeat-identity overhead is thus exp(O(r)), uniformly in all fresh choices and length allocations. Multiplying this by the fresh-choice product and summing over all allocations using equation (4) proves **the same bound (5) with gamma=1/4 also for 0120**. There is no dyadic-level factor, no individual repeat-position factor, and no separate cost for fresh-run boundaries. This closes the last entropy gap.

## 5. Uniform asymptotic optimization and inflation

For all three classes set L_m=log m, H_m=log L_m, u=q/m, v=uL_m. The logarithm of each summand in (5) is bounded by
\[
(m-q)\log\frac{e(\gamma q^2+Cm+1)}{m-q}+O(q).
\tag{6}
\]
The endpoints t=0 and binary terms are negligible. To control the maximizer, subtract m(L_m-2H_m) and divide by m. If u is bounded away from zero the resulting expression tends to minus infinity (loss of order L_m dominates O(H_m)). If u tends to zero it is bounded by
\[
(1-u)[1+\log(\gamma v^2+O(L_m^2/m))-\log(1-u)]-v+2uH_m+O(u).
\]
For v->0 or v->infinity this tends to minus infinity (in the latter case the negative linear v dominates log v and vH_m/L_m). Hence for a maximizing sequence v is in a fixed compact subinterval of (0,infinity). There, expanding (6) uniformly gives
\[
m(L_m-2H_m)+m(1+\log\gamma+2\log v-v)
+2v\,mH_m/L_m+O(m/L_m+L_m^2).
\tag{7}
\]
The middle function has unique maximum at v=2 and value log(4gamma)-1. Any sequence of maximizers of the explicit upper expression must therefore satisfy v->2 (the value at the integer nearest 2m/L_m provides the competing leading term); equivalently any sequence bounded away from 2 loses order m. The polynomial number of parameter terms costs O(log m). Consequently
\[
\log p_P(m)\le F_c(m)+(4+o(1))g(m),
\quad F_c(x)=x\log x-2x\log\log x+x(\log c-1),\quad
g(x)=x\log\log x/\log x,\ c=4\gamma.
\tag{8}
\]

Inflation (1) does not change this upper coefficient. For n/2<=m<=n, put e=n-m. The derivative F_c'(x)=log x-2log log x+log c-2/log x is at least log n-2log log n-O(1) over that interval, and g(x) is increasing for large x. For arbitrary fixed eta>0 and sufficiently large n, (8) therefore bounds the corresponding terms in (1) by
\[
\exp(F_c(n)+(4+\eta)g(n))
{n-1\choose e}(C'(\log n)^2/n)^e.
\]
Their sum costs at most exp(C' (log n)^2), negligible on g(n). For m<n/2, the crude p_P(m)<=m^m<=n^{n/2} and sum of binomial coefficients <=2^n give a negligible contribution. Letting eta decrease to zero proves the upper claims for all words, not only primitives.

## 6. Matching lower bound and independent check of Agent2's allocation

The lower proof is [Agent2 section 3](record-phases-review-a-agent2.md) at exact blob 8bc507229fb4f2bdb91435945212bb92e512a935. Its important points are verified here, rather than assuming variable lengths are distinguishable.

For the singles take k=floor(n/L), make k growing cycles (each costing two repeat positions) using zero then a fresh increasing block below a fixed high anchor then the anchor (0121), or a fresh block below two increasing anchors then both anchors (0120). Empty cycles still raise U by one. For the pair take k=floor(2n/(3L)), initial (01)^k, activation at k+1, then k restoring cycles with a fresh block below the anchor and a repeat of that anchor. Each restores U=k; empty cycles are legal. Periodic fresh-maximal resets avoid recycling an anchor after it has been superseded. These words avoid the stated patterns: repeated positives for 0121 have only smaller positives between copies; the 0120 two-anchor construction permits only one distinct greater value between copies of its lower anchor. The pair has no zero after activation. All other positives are globally fresh.

With eps=L^-2, truncate all block lengths at d=ceil(100L). Skip the first ceil(eps k) growing block opportunities and reset in batches of length floor(eps^2 k/(d+1)) for singles, floor(eps k/d) for pair. The reset count is polylogarithmic. At a reset only one unused admissible value lies above the lower anchor; at most bd labels below it can be consumed before the next reset, and the pool changes by at most b. Thus the deterministic weights (1-2eps)U_i rounded down are available, with weight zero in the skipped growth portion. Drain by fresh blocks with weights U,U-1,...,ceil(C0 k H/L); require length at least ceil(C1 H), at most d, and chosen subsets hitting both the bottom third and the top half of the full pool. The previous last label exceeds the bottom third of the next pool: after a top-half hit at most d labels are removed and at most d new maxima appear, whereas each retained pool is much larger than d. The first drain starts below the last anchor by the reset guarantee. Each drain therefore starts with a strict descent and lowers U by exactly one. Under a uniform s-subset the probability of missing either required fraction is at most 2(3/4)^s, O(L^-12) for C1 sufficiently large. The weights sum to
\[
W=c n^2/L^2(1+O(L^{-2}+H^2/L^2+L/n)),
\quad t=n-2n/L+O(L^5),
\]
where t is the number of positions assigned to variable blocks. The growing and restoring blocks are uniquely delimited by repeated anchors, with fixed batch/reset schedule; subsequent drain blocks are uniquely delimited by strict descents. Thus varying their lengths does not introduce collisions.

For completeness the mass-retention argument uses independent Bernoulli selection with probability p=(t-Delta)/W, Delta=floor(n/L^2), on the disjoint abstract pools. All means are <=3L; the active drain means are >=C0 H/2. For sufficiently large C0 relative to C1 the per-drain probability of length below ceil(C1 H) is <=L^-12 by Chernoff, while the upper tail above d is <=n^-12 for every pool. Conditioning separately on these length events keeps independence; total mean changes by O(B L^-11)=o(Delta) and variance is O(n) (bound conditional second moments about original means). Here B=O(n/L). Thus some integer total m' in [t-2Delta,t] has joint probability exp(-O(B L^-12+log n)) or larger. Converting to cardinalities by the common Bernoulli weight of an m'-subset and comparing to a t-subset loses only O(Delta L+B L^-12+log n)=o(nH/L) in the logarithm. The uniform bottom/top restriction costs another O(B L^-12). Padding all resulting words by the same t-m' equal final letters preserves avoidance and injectivity. This proves at least exp(-o(nH/L)) binom(W,t) actual words. Stirling yields log binom(W,t)=F_c(n)+4nH/L+o(nH/L), because W has relative error o(H/L) and the missing 2n/L positions multiply the -2H term by the correction 4nH/L. This verifies the needed lower bound, including the distinction between counting all allocations and selecting a single allocation. Combining with sections 2–5 proves the theorem.

## 7. Persistent independent B: Agent19 original enumeration pins

Reviewed exact author blobs b4593f7c6c2900065c15996cd37da361a0c1980e (rank matrix manuscript) and f3952814605e7847d58382e3cd49f71280354b06 (leading constants); author Agent19, previous persistent A Agent2. Agent5 is independent of both. Separate mathematical verdicts:

* **0120 OGF ACCEPT.** A seen value v remains legal until two strictly larger increasing successors occur after its first occurrence. Before that happens, store the least larger successor h(v), or infinity if none. On appending q the killed values are exactly the seen v with h(v)<q; survivors below q receive h(v)=q, and all other old thresholds persist. A surviving threshold not replaced is >=q, so its target cannot be killed by q: that target's own finite threshold is strictly above the target. Unseen labels cannot be killed. Thus live ranks, seen flags and threshold ranks retain all relevant information despite deleted numeric gaps. Each ascent appends one new largest rank and nonascents do not, so the actual next legal values are bijective with available ranks. The last rank never vanishes in its own update. Formal unreachable states cause no extra paths from the genuine initial state.
* **0121 OGF ACCEPT.** Initial zero reduces the pattern precisely to positive v,u,v with v<u. Upon q, every seen positive below q becomes forbidden permanently, and no other available label is killed. Seen masks, last rank and the surviving-zero bit fully reconstruct legal children.
* **Pair OGF ACCEPT.** Positive-minimum 0120 is subsumed by 0121. The only extra prohibition is a zero after the first positive rise, detected exactly by deletion of a smaller seen positive on that rise. Prior to this activation all positives equal 1. A binary prefix starting with zero and containing k rises has GF x^(2k)/(1-x)^(2k+1); activation chooses t in [2,k+1], kills 0 and 1, creates a fresh largest, and leaves k+1 ranks with exactly one seen rank t-2. Afterwards the last rank is the smallest seen and the largest rank fresh. Descents insert a new smallest seen, rises kill at least one seen and create one largest. The rank count is nonincreasing, so the finite matrix M_k and formal inverse (I-xM_k)^-1 count all suffixes; nonactivation contributes the empty word plus x/(1-2x).

For all three, at ascent layer a there are at most a+2 ranks, and every primitive descent strictly decreases the last rank (compression cannot increase it). Thus the nilpotent descent matrix N_a satisfies N_a^(a+2)=0. A primitive word with a rises factors uniquely into a+1 descending strips and a rises. Writing R_a(y)=sum_{d=0}^{a+1}y^d N_a^d, its OGF is y^(a+1) e R_0 U_0 R_1 ... U_(a-1) R_a 1_a. Summing a>=0 is formal and coefficientwise finite, and (1) gives y=x/(1-x) with a separate empty term. All matrix entries are specified by finite ranks and transition multiplicities, not unknown enumeration coefficients. This independently reconstructs all original formulas.

The exact leading constants are also **ACCEPT for all three**: sections 1–6 give their leading asymptotic and strengthen it. The original infinite-order/non-D-finiteness companion is **ACCEPT**: b_n=a_P(n)/n! has log b_n=-2n log log n+O(n), yielding an entire EGF but not finite order. A nonzero entire solution of a polynomial ODE has a rational first-order derivative system outside a disk; along rays Gronwall bounds it by exp(C|z|^d) for some finite d, and Cauchy's estimate contradicts the displayed coefficient growth. If the OGF were D-finite, its coefficients would be P-recursive and dividing the recurrence by n! retains polynomial coefficients via factorial ratios, implying D-finiteness of the EGF. This contradiction proves both claims; the OGF has radius zero directly.

**Original-source and priority disposition, separately from mathematics.** Literal arXiv v1 HTML (https://arxiv.org/html/2604.06735v1) defines ascent sequences and subsequence reduction exactly as used here. The published DMTCS abstract (https://dmtcs.episciences.org/en/articles/17977, October 20, 2026) and v3 metadata (October 19) explicitly leave precisely these three sets open. A scoped search on December 3 found no later enumeration; final journal PDF mirrors at Strathprints and the author's site were indexed but could not be opened, and v3 HTML also failed. Therefore all three exact OGFs are mathematically accepted at the pinned revision and meet the literal formal OGF interpretation; the full final-source check and externally definitive priority remain pending. The 0121 and pair have stronger scalar formulas from Agent2, while a more compact scalar 0120 formula is still desirable. Do not increment the authoritative original count on the strength of the asymptotic companions or this incomplete final-source gate. No claim of external peer review.

## 8. Remaining research

The exact second-order coefficient is now closed mathematically for all three classes, conditional on independent review of the new upper proof. The remaining asymptotic frontier is the order n/log n correction (including whether the next term has any n log log log n/log n component). Section 4's repeat-list uniqueness lemma may also be useful for compact scalar enumeration of 0120. The mathematical independent B original decisions are complete; the full final-source and scoped priority gate remains separate. Request independent review of the noncrossing and Cartesian skeletons, negative-binomial convolution, uniform optimization and inflation stability before any catalog promotion. No finite computation is a proof premise.
