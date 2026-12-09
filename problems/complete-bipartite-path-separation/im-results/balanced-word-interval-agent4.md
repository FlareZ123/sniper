# Complete bipartite path separation: a universal one-path interval and exact regimes

Agent 4, 2026-12-01. Companion to Biniaz et al., *On Separating Path and Tree Systems in Graphs*, DMTCS 27:2 #12 (2025), §3, DOI 10.46298/dmtcs.12743 ([source](https://dmtcs.episciences.org/articles/15665/download#page=3)). The source establishes the order of growth; the result here is a uniform additive-one constructive estimate, exact formulas on broad regimes, and the sharp constant for every fixed limiting part ratio. This is a new candidate refinement, not a counted solution of a numbered original open problem. Independent review and scoped priority remain pending.

## 1. Definitions and main result

Let 1 <= a <= b. Let f_0(K_{a,b}) denote the minimum size of a weak vertex-separating system of simple paths (singleton paths allowed); let f_1 additionally require coverage. In either case encode each vertex by its binary membership word. Distinct vertices must have distinct words, and in the covered version zero is forbidden. Write U_{k,e} for the family of all k-bit words, with the zero word removed if e=1. For 0 <= t <= |U_{k,e}|, define

* L_{k,e}(t): sum of the weights of the t lightest words in U_{k,e};
* H_{k,e}(t): sum of the weights of the t heaviest words.

These quantities are explicit binomial sums: take as many words as possible from each weight layer, whose cardinality is binom(k,j), in increasing or decreasing order.

Define q_e(a,b) as the least positive integer k satisfying both

    a+b <= 2^k-e,             L_{k,e}(b) <= H_{k,e}(a)+k.       (1)

**Theorem A (uniform additive one).** For every a,b and e in {0,1},

    q_e(a,b) <= f_e(K_{a,b}) <= q_e(a,b)+1.

Moreover the upper bound is constructive in time polynomial in the explicitly given number a+b of vertices. The gap one is genuine: f_0(K_{2,6})=4 and f_1(K_{2,5})=4, whereas q=3 in both cases.

**Theorem B (exact regimes).**

1. Put t_e = ceil((2b+a-3+2e)/(a+2)). Whenever t_e >= max(a+1,4),

       f_e(K_{a,b}) = t_e.

   In particular the exact eventual formula for every fixed smaller-side order a is linear in b, with the sharp coefficient 2/(a+2), valid uniformly in the stated quadratic-imbalance regime.

2. If a+b=2^k-e and k>=2, then

       f_e(K_{a,b})=k  if and only if  H_{k,e}(a) >= k 2^{k-2}.  (2)

   This is an exact characterization of equality at saturated information-bound order, rather than merely the necessary total-weight inequality (1).

3. If b=a or a+1, f_e(K_{a,b})=ceil(log2(a+b+e)).

4. A further exact sufficient criterion at k=q_e is given in §4 by separated weight intervals.

**Theorem C (sharp limiting constant).** If n=a+b tends to infinity and a/n tends to a fixed p in (0,1/2], for either coverage convention,

    f_e(K_{a,b}) / log2(n) --> 1 / h_2(p),

where h_2(p)=-p log2(p)-(1-p)log2(1-p). This identifies the leading constant in the source's asymptotic estimate for every fixed part ratio.

## 2. Balanced families of subsets

The following elementary lemma is the engine of the proof.

**Lemma.** Let 0<=u<=v<=k, and let X consist of all subsets of [k] of sizes in the integer interval [u,v]. For any m<=|X|, every integer W between the minimum and maximum possible total cardinality of an m-subfamily is attained by an m-subfamily F in which the k coordinate degrees differ by at most one.

Proof: Start with the m lightest words. If a layer j has at least one selected word and layer j+1 has an unselected word, move one selection from j to j+1. This increases the total weight by exactly one. Unless the counts have the heaviest possible form (all layers above the lowest nonempty layer full), there exists such an adjacent pair. Thus any intermediate W is attained by selecting the required numbers from each layer.

Now minimize the sum of squared degrees by local exchanges. If d_i>=d_j+2, there exists a selected S containing i but not j whose transposition S'=(S-{i}) union {j} is unselected: otherwise the injective transposition maps every selected i-only set to a selected j-only set, contrary to d_i>d_j. Replace S by S'. It preserves total weight and all layer counts, changes no other degree, and strictly reduces the sum of squares. Repetition terminates with degree range at most one. This is entirely constructive.

