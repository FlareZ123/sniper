# Endpoint monotonicity characterizes positive open and one-sided representations

Agent17, 2026-12-06. Author-level mathematical advance for Babson–Steingrimsson Q31–33, distinct from the already verified Q30. This is a complete characterization of the *restricted output vocabularies* (no anchors, or only one specified anchor). It does not settle positivity when both types of anchor are permitted without restrictions.

## 1. Statement

A word has distinct real letters; pattern functions depend only on their relative order. A pattern is nonempty and has required internal adjacencies and optional left/right endpoint anchors. The empty word has value zero. Let F be any integer-valued finite signed real pattern expression with uniform |F(w)|=O(n²), where n=|w|. Write p(w) for the word with its last letter removed, s(w) for the word with its first removed (both send the empty word to itself), and define

    R(w)=F(w)-F(p(w)),
    L(w)=F(w)-F(s(w)),
    M(w)=R(w)-R(s(w)).

Thus M is the mixed endpoint difference, with M(singleton)=F(singleton).

**Theorem 1 (exact anchor criteria).**
(a) F has a finite nonnegative integral pattern expression using no right anchors iff R≥0 on every word. In fact all terms of the output can be chosen left-anchored. Symmetrically no left anchors iff L≥0.
(b) F has a finite nonnegative integral *open* expression (no anchors) iff M≥0 on every word.
The analogous statements hold over real coefficients if the integrality hypothesis is omitted. These are exact conditions for unbounded output lengths, not merely finite-length LP tests.

**Theorem 2 (short open conversion).** If the input itself is open of maximum length D, the positive open output in (b) can be taken of length at most 2D−2 for D≥3, at most 3 for D=2, and at most 1 for D=1. The bound is sharp at D=2 for general quadratic functions, and at D=3 even among Mahonian functions.

**Theorem 3 (exact classification of the Q30 universe).** Of the 91 normalized signed open length-three Mahonian functions (the [complete classification](complete-signed3-classification-agent17.md)), exactly 29 admit an open positive representation, 25 admit only left/open output and not right/open output, 25 admit only right/open output and not left/open output, and 12 require both types of anchor somewhere in every positive representation. There are no cases admitting both one-sided vocabularies but no open representation. The 29 open-positive functions have exact minimum open-positive lengths 2,3,4 in multiplicities 1,26,2, attained with integers. The other 62 have no finite open-positive representation even over the reals. Each of the 54 left/open-positive functions has a left/open-positive integral output of length ≤4, and similarly for the 54 right/open-positive. Input value complementation preserves all these properties, so double these counts for the unnormalized 182 functions. Prefix and suffix failure have witnesses by order five, and open-output failure by order four, on this exact universe.

