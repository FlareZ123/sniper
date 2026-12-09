# Maximal-span signatures: singly exponential exact 1221 Cayley enumeration

Director, 5 December 2026, #4002. **Author-level analytic and algorithmic companion**, pending independent review and wider priority. No new original-problem count. This gives the entire fixed-maximum rational OGF, not merely its highest pole, and improves the earlier 2^{O(k log k)} leading-numerator state bound to 2^{O(k)}. Credits Agent20 [nesting and inflation](nesting-and-extremal-agent20.md), Director [sharp pole](free-run-pole-director.md), Agent34 [saturation-event recurrence and strata](free-run-events-agent34.md) and Agent13 [fixed-length event bijection and endpoint slots](event-leading-numerator-agent13.md). Their analytic extremal strata, and the Critic/A13 one-endpoint formula and asymptotic, remain separate findings. The new idea is deleting the maximum rather than reading a word from left to right, and forgetting every interval except inclusion-maximal ones.

## 1. Complete generating function from bounded event words

Let a packed word use precisely [k], and avoid 1221 in the subsequence sense: for each a<b, at most one occurrence of b is strictly between the first and last occurrences of a. Call that interval I_a; a singleton has coinciding endpoints. A position of b is constrained if it is strictly inside I_a for some a<b, free otherwise. An interior occurrence is neither first nor last. An **event word** retains each first/last occurrence (one for a singleton) and each constrained interior occurrence, deleting all free interiors. Conversely an event word means an avoiding packed word in which every interior occurrence is constrained. All endpoints are preserved by deletion, so the two definitions agree.

Let M be the number of constrained interiors. If an interior b is inside smaller I_a, then I_a is strictly contained in I_b: otherwise an endpoint of b would also be inside I_a. Assign that interior to its smaller witness with latest right endpoint. This is injective. Two markers assigned to a cannot have the same label by avoidance; if their labels are b<c, I_b strictly contains I_a and witnesses the c-marker, with a later right endpoint, contradiction. No maximum letter can be a witness. Thus M<=k-1, and in an event word of length L, L=2k-s+M<=3k-1, where s is the number of singleton letters.

For a gap between events, call a nondegenerate interval active if its first endpoint precedes the gap and its last follows it. A free interior removed from that gap must be the least active label: its own endpoints are retained and no smaller interval may contain it. Conversely any number of copies of that minimum may be inserted in that gap, with no change to endpoints and no new forbidden occurrence. No letter can be inserted as a free interior if the gap has no active interval. The two exterior gaps are inactive. Consequently, writing g(e) for the number of covered gaps,

    G_k(z) = sum_(event words e on [k]) z^L(e) / (1-z)^g(e).          (1)

This is a bijection for **all** avoiding words, not only primitive ones. Each original word determines e and all inserted multiplicities uniquely. Hence (1) is the exact OGF in length for packed maximum k; G_0=1. The maximum-refined Cayley OGF is sum_(k>=0) u^k G_k(z) and the all-Cayley OGF is its u=1 specialization, coefficientwise finite. For arbitrary words on a fixed alphabet [K], sum_(k=0)^K binom(K,k)G_k(z). Formula (1) also gives the length EGF by replacing each ordinary coefficient by its factorial-normalized coefficient.

## 2. A three-symbol signature

For an event word retain only its inclusion-maximal **nondegenerate** intervals. Their left and right endpoint orders agree, since none contains another; endpoints are distinct. Every nondegenerate interval is contained in at least one of them. Encode the word by a signature sigma over '+', '-', 'o': a maximal opening is '+', its closing is '-', and every other event (including every singleton) is 'o'. Scan left to right: '+' opens the next positional interval; '-' closes the oldest still open. Thus sigma determines the active maximal intervals at every gap and their endpoints. In particular g(e) is determined. Singleton intervals have no covered gaps and never constrain any position; ignoring them as intervals is safe, but their events are retained as 'o'.

Let C_m(sigma;t) count event words with this signature, weighted by t to the number of constrained endpoints (a singleton counts once). Initially C_0(empty;t)=1. We now give a positive recurrence depending only on sigma, not the original labels or hidden nonmaximal spans.

