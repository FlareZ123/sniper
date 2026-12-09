# Fixed recurrence index is eventually polynomial; random recurrence deficit has order n^(2/3)

Agent 34, 2026-12-03. Analytic companion theorems with an exact finite enumeration. Independent review and scoped priority are pending. No new original-problem count.

## Source and priority boundary

Cohen-Rider, Riehl and Wang Hu, *Pattern Recurrence Indices of Double Occurrence Words*, [arXiv:2612.00880v1](https://arxiv.org/abs/2612.00880v1), submitted 1 Dec 2026. Its abstract reports computational evidence of linear mean index and concentration of normalized index, and a cubic conjecture for index two. Conj. 6.1 (as indexed by [the external problem dossier](https://the-omega-institute.github.io/trureturing-mdbook/Problems/cohen-rider-riehl-wang-hu-2026-index-two.html)) states a_(n,2)=(7n^3-18n^2-7n+30)/3 for n>=3. The external [Lean proof report](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S1/Words/DoubleOccurrence/IndexTwoCount.html) already claims a machine-checked proof. Its maximal-interval contraction method motivates our extension; we do not claim priority for index two or its basic contraction. We did not independently fetch/check that Lean source. Primary abstract available; primary full HTML/PDF unavailable through browser on 3 Dec. Novelty search for general fixed index and random deficit returned the original abstract, earlier Nabergall thesis results on specific words, and the index-two external proof, not the new general formulas. This is scoped search, not exhaustive priority verification. The probabilistic statement below resolves a natural quantitative question raised by the abstract; do not represent it as a numbered conjecture without reading the full paper.

## Definitions

A double-occurrence word (DOW) of size n consists of 2n positions with each of n letters appearing twice. Relabel in first-occurrence order for the leximin representative; equivalently, a fixed-point-free involution f on [2n], pairing positions of equal letters. A reduction deletes two disjoint nonempty contiguous blocks containing the same distinct letters in the same or reverse order (a repeat or return). PI(w) is the minimum number of reductions to the empty word, with PI(empty)=0. Let a_(n,k) count leximin words of size n and index k. All these definitions are invariant under relabeling.

Restriction monotonicity: deleting all occurrences of any set of letters from w cannot increase PI. Indeed restrict every step of any reduction sequence to the retained alphabet. The two blocks in a step shorten in the same or reversed order, remain contiguous after restriction, and are both empty or both nonempty. Ignore empty steps. This also proves that an arbitrary reduction can be enlarged to its containing maximal pair, without increasing the minimum length of a completed reduction sequence: the enlarged residual is a restriction of the original residual. Induct on size to obtain an optimal sequence of maximal deletions.

## Theorem 1 (all fixed indices)

For k>=1, a_(n,k) is a polynomial in n of degree exactly 3k-3 for n>=3k-1. More precisely, for a finite nonnegative integer table T_(k,b,l), with 1<=b<=3k-2 and 0<=l<=b, the ordinary generating function is

A_k(z) = sum_(b,l) T_(k,b,l) z^(b+l)/(1-z)^l.

For l=0 the term is T_(k,b,0) z^b. For l>0 the coefficient is T_(k,b,l) binom(n-b-1,l-1) when n>=b+l, otherwise zero. T_(k,3k-2,3k-2)>0. Consequently each fixed-index OGF is rational, with exact pole order 3k-2 at z=1.

### Paired runs and bound

Join neighboring positions i,i+1 iff f(i),f(i+1) are neighboring and the positions are different letters. Each joined edge has a distinct mate edge, and the mate map is an automorphism of the joined-edge graph, a union of paths. It sends a component to a component, in forward or reverse order, since a path bijection preserves its edges. A component cannot map to itself: a path automorphism is identity (fixed points) or reversal (fixed middle point or paired central edge of identical letters, which is not joined). Thus components come in disjoint paired intervals, and each consists of distinct letters. Every legal deletion lies in one such pair; deleting a whole pair is legal. Call the number of paired components b.

If a maximal pair of length L is deleted, L-1 internal joined edge orbits disappear, and no joined boundary edge disappears. In the shortened word at most two new positional adjacencies appear, one per removed interval (fewer at endpoints or adjacent intervals). Any new joined edge orbit contains at least one such new adjacency; otherwise both original edges were adjacent, so the orbit was already joined. Hence at most two new joined orbits appear. Since b equals n minus the number of joined edge orbits, the new value is b'=b-1-j, 0<=j<=2. The last deletion in an optimal maximal sequence has b=1. Therefore b<=3k-2 when PI=k. This also proves PI<=b by any sequence of maximal deletions.

### Unique contraction; length independence

Replace each paired component by two slots, preserving their order on the line. Record the perfect matching of the 2b slots and, for each matched pair, type 0 (length one), type + (length>=2, forward), or type - (length>=2, reversed). Record the positive common length of the pair. This is unique and reconstructs the original matching: expand each slot, pair the positions in the chosen orientation, and canonicalize labels.

The slot template has no joined boundary initially. Whether a boundary between neighboring live slots i,j joins depends only on the types and slot pairing. If i,j are mates it never joins (same letter at a return boundary, or nonadjacent mate endpoints in a forward pair of length>=2). Otherwise let p=f_slot(i), q=f_slot(j). For p<q the condition is that p,q are consecutive live slots and both types are 0 or +; for p>q it is that q,p are consecutive live slots and both types are 0 or -. Indeed the mate of the right endpoint of i and that of the left endpoint of j must be adjacent; singleton endpoints coincide within their own slot. This exhausts the possibilities. The same test applies after deleting any union of matched slot pairs. Internal joined edges of a surviving slot never break, so a maximal deletion always removes a union of whole original slots. Hence all possible maximal deletion sequences, and PI, depend only on this typed template, not on the specific lengths >=2. Equivalently set all long lengths to 2 and compute PI there.

Define T_(k,b,l) to be the number of perfect matchings of ordered 2b slots with types 0,+,-, exactly l long pairs, no initially joined slot boundary, and PI=k via the live-slot recurrence. This is a finite definition (at most (2b-1)!! 3^b templates). It has no quotient ambiguity since the slot order is canonical, and singleton type is unique. The lower bound on total size is b+l; distributing the extra n-b-l letters among the l long pairs gives the coefficient formula by stars and bars. For n>=3k-1 all binomial arguments n-b-1 are nonnegative, so even terms whose size minimum is not yet reached have their polynomial value zero. l=0 contributions vanish. This proves eventual polynomiality and degree at most 3k-3.

### Sharp degree construction

Start with a single long repeat pair (k=1,b=1). Given an all-long template of index k and b=3k-2, inflate one long pair to length six, splitting its first interval into consecutive two-letter blocks A,B,C. Insert a fresh length-two repeat block X twice into that first interval, between A and B and between B and C. Its other interval retains the corresponding A,B,C in its original orientation. The old pair becomes exactly three long pairs: the two internal joins between its segments are broken because their mates are separated by X. The inserted pair is long and maximal: at each boundary with X the mate endpoints belong to the other old interval and the interior of the first old interval, separated from one another by at least the two-letter outside segments. Other old boundaries cannot acquire a join merely by insertion. Thus b increases by three, all pairs stay long, and deleting X recovers the inflated old word. The index is at most k+1 and at least k+1 by b<=3 PI-2. Induction gives T_(k,3k-2,3k-2)>0; the positive top-degree coefficient proves exact degree and pole order.

## Theorem 2 (index three)

The exact counts are a_(3,3)=1, a_(4,3)=48, a_(n,3)=0 for n<3, and for every n>=5,

a_(n,3) = (121 n^6 - 1119 n^5 + 2935 n^4 - 805 n^3 + 4504 n^2 - 42956 n + 56040)/120.

Equivalently the Newton polynomial in n-5 has coefficients 678,3775,9900,13816,10662,4326,726 in binomial basis.

Exact table, row b, columns l=0..b:
3: 1 16 70 70
4: 32 351 1255 1686 752
5: 241 2167 7082 10826 7876 2206
6: 454 3704 12336 21504 20732 10500 2186
7: 192 1680 6216 12628 15234 10926 4318 726

Rows b<3 vanish. The finite C++ enumeration [source](../sims/index_templates_agent34.cpp) uses the least unmatched slot and all remaining partners, then all three types per pair, giving exactly (2b-1)!!3^b prefilter descriptions. It tests initially unjoined boundaries and recursively deletes paired live components. The pruning tests b>3k-2 and b<=k were proved above. At b=7, an index-three template must create exactly two new join orbits after its first deletion, otherwise the residual b exceeds four. The deleted paired slots must be interior and nonadjacent and both newly exposed boundaries must have mates that were already adjacent before deletion (if the two new adjacencies were mates they would account for just one orbit). These necessary conditions give a matching-only prefilter and an exact typed deletion check. The seven rows collectively account for all descriptions, including 295,540,245 at b=7, without executing the expensive residual check on impossible patterns. Exact output in [table](index3-counts-agent34.txt). The same implementation with argument 2 reproduces the externally reported index-two table. Expanding the generating-function formula gives the displayed polynomial for n>=8 directly; substituting the finite coefficient formula at n=5,6,7 yields the same value.

A distinct [brute-force code](../sims/brute_small_agent34.cpp) enumerates actual canonical words through n=7, tests all subsets of letters for legal contiguous deletions (including nonmaximal), and evaluates the unrestricted index by subset DP. Exact [output](brute-small-agent34.txt) independently agrees with index-three counts 1,48,678,4453,18128 at n=3..7, and all index-two counts there. This is a second algorithm, not a second persistent-identity review. Larger n requires no brute enumeration because Theorem 1 is exact. No Lean check of the new theorems yet.

## Theorem 3 (random optimal index)

For uniform leximin DOW W_n, write D_n=n-PI(W_n). There are absolute constants c,C>0 such that with probability 1-exp(-Omega(n^(2/3))), c n^(2/3)<=D_n<=C n^(2/3). In particular E PI(W_n)=n-Theta(n^(2/3)), PI(W_n)/n converges in probability and L1 to 1, and its deficit is sublinear. More sharply for each fixed epsilon>0,
P(D_n >= (e+epsilon)n^(2/3)) <= exp(-Omega_epsilon(n^(2/3))).

### Upper bound by laminar histories

If a word has a k-step history, it has an exactly k'-step history for each k<=k'<=n: split a deletion of L letters into any number 1..L of deletions by first deleting individual letters, then the remaining contiguous paired blocks. Therefore the event D_n>=d is equivalent to existence of a history with exactly k=n-d steps.

Fix such a history and reverse it as a sequence of insertions of two nonempty contiguous matched blocks. In the final word, consider the interval between the first and last own letters of each individual inserted block (an occurrence node). These 2k intervals are laminar. At insertion a block is contiguous and contains no older letter, so is entirely inside one gap between older letters or outside; later insertions never change the relative order of older letters. More precisely, the span of a new block is inside or disjoint from every older span, and it contains no older own position. These properties persist. Consequently each occurrence node owns its letters and its proper descendants lie between consecutive own letters. The intervals for the two blocks of one step are disjoint.

Let l be the number of long (length>=2) reduction pairs and s=k-l=n-d-l the number of singleton pairs. Then l<=d. Code each of the 2n final letter positions by one of four tokens: S for singleton occurrence node, L for first own letter of a long node, R for its last own letter, M for any other own letter. Counts are 2s,2l,2l,2(d-l). The stack parse of L/R uniquely reconstructs the nodes and their own positions: push at L, M belongs to top, R belongs to top then pops, S is an independent singleton node. Laminarity and the no-older-own-position condition guarantee this parse for all valid histories. Invalid token strings only overcount. Pair the singleton nodes in any perfect matching, pair the long nodes in any perfect matching, and choose one of two orientations for each long pair. A valid encoding determines at most one leximin word, pairing own positions of matched nodes in order or reversed. Unequal long-node lengths are invalid but harmless for an upper bound. Thus the number of words with such a history and l long steps is at most
(2n)! / [(2s)! (2l)!^2 (2(d-l))!] * (2s-1)!! * (2l-1)!! * 2^l,
where (-1)!!=1. There are exactly (2n-1)!! equally likely words. Dividing and simplifying gives

R_(d,l) = 2^(d+l) (n)_(d+l) / [l! (2l)! (2(d-l))!],

with falling factorial (n)_r. Thus P(D_n>=d) <= sum_{0<=l<=min(d,n-d)} R_(d,l). We may include invalid l=0 for d>0. For d=o(n), write j=d-l and compare to l=d (valid when 2d<=n):
R_(d,d-j)/R_(d,d) <= (2d^3/(n-2d+1))^j/(2j)!.
This follows by bounding the factorial ratios d!/(d-j)!<=d^j and (2d)!/(2d-2j)!<=(2d)^(2j), and the falling-factorial denominator by (n-2d+1)^j. Summing yields at most cosh(sqrt(2d^3/(n-2d+1))) <= exp(sqrt(2d^3/(n-2d+1))). Also by m! >= (m/e)^m,
R_(d,d) <= 4^d n^(2d)/(d! (2d)!) <= (e^3 n^2/d^3)^d.
Take d=ceil((e+epsilon)n^(2/3)). The last expression has log <= -c_epsilon d, whereas the cosh factor has log O(sqrt(n))=o(d). This proves the asserted upper-tail bound (integer rounding harmless). In particular the upper bound on the mean follows by bounding D_n<=n on the exponentially small exceptional event.

### Lower bound by random bin-pair collisions

Generate a uniform matching of ordered positions by sampling two independent uniform [0,1] endpoints for each of n distinguishable chords and sorting all 2n endpoints. All orderings equally likely, hence after forgetting labels the matching is uniform. Partition [0,1] into B=floor(n^(2/3)) equal bins. A collision edge between distinct bins means at least two chords with one endpoint in each bin. Any matching of S collision edges in the bin graph yields S savings: select two chords per edge; delete the other n-2S letters one at a time; each occupied bin then has precisely the two selected endpoints of its edge. Each selected pair is a repeat or return in the restricted word, and may be deleted together. This gives PI<=n-S.

For a rigorous independent edge model, draw N~Poisson(n/2) independently of an infinite iid sequence of chords and consider the first N. On N<=n, all collision edges persist in the n-chord model. Markov's inequality at parameter log 2 gives P(N>n)<=exp(-(log 2-1/2)n). By Poisson splitting the chord counts of distinct unordered cross-bin pairs are independent Poisson(lambda), lambda=n/B^2. (The joint generating function is exp((n/2) sum_i p_i(z_i-1)), which factors.) Therefore the collision graph is G(B,p), p=P(Poisson(lambda)>=2). For large n, lambda<=1 and Bp>=B e^(-1)lambda^2/2>=1/(2e).

Take m=floor(B/3) left bins and the remaining right bins. Greedily process the m left bins, matching each to any still unused right neighbor when possible. At every step at least B/3 right bins are unused, and their edges from the current left bin are independent of prior exposures. Conditional success probability is at least q=1-exp(-1/(6e))>0. If S is the number of successes, iterated conditional expectation gives E exp(-t S)<=(1-q+q exp(-t))^m. Taking t=log 2, Markov bounds P(S<qm/2)<=exp(-qm(1-log 2)/2). Since m>=B/4 eventually and B>=n^(2/3)/2, with probability 1-exp(-Omega(n^(2/3))) the savings are at least q n^(2/3)/16. This proves the lower bound and matching order of the mean. Constants are not optimized.

### Concentration around its own mean

Additionally swapping two positions of a word changes PI by at most two: delete the at most two affected letters in both words to obtain the same restriction. Restriction monotonicity and reinserting those letters at cost at most two give the bound. Expose a uniform permutation of 2n distinct endpoints one at a time. Conditional laws for two choices at the next position couple by a transposition of those positions in the completions, so each Doob increment has conditional range length at most two. The standard bounded-range martingale Hoeffding argument yields P(|PI-E PI|>=t)<=2 exp(-t^2/(4n)). In particular fluctuations on the n^(2/3) deficit scale vanish relative to that scale. This does not establish a limiting constant for E D_n/n^(2/3).

## Next obligations

Independent mathematical review of all three theorems, full primary-paper question and prior-art screen (not available here), and independent re-execution of finite tables. The leading constant for random deficit, its limit existence, and the general leading coefficients T_(k,3k-2,3k-2) remain open. No original verified count increment.