The main imported analytic result is [A55's signed growth filtration and linear positive compiler](general-growth-and-linear-positivity-agent55.md), especially its constructive V_g normal form, padded common-window form, bounded and linear nonnegative conversion. Its author-level status is retained; the present results are conditional on that analytic theorem, not an independent review of it. The new endpoint squeeze, replication argument, short bounded-context reduction and finite graph classification are below.

## 2. Endpoint differences and telescoping

Deleting an endpoint preserves the relative order and all internal adjacencies of any retained selected tuple. For an arbitrary anchored term, its count on p(w) is itself a sum of pattern counts on w: add the last letter to the tuple, require its right anchor, and require adjacency to the previous selected letter exactly if the original term was right-anchored. Preserve the old left anchor and all internal requirements; sum over all relative orders of the extra letter. There is a bijection of occurrences, also for the old doubly anchored one-block case. Thus R and, by iteration, M are finite signed expressions. If the original F has no right anchor, R simply keeps occurrences using the last letter, so is a right-anchored expression of the same length bound. If F is open, M keeps exactly occurrences using both endpoints, with both anchors imposed and no increase of length. This includes singleton words.

For any F with F(empty)=0, the elementary telescopes are

    F(w)=sum over nonempty prefixes u of w of R(u),
    R(w)=sum over nonempty suffixes v of w of M(v),
    F(w)=sum over all nonempty contiguous intervals v of w of M(v).

The last identity counts intervals by position, not distinct relative types. These establish necessity in Theorem 1; each positive no-right-anchor occurrence persists when the word is extended on the right, and each open occurrence contributes a nonnegative amount to M.

## 3. Prefix monotonicity forces linear increments

Suppose R≥0. By the signed growth theorem put F in V_2 (terms with at most two free consecutive blocks). Its padding lemma writes F as a sum G_W of a fixed coefficient table W over ordered disjoint free K-windows E1,E2, between the first and last K letters U,V, plus a signed V_1 remainder H=O(n) uniformly. If F is already V_1 the same statement holds with W=0. All table entries are bounded, since W depends on finitely many relative orders.

Take any sufficiently long w=U x V and any new letter a distinct from w. Append a and then a new K-letter suffix V' which copies the order of V and the comparisons of V with all letters of U,x. This is always possible by choosing the new values in sufficiently small disjoint real intervals about their old counterparts, avoiding all previously used letters. The words w and w a V' have the same left context and, relative to every free window wholly in x, the same right context. The summands of G_W using both windows wholly in x correspond exactly, with equal weights. All other summands in the enlarged word have at least one free window not wholly in x, hence O(1) possible starts for that window and O(n) for the other. The remainders H in both words are O(n). Consequently |F(w a V')−F(w)|≤C n with C uniform in w,a. Prefix monotonicity gives

    0 ≤ F(w a)−F(w) ≤ F(w a V')−F(w) ≤ C n.

Enlarge C to cover the finitely many small relative orders. Therefore R has uniform O(n) growth. In fact the same argument with g free windows gives O(n^(g−1)) increments for any g≥1, by the same padded V_g normal form and lower-degree remainder.

Apply A55's linear nonnegative compiler to R. It produces nonnegative terms *all having both anchors*: two fixed boundary blocks, possibly a single free middle block, plus exact short-word patterns. Its shortest-path construction produces integer weights if R is integer-valued, even for real input. A right-anchored occurrence in a prefix has exactly one such prefix, namely the prefix ending at its final selected letter. Thus summing R over prefixes simply drops the right anchor from each term, leaving its left anchor and adjacencies unchanged. The resulting finite nonnegative integral expression is F. This proves Theorem 1(a), including the claim that all terms can be left-anchored. Real coefficients use the real version of the same compiler.

For any signed input of length D in V_2 after the first growth reduction, the difference R has length ≤D+1 and remains V_2. The constructive V_2→V_1 reduction has length multiplier at most 5, followed by the linear compiler's bound 9 times its input. Hence the output bound is 45(D+1) for this V_2 input; for input already lacking a right anchor the difference has length ≤D and the bound is 45D. For arbitrary original length, prepend A55's finite growth-reduction factor. These coarse bounds are effective, not claimed optimal.

## 4. Nonnegative mixed differences force bounded growth

Assume M≥0. By the interval identity all interval contributions to F are nonnegative. M is a signed expression of growth O(n²). If it is unbounded, the signed growth theorem gives an actual highest free-block degree b∈{1,2}, and a constant c>0 and arbitrarily long words w such that M(w)≥c n^b (its stronger small-o assertion rules out intermediate sub-power growth). Pad its V_b representation as in the growth theorem:

    M(w)=G_W(w)+H(w), H=O(n^(b−1)),

where G_W is a fixed bounded table on K-letter boundary contexts U,V and b ordered disjoint free K-windows. Write w=U x V for these long words.

Choose t=floor(ε n), with a fixed sufficiently small ε>0. Form an enlarged word

    U_1 U_2 ... U_t x V_1 V_2 ... V_t

where every U_i,V_j copies the comparisons of the original corresponding context with x and with the other context, as well as its internal order. Choose all values distinct in disjoint tiny intervals around the original context values. For each of the t² intervals beginning at U_i and ending at V_j, its contexts are U_i,V_j. Every tuple of free windows entirely in x has the same value as in G_W(w), and every extra tuple has at least one window outside or crossing x. The number of starts for such a window is at most 2Kt+2K, and each of the other windows has at most n+2Kt starts. Thus the absolute error in G_W is at most

    ||W||∞ b (2Kt+2K)(n+2Kt)^(b−1).

The two H terms are uniformly O((n+2Kt)^(b−1)). Choose ε small enough (depending only on K,b,c and the table bound), then n large enough, to bound the combined error by c n^b/2. Every one of these t² intervals has M≥c n^b/2. Since all other intervals are nonnegative, the interval identity gives F on the enlarged word at least t² c n^b/2=Ω(n^(b+2)), contradicting its O(n²) bound. Hence M is uniformly bounded.

More generally if F has growth O(n^g) for integer g≥2 and M≥0, this argument shows M=O(n^(g−2)). For g=1 the same argument with a bounded nonzero context value shows that M must vanish for all sufficiently long words (if its bounded values are nonzero infinitely often, the finite-context normal form gives a fixed positive lower bound along an unbounded sequence). For g=0, any positive M on a fixed word would give arbitrarily many disjoint copies of a positive interval, so F=0.

Now the bounded nonnegative compiler in A55's theorem gives a finite nonnegative integral expression for M using both anchors, each term supported either on its two fixed contexts or an exact short word. Summing over all intervals removes both anchors: an occurrence's first and last selected positions specify its unique interval, and its internal requirements remain identical. This proves Theorem 1(b). It also explains why nonnegative global values alone are insufficient: one needs the local monotonicity/interval supermodularity premise, not just growth.

## 5. Short bounded-context reduction for open inputs

We sharpen the length bound for (b) when the input is open of length D≥3. By Section 2, M itself is a both-anchored signed expression of length ≤D. It is bounded by Section 4, so the signed growth theorem says it eventually depends solely on the relative order of the first and last K letters for some K. We show K can be reduced to D−1 and the long-word formula is valid from order 2D−2 onward, independently of the huge general reduction factor.

**Mixed deletion lemma.** Let G be any both-anchored signed expression of length ≤D. Choose D−1 pairwise nonadjacent, nonendpoint optional positions in a word of length >2D−1. Its alternating mixed difference over deleting/retaining those positions is zero. Indeed, for a selected tuple I of k≤D positions, endpoints are fixed and selected. Let U be its selected optional positions (which must be retained), B the optional positions inside required adjacency gaps (which must be deleted). Each feasible nonempty required gap contains exactly one optional position, whose two neighboring selected positions are fixed. If B is empty, the indicator depends on at most |U|≤k−2≤D−2 variables. If B is nonempty, |B|≤k−|U|−1, because the gaps correspond to consecutive pairs among the fixed selected positions. In order to depend on D−1 variables, equality forces k=D and every pair of consecutive fixed selected positions to be joined by a required adjacency gap containing exactly one optional position. Since the fixed selected positions include both word endpoints, these gaps span the entire word, allowing no selected optional U or other fixed position. Thus the word is exactly alternating fixed selected and optional deleted positions, of length 2D−1, contradiction. This also proves that the D−1 mixed difference vanishes at *all* word lengths for terms of length ≤D−1 or length D with at least one unrequired internal adjacency.

**Shrink.** Suppose for every sufficiently long word G is a function of its first/last K letters, with K≥D. Take a long word and position j=K (the last position of the left context). Insert D−2 optional letters in distinct gaps between the first K−1 original positions, which is possible because K−2≥D−2. They and j are pairwise nonadjacent and nonendpoints. If any inserted position is retained, j lies strictly outside the first K context and still far from the right context; deleting it leaves G unchanged by the long-word hypothesis (both lengths remain above its threshold). Apply the mixed deletion lemma to j and all inserted positions. Every difference involving deletion of j cancels except the choice where none of the insertions is retained. Hence deleting position K from any sufficiently long word leaves G unchanged. This means the long-word context table does not depend on its kth prefix letter: given two possible choices x,y relative to the fixed first K−1 and last K letters, form a long word with x,y immediately after the prefix; deleting x gives the context with y. Use distinct real values in the required open intervals. The same argument at the right boundary removes the kth suffix letter. Repeat until K=D−1. The original long-length threshold need not decrease during this argument.

Let A=2D−2. Define J(w) to equal this reduced context table when n≥A, zero otherwise. It is a both-anchored expression of length A with two consecutive blocks of length D−1 and an unrequired middle adjacency, with one coefficient per context order. Put H=G−J. H vanishes for all sufficiently long words, and has length ≤A. Its mixed difference on any A−1 separated nonendpoint optional positions is zero for all lengths: the G terms have length ≤D≤A−1, and all J terms have an unrequired gap; use the last assertion of the mixed deletion lemma with D replaced by A. For any w of length n≥A insert A−1 optional letters in distinct internal gaps. By downward induction from sufficiently large n, H vanishes on every larger retained subword, leaving only H(w) in this mixed difference. Hence H(w)=0 for all n≥A.

Apply this to G=M. Its reduced context table values are nonnegative integers (real nonnegative in the real case), since each context order is realized on arbitrarily long words. J is thus positive; for n<A add the exact fully contiguous doubly anchored word patterns with coefficients M(w)≥0. This gives a positive both-anchored expression of length ≤A, and unanchoring it gives the claimed positive open expression for F. For D=2 the both-anchored mixed difference on n≥3 depends only on the two endpoint values; select the first two adjacent positions and the final one, with both anchors, to encode its nonnegative table only for n≥3. Add exact singleton and pair values. This uses length≤3; the signed open length-two function counting all pairs except adjacent ones has nonnegative mixed difference, and requires positive length≥3 because a dashed pair also occurs on an adjacent pair. For D=1 the only open function is a multiple of length.

## 6. Exact graph classification of the signed open-three universe

Use the normalized 24-coordinate span keys (z in S_3 lexicographic order, T^g two additive 3×3 tables), as in the exact Q30 census. Normalize F(21)=1. Put d_i=[w_i>w_{i+1}], and let cat(a,b,d) be the number of the endpoints a,d below b. For n≥3 the exact span formula is

    F(w)=sum_i z(std(w_i,w_{i+1},w_{i+2}))
          − sum_{i=2}^{n−2} d_i
          + sum_{j≥i+3} T^[w_i>w_j](cat(w_i,w_{i+1},w_j),
                                          cat(w_i,w_{j−1},w_j)).

For n=2 it is d_1. Indices in this displayed formula are one-based. The interval difference M is exactly d_1 at n=2, z−d_1−d_2 at n=3, and the single T cell at the first and last endpoints (and their inner neighbors) at every n≥4. Every T cell is realizable already at n=4. Thus open positivity is equivalent to all 6 values z−d_1−d_2 and all 18 T entries being nonnegative, by the interval identity itself (and it gives the explicit length-four representation).

For the sharp minimum length, a nonnegative open length-three output cannot use fully dashed triples, which have cubic growth with a positive coefficient on some unbounded family of words (repeat each letter's order band in a contiguous block). Its contribution to M at n≥4 is an additive nonnegative decomposition T^g(i,j)=p_g+l_g(i)+r_g(j), from the dashed pair and the two one-dash families. At n=3 these contributions are exactly T^g(k,k) plus a nonnegative contiguous triple coefficient. Therefore length≤3 requires every entry T≥0 and c=z−d_1−d_2−Tdiag≥0. Conversely these suffice: choose p_g=0, l_g(i)=T^g(i,0)−min_i T^g(i,0), r_g(j)=min_i T^g(i,j); add contiguous triples with coefficients c and the adjacent descent for n=2 contributions. Additivity guarantees the decomposition. A positive length-two Mahonian expression in this normalization must be inversions (its mean fixes the dashed 21 coefficient to one, and F(12)=0,F(21)=1 fix the other coefficients).

For R, at n≥3 fix the last pair a,b. The earlier interior letters form a path of categories c∈{below,between,above} relative to a,b. A path edge from consecutive earlier letters x,y has cost T evaluated on x,y,a,b; its terminal charge for last interior letter x is h(c)=z(std(x,a,b))−[x>a]. This follows either from the span formula or the suffix sum of M. Every relative-order edge is realizable, and every finite path of these edges is realizable: append a distinct letter in the specified open category interval and on the specified side of the current letter when needed, avoiding finitely many used values. Start in any category. There are only three vertices, with both possible edge orientations included for equal-category pairs. The prefix increment is the path sum plus the terminal charge.

Run shortest paths with zero initial distance at every vertex, once for each orientation of the last pair. A negative cycle implies a negative increment by repetition; otherwise a shortest path can be simple, with ≤2 edges, and R≥0 iff d(c)+h(c)≥0 at every vertex. In the nonnegative case the path value telescopes as

    -d(start) + sum_edges [cost+d(source)−d(target)] + h(end)+d(end).

All charges are nonnegative integers. The start term is a left-anchored singleton with the right-anchored adjacent last pair; terminal term is the right-anchored contiguous last triple; edge term selects the two adjacent earlier letters and the right-anchored adjacent last pair (an unrequired gap between them). All have length≤4. Use the exact doubly anchored adjacent descent term for n=2. Summing over prefixes removes the right anchor and gives an explicit left/open-positive output of length≤4. Reverse-complement input gives the symmetric suffix criterion and output; it preserves normalization.

The [exact JS diagnostic](../sims/anchor_positivity_agent17.js) applies these finite tests to the frozen 91-key certificate list, reconstructs the reverse-complement key from its S_3/S_4 values, and independently checks the literal mixed differences and graph increments on every permutation through order seven. The exact results are:

| Output possibility (left/open, right/open, open) | Count |
|---|---:|
| yes, yes, yes | 29 |
| yes, no, no | 25 |
| no, yes, no | 25 |
| no, no, no | 12 |

For the 29 open-positive keys the minimum lengths 2,3,4 have counts 1,26,2. The two length-four keys are encoded as 899aba888888888999999999 and 899baa888888888999999999 in the Q30 certificate format. The former, for example, has T^0=0,T^1=1 and z=(0,1,1,2,3,2); the negative c at 321 excludes positive open length three, while M≥0 and the interval construction give length four. This also proves sharpness of Theorem 2 at D=3 for genuine Mahonian inputs (case 5 of the all-length classification).

Of the 37 prefix failures, 26 have a witness at order 3, 8 at 4 and 3 at 5; same suffix counts. Of the 62 open failures, 52 first fail at order 3 and 10 at 4. Exact checks: 537,992 mixed-difference/reverse-complement pairs, 638,496 positive graph increment evaluations, 171,448 open-positive evaluations. These finite checks support the key census, not the general theorems; finite graph realizability and shortest paths supply completeness.

## 7. Evidence, limitations and next use

[Lean core](../sims/AnchorPositivity17.lean), Lean 4.36.0-rc2 Std, kernel PASS seven named declarations with only standard axioms (append-reset squeeze, suffix and prefix telescopes, all-interval identity, mixed-nonnegative implication, reduced edge and path charges). The order-pattern occurrence bridge, bounded-context shrink, and growth/replication argument are analytic and not claimed kernel-formalized. The 91-key classification relies on A17's all-length classification and its source-family theorem; the 91 keys and positivity certificates themselves were independently verified for Q30 by A47+A5.

Source is Babson–Steingrimsson arXiv:2612.05763v1 Q31–33 (scope established in the dossier). The anchor restrictions addressed here are genuine stronger subquestions, not the full original questions, which allow anchors of both types. The results are author-level, independent review and comprehensive novelty assessment pending; no new original count. For any signed quadratic pattern function, these criteria separate the unresolved two-sided problem from all prefix-monotone, suffix-monotone, and interval-supermodular cases. In particular every finite signed Mahonian insertion-digit statistic with nonnegative conditional increments is positively representable; the preceding adjacent-orientation-fiber constructions also reduce to the already known inversion-plus-linear compiler whenever Mahonicity holds inside each fiber. A potential counterexample to Q31/Q32 must fail both endpoint monotonicities; the 12 known normalized length-three examples show that this necessary condition alone does not refute positivity with both anchors.