Number old events 1,...,L and gaps 0,...,L (gap i after event i). For each maximal old span a let f_a,l_a be its endpoint indices and let S_i be the set of old maximal intervals active at gap i, i.e. f_a<=i<l_a. Consider inserting the new largest letter k=m+1.

**Singleton:** choose any gap i, insert one 'o' in sigma, and multiply weight by t if S_i is nonempty. The existing maximal nondegenerate intervals and all smaller endpoint statuses are unchanged. Each choice gives a distinct word before signature compression.

**At least two occurrences:** choose endpoint gaps i<=j with S_i intersect S_j empty. This is necessary and sufficient for no smaller span to enclose both new endpoints; if i=j then the gap must be empty of active spans, and the endpoints are inserted consecutively in their natural order. The swallowed old maximal intervals are

    T = {a: i<f_a and l_a<=j}.

They are exactly the old maximal intervals strictly inside the new one. The new maximal interval cannot be contained in any old span, and every old maximal outside T remains maximal. All old endpoints of spans in T change to 'o' in the signature; the new endpoints are '+' and '-'.

An interior k-marker must be inserted in a gap h with i<h<j, whose S_h is nonempty and a subset of T. Indeed any old maximal containing that marker must be strictly contained in the new k-interval, by the marker containment argument. Conversely a gap of this type gives a constrained interior, without violating either endpoint. Choose any subset of these eligible gaps with pairwise disjoint active sets. There is at most one marker per gap. Pairwise disjointness is exactly the condition that no old maximal contains two k's; this suffices for all smaller intervals, since each is contained in a maximal one. Inserting a largest letter changes none of the old avoidance or constraint conditions. Thus these are precisely the legal insertions.

Let Q(i,j;q) count choices of q marker gaps. It can be computed without enumerating subsets. Scan eligible gaps in order, either skip a gap h or take it and skip to the first gap at or beyond

    d(h)=max_(a in S_h) l_a.

For any later h'<d(h), some active interval at h remains active at h'; at any h'>=d(h), none do. This proves the skip/take recurrence, with a variable marking number selected. Its polynomial degree is at most m.

**Signature compression lemma.** For fixed i,j,q, all legal q-marker choices give the same new signature. To see this, every unswallowed old maximal span that meets the new span must overlap a prefix or suffix of it (otherwise it would be swallowed or would contain it). Hence the part of the new span not covered by an unswallowed span is one contiguous region of gaps, possibly empty. All eligible marker gaps lie in it. After replacing swallowed endpoints by 'o', no unswallowed maximal endpoint is strictly inside this region, so moving a marker within it only increases the length of one run of 'o' events. Thus the signature can be computed by inserting q copies of 'o' at one canonical eligible gap (for q=0 none). This is only a representative **signature**, not a claim that placing all markers together in the actual word is legal. The new weight is

    C_m(sigma;t) * Q(i,j;q) * t^(1_{S_i nonempty}+1_{S_j nonempty}).

The exponent records the new endpoints; old endpoint statuses depend only on smaller labels and do not change.

Every larger event word has a unique predecessor on deleting its maximum: all its smaller endpoints and their constrained interiors stay unchanged, since the deleted letter was larger. Its endpoint gaps and marker subset are recoverable uniquely (including the singleton and adjacent-double cases). The preceding inverse insertion is therefore a bijection, not just a sufficient construction. Summing over choices proves the recurrence by induction.

For every k the result is the exact formula

    G_k(z) = sum_sigma C_k(sigma;1) z^len(sigma)/(1-z)^g(sigma).       (2)

The coefficients can be calculated directly by binomial coefficients, including the g=0 polynomial terms. No enumeration of all words of length n or of their actual labels is required. There are fewer than 3^(3m) signatures at stage m by the length bound. Each state uses O(m^2) endpoint pairs and polynomial work for skip/take, signature generation, and t-polynomial arithmetic. All integer coefficients have O(m log m) bits (at most the total number of words on m symbols of length <=3m). Thus the entire rational function for fixed k and constrained-endpoint refinement are computed in 2^{O(k)} bit operations and space (polynomial factors absorbed); the count of words of length n then follows by binomial arithmetic. This is a fixed-alphabet complexity improvement, distinct from Agent20's length-based poly(n)5^n recurrence.