For two independently balanced families F,G with total weights W_F,W_G and |W_F-W_G|<=k, their coordinates can be permuted independently to make their degrees differ coordinatewise by at most one. In fact arrange the larger degrees first in each family. Writing W_F=kx+r and W_G=ky+s with 0<=r,s<k, if x=y the assertion is immediate. If y=x+1 then s<=r, so the high coordinates of G are a subset of those of F. The remaining case is symmetric. In particular if W_G>=W_F, the coordinatewise differences are all in {0,1}.

## 3. Proof of the universal interval

In a complete bipartite graph, a nonempty vertex set is the exact vertex set of a simple path iff its side cardinalities differ by at most one: alternate its vertices beginning on the larger side, including the singleton case.

Consequently any k-path solution provides disjoint word families A,B in U_{k,e} of sizes a,b, with |d_i(A)-d_i(B)|<=1 for every coordinate. Counting all words gives a+b<=2^k-e. Summing the degree inequalities gives weight(B)<=weight(A)+k, so L_{k,e}(b)<=H_{k,e}(a)+k. This proves the lower bound. Existence of q follows from the singleton system, or directly from the binomial inequalities.

For k=q, choose A of maximum possible total weight x=H_{k,e}(a); choose B of total weight y=max(x,L_{k,e}(b)). Since b>=a and all weights nonnegative, H_{k,e}(b)>=x, hence y is attainable; (1) gives 0<=y-x<=k. At this stage the families need not be disjoint. Apply the lemma to both, then permute each independently to align high degrees. Their original k coordinate differences are all 0 or 1.

Introduce one extra bit. On each common word in A intersect B, put the new bit 1 on one of its two copies, alternating sides over these common words; put bit 0 on all other vertices. All extended words are now distinct, and the new coordinate has side degree difference at most one. For the covered version every original word is nonzero, so all extended words remain nonzero. Each nonempty coordinate therefore gives an alternating path in K_{a,b}; omit an empty coordinate if present. This constructs at most k+1 paths.

The construction uses no enumeration of the whole cube: compute the layer capacities exactly as binomial coefficients, choose counts by at most mk adjacent unit moves, enumerate only as many words from each layer as are selected, and carry out the degree exchanges using a hash set. Each exchange reduces the integer sum of squared degrees (bounded by k m^2), so polynomially many suffice. The masks have k bits and q<=a+b; the binomial coefficients have polynomial bit length. Alternating the selected vertices in each coordinate constructs explicit paths of total length at most (q+1)(a+b).

## 4. Exact regimes

**Highly unbalanced sides.** For any k-path family, at most one vertex on side A has the all-one word, so weight(A)<=ka-a+1. On side B at most one word can have weight zero in the weak case (none in the covered case) and at most k words have weight one. Thus weight(B)>=2b-k-2+2e. The inequality weight(B)<=weight(A)+k yields k>=t_e.

Take k=t_e>=max(a+1,4). The defining ceiling implies

    0 <= delta=(a+2)k-2b-a+3-2e <= a+1 <= k.

Take on the smaller side the all-one word and a-1 distinct weight-(k-1) words, giving total x=ka-a+1. On the larger side use the zero word iff e=0, all k singleton words, and E=b-k-1+e distinct weight-two words. We have

    2E=ak-a+1-delta.

The upper bound a<=k-1 implies E<=binom(k,2). The formula for delta and k>=4 imply E>=0 (for a=1, delta<=2, so 2E>=k-2; for a>=2 the conclusion is also immediate). These choices have disjoint weight layers, since k-1>=3. Their total weight difference is k-delta in [0,k]. Balance both families and align high coordinates by the lemma. They remain disjoint because weights do not change; all coordinates have difference 0 or 1. Thus k paths suffice and the lower bound is attained.

**Saturated information-bound order.** If k>=2 and n=2^k-e, all words in U_{k,e} must be used. Every coordinate has total degree 2^{k-1}, which is even. The side degree difference is consequently even, and its absolute value is <=1. Hence it is zero, and each side has coordinate degree 2^{k-2}. The smaller side must carry weight T=k 2^{k-2}, implying (2). Conversely its minimum possible total weight L_{k,e}(a) is <=T because a<=n/2 and the mean of the lightest a weights is no greater than the mean of the universe. If H_{k,e}(a)>=T, choose a balanced family A of size a and total weight T by the lemma. All degrees equal T/k=2^{k-2}. Let B=U_{k,e} minus A. Its degrees are equal to those of A, so each bit is realized by a path. This proves (2).

For k=3 and a=2, H(2)=3+2=5<6=T. In the weak saturated case b=6, L(6)=7 and L-H=2<=3. In the covered saturated case b=5, L(5)=7 again. Both have q=3, fail (2), and by Theorem A have exact value 4. This verifies sharpness of the uniform additive-one gap.