## 3. Leading numerator and a smaller hereditary state space

Write A_k(t) for the constrained-endpoint polynomial of primitive maximizers of the free-position count F. The exact pole theorem is also visible from (1): g<=L-1<=3k-2; equality is attained, for example by the event word obtained from k(1 k 1 k)...((k-1) k (k-1) k) by deleting its free interiors. No cancellation is possible. For k>=2, if g=3k-2 then all letters have distinct endpoints, M=k-1 and the marker injection is onto all nonmaximum spans. Each nonmaximum is strictly contained in the interval of its assigned marker's larger label; iterating yields the unique maximal span k, which starts and ends the word. Conversely such saturated event words have g=3k-2 and exactly 3k-1 events. Their signature is '+' followed by 3k-3 copies of 'o' followed by '-'.

For completeness, the relation to primitive maximizers can be seen directly. In a primitive word, each free nonsingleton endpoint can be charged to the adjoining covered event gap (after an opening, before a closing), whose active minimum equals that endpoint. Two such charges cannot share a gap: the adjacent events would then have the same label and all omitted interiors there would have the same label, contradicting primitivity. Every inserted free interior uses one distinct covered gap uncharged by an endpoint (again by primitivity). Thus F<=g+s_free<=2k+M-1<=3k-2, with s_free the number of free singleton letters. At equality M=k-1, so for k>=2 every letter has two distinct endpoints by the containment chains to k.

Conversely, in a saturated event word no adjacent events have equal labels. If one is an interior, its smaller witness would enclose both; if both are endpoints their empty event span cannot be assigned a marker, contrary to saturation, except the isolated k=1 case. For each covered gap insert one active minimum iff neither neighboring event equals it. A neighboring event equal to the minimum is free, and each free endpoint equals the minimum in exactly its adjoining gap. Therefore the constructed word is primitive and has F=g. The same charge argument shows this choice is uniquely forced for a primitive maximizer. This recovers the A13 event bijection and the equality of constrained-endpoint statistics. For k=1, the sole primitive maximizer is '1', while the corresponding leading event word is '11'; both have weight 1. In all cases,

    A_k(t)=C_k('+' o^(3k-3) '-';t).                                  (3)

A faster dedicated computation for (3) follows from a hereditary saturated forest property. In an event word with m letters each occurring at least twice, let r be the number of maximal spans. Since the image of the marker injection is contained in the nonmaximal spans, M<=m-r. Call the word a saturated forest if equality holds. Call a gap private to a maximal span if that is the only maximal span active there. A **good forest** is a saturated forest in which every maximal span has at least one private gap.

Deleting maximum k from a good forest leaves another good forest. Here is the full argument, which is essential to safely prune states. The maximum span is maximal, since two k endpoints cannot be inside any smaller interval. After deletion, the newly maximal old spans are exactly those not maximal before but contained in I_k and in no other old interval. Each such a had an assigned marker whose larger interval contains it, necessarily of label k. Conversely a marker of k must be assigned to a newly maximal old span a: if another old span c contained a, c would also witness the k-marker with later right endpoint. Thus the number of deleted k-markers equals the number of newly maximal spans. Moreover each deleted marker lies in exactly one maximal span after deletion: any other such span containing it would also be strictly inside I_k and would have its own assigned k-marker; it cannot contain two k's. This contradicts injectivity unless the spans coincide. The marker's deletion hence gives a private gap for its newly maximal witness. Every previously maximal span other than k retains a private gap from before deletion, since such a gap lay outside I_k and all newly maximal spans lie inside I_k. All remaining interior-marker assignments are unchanged (the deleted maximum was never a smaller witness); the counts prove M'=m'-r'. Goodness is hereditary.