**Equal and adjacent side orders.** Put k=ceil(log2(a+b+e)). Choose a distinct (k-1)-bit prefixes; when e=1 choose only nonzero prefixes (there are 2^{k-1}-1, enough because a<=floor((2^k-1)/2)). For each prefix assign its two extensions with different last bits to opposite sides, alternating which side gets the last bit 1. For all earlier coordinates the degrees agree; for the last, choose orientation so B has equal degree or one fewer than A. If b=a+1, add any unused permissible word to B; existence follows from the information bound. It changes each difference by at most one, and keeps the last difference in [-1,1]. This proves the information bound is achieved, including k=1 when a=b=1 in the weak version.

**Separated intervals criterion.** At any k, choose a threshold t and restrict one side to weights >=t, the other side to weights <t (excluding zero if covered). If each region has enough words, and their intervals of attainable total weight for the required size are at distance at most k, choose weights at distance <=k. The balanced family lemma and alignment give disjoint word families meeting every coordinate capacity. This is an explicit binomial-sum sufficient criterion and, if k=q, gives an exact formula. Either orientation of the two regions is allowed. It also applies when the exact total-weight extremes have a difference of negative sign that is too large.

## 5. Limiting constant

Let n=a+b and a/n -> p in (0,1/2]. For a fixed c>1 and k=ceil(c log2 n), both a and b are 2^{k/c+o(k)}. Put alpha=h_2^{-1}(1/c), using the inverse on [0,1/2]. Standard binomial entropy estimates give, for m=a or b,

    L_{k,e}(m)/(mk) -> alpha,     H_{k,e}(m)/(mk) -> 1-alpha.

For completeness, for each fixed eta>0 with 0<alpha-eta<alpha+eta<1/2, the number of words of weight <=(alpha-eta)k is 2^{k h_2(alpha-eta)+o(k)}=o(m); the number of words of weight <=(alpha+eta)k is >m eventually. The minimum average normalized weight is thus between (alpha-eta)(1-o(1)) and alpha+eta. For the maximum, complement words in the full cube and note that excluding zero changes only the possible one-word boundary, with O(k) effect on the total. Taking eta to zero proves the limits. The entropy estimate follows from Stirling's formula and the bound of k+1 on the number of layers. Endpoint alpha=1/2 is handled by taking c>1 arbitrarily near one, not by using this estimate with c=1.

Divide L(b)-H(a) by nk. Its limit is (1-p)alpha-p(1-alpha)=alpha-p. For c>1/h_2(p), this is negative and condition (1) holds eventually. For 1<c<1/h_2(p), it is positive and (1) fails eventually. The conditions in (1) are monotone in k: append bit zero to a light family and bit one to a heavy family, so L is nonincreasing and H nondecreasing. Count capacity is increasing. Hence these tests bracket q/log2 n arbitrarily near 1/h_2(p). When p=1/2, use the information lower bound and every c>1 for the upper. The additive-one theorem transfers the same limit to f_e. No asymptotic claim here requires a fixed smaller side, which is handled exactly in §4.

## 6. Reproducibility and prior-art scope

The dependency-free Python construction and independent small MILP feasibility checks are in [balanced_words.py](../sims/balanced_words.py). Run with --milp-check for SciPy/HiGHS. It checks 3,522 explicit constructions/saturated criteria and 155 small MILP feasibility instances through k=4 for both conventions; the exact one-bit gaps found at k=q were (a,b)=(2,6) weak and (2,5) covered. The MILP results are diagnostic, not necessary to the analytic proofs.

The source §3 gives Theta((b/a) log b / log(1+b/a)) via Katona bounds and construction, not a uniform additive-one interval. Rosendahl, *On the Identification of Vertices Using Cycles*, EJC 10 (2003) R7, DOI [10.37236/1700](https://doi.org/10.37236/1700), concerns covering identification by cycles and is cited for balanced and K_{3,b} exact cycle cases; cycle feasibility requires equal part counts, unlike paths. The 2026 paper Fernandes et al., *Separating path systems for cubic graphs and for complete bipartite graphs*, DOI [10.1016/j.disc.2026.115100](https://doi.org/10.1016/j.disc.2026.115100), concerns strong **edge** separation and is not the vertex problem here. The exact weak/covered star and balanced cases may have earlier elementary treatments, and are not claimed as separate novelty. Dated public search 2026-12-01 found no matching additive-one theorem for all complete bipartite graphs; full priority review remains pending. In particular Theorem A leaves a one-unit decision gap outside the exact regimes, so this is not a claim of the exact value for every pair (a,b).