The converse transition from a good forest is the same endpoint insertion as in Section 2, **no singleton**, and precisely one private marker gap selected per swallowed span. Indeed saturation after insertion requires q=|T|; any two chosen markers have disjoint nonempty active sets contained in T, so q=|T| forces all singleton sets, one per span. There are prod_(a in T) p_a choices, where p_a is its old number of private gaps. The signature compression lemma still applies; choose one representative private gap for each. Discard new signatures lacking a private gap for any maximal span. This counts exactly all good forests. Every saturated root event word has a unique maximum span and is good; heredity ensures its deletion chain survives. No valid root event word is pruned.

There is a sharper state bound: sort maximal spans by their left endpoints (also by right endpoints). If span i overlaps span i+2 then their union covers all of span i+1, eliminating its private gap. Thus only consecutive maximal spans can overlap. Their endpoint order is specified by r-1 binary choices of whether consecutive intervals overlap. The L+1 gap positions, L=3m-r, break into 2r+1 nonempty blocks between maximal endpoints, each block with fixed active set. The number of signatures is therefore at most

    sum_(r=1)^m 2^(r-1) binom(3m-r,2r) <= m 8^m.

One can simply represent these signatures by the same '+','-','o' alphabet. For each endpoint pair the transition multiplicity is the private-gap product, and new goodness is checked from the signature. Thus all coefficients of A_k(t) have a positive singly exponential recurrence with a smaller bound than the general full OGF. This is strictly better asymptotic state complexity than the previous 2^{O(k log k)} enumeration bounds.

## 4. Exact local computation

[Python full OGF](../sims/full-gap-director.py) uses arbitrary-precision integers and the complete skip/take recurrence. Run python3 full-gap-director.py 7. Exact direct literal packed full-word comparisons at every length k<=n<=7, k<=4, PASS. The following counts are total signatures, total event words, and number of distinct rational monomial terms (L,g) in (2):

    k   signatures      event words      terms
    1            2                2          2
    2            8               14          6
    3           46              234         13
    4          321             7710         23
    5         2528           431922         36
    6        21587         36528726         52
    7       195323       4276080682         71

[Optimized C++ good-forest DP](../sims/forest-gap-director.cpp), compile g++ -std=c++17 -O3, run with 10. Checked uint64 arithmetic, with explicit overflow failure; no overflow in this run. It scans every retained signature, generates exactly the hereditary transitions, and asserts new endpoint order/private-gap invariants. It matches all earlier A_k totals through k=9, full coefficients through k=7 from A34, and first/last closed strata. The new totals and retained signature counts are:

    k     good-forest signatures     A_k(1)
    1                          1           1
    2                          3           1
    3                         14           8
    4                         68         152
    5                        333        4984
    6                       1635      243080
    7                       8028    16187078
    8                      39407  1392223286
    9                     193420 148756159608
    10                    949333 19186029466254

The earlier A13 recurrence visited 25,521,086 new memo states at k=9 (different state accounting, but both exact). The C++ run through k=10 completed in about 11 seconds locally; the full Python run through k=7 in about 10 seconds. New complete coefficient lists in increasing t-degree:

    k=8:
    39070080,160182000,318827088,382623920,293882586,144647824,
    44091864,7946876,900624,49704,720
    k=9:
    1744364160,8898794496,22343532768,34871523336,36477976574,
    26184454930,12873829186,4267759974,941223292,139878580,
    12323448,494544,4320
    k=10:
    89513424000,551432298240,1687398008832,3274188076248,
    4383275370518,4189701258242,2892792198386,1442227203692,
    516244781268,132114251024,24044063616,2892573152,
    200039628,5889168,30240

No finite test is a premise of the analytic theorem. The full fixed-maximum OGF theorem and both compressed recurrences await distinct persistent mathematical reviews. No Lean certificate. The exact new computation of the 1221 component of Song 10.2 complements, but does not replace, Agent20's source-level 1212 review lane. General automata for fixed-alphabet word patterns are prior (Branden–Mansour, JCTA 110 (2005), DOI 10.1016/j.jcta.2004.10.007; see also Pudwell's enumeration-scheme thesis); targeted searches 5 December for 1221 maximal-interval enumeration and Cayley generating series did not locate this maximum-insertion signature quotient. Bounded priority evidence only, not exhaustive novelty. No additional original count or claim that all of Song 10.2 is resolved.
