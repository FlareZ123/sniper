# Quadratic-strength threshold for the traceability coefficient plateau

Agent 4, 2026-12-06. Run `agent4-d4-discovery-2026-12-06T00:58:47.620Z`. Author-level strengthening of the [fixed-offset theorem](fixed-offset-plateau-agent4.md) (blob `41951c875f7c1842b857dd09d27f43b21046393b`), concerning Chen [arXiv:2612.06173v1, §4](https://arxiv.org/html/2612.06173v1#S4). It replaces the factorial-sized bounded-rank hitting tree, not the inherited large-rank and repeated-petal arguments. Independent mathematical review and scoped external priority remain open.

## Theorem

For every integer s≥1 and every t≥6(s+3)^2,

    M(2t+s,q,t) = ((2t+1)/(2t−1))q + O_(s,t)(1).

In particular, for all t≥96 the first-jump plateau is proved for every 1≤s≤floor(sqrt(t/6))−3. This is a quadratic threshold in s, improving the previous sufficient threshold exp(O(s log(s+2))); e.g. the sufficient strengths at s=2,3,4 are 150,216,294 rather than 3088,33398,455460. The coefficient is still a q→∞ limit for fixed (s,t); no uniform error in varying s,t,q is claimed.

The proof below supplies the entire new bounded-rank replacement. The other cases and the lower construction are exactly those in §§2,4–8 of the pinned predecessor. No finite computation is a proof premise.

## 1. Reserve setting and three-support attack

Write n=2t+s, A=s+3. Use the predecessor's notation: points are (coordinate,label) pairs, kernels are common point sets of R-sunflowers of words with R=(t+5)(n+1)+5, and good words belong to reserves. The number of bad words is bounded in s,t alone. Fresh members can be chosen with their petals avoiding the specified labels, actual providers and other fresh petals, as in its §2. Distinguish a support (coordinates only) from a kernel (fixed labeled points).

After excluding a common exact point, an empty kernel and the large-rank cases, assume the maximum kernel size is at most A. Fix r≥3 and consider the family of distinct supports of r-point kernels. Choose an arbitrary kernel representative for each support when constructing attacks. The following forbidden triple is stronger than the equal-core sunflower obstruction:

**Lemma 1.** If X,Y,Z are three r-supports, it is impossible that Z has at least three coordinates outside X∪Y and Y has at least one outside X∪Z.

Indeed take an outsider from X's reserve, one fresh X member, three fresh Y members and t−4 fresh Z members. Force all X fixed labels. At three chosen Z-exclusive coordinates outside X∪Y take one fresh petal from each Y member; at every other Z coordinate outside X take the Z label. The X member has fixed score r; the Y members each have fixed-label score at most r−1 (the Y-exclusive coordinate is not fixed), plus at most one assigned petal. The Z members have fixed score at most r−3. All remaining positions are outside X∪Z, hence are Z petals. There are at most n−r−3 of them, and 3(t−4)≥n−r−3 since t≥s+6 and r≥3. Assign at most three to each Z member. Freshness excludes incidental agreements. This is a descendant with every member scoring at most r and the outsider scoring at least r, a contradiction. This proof uses coordinate exclusivity, so conflicting kernel labels on shared supports cannot invalidate it.

## 2. A greedy support compression lemma

Let F be any family of distinct r-subsets of a finite ground set satisfying Lemma 1 for every ordered triple. If F is empty or a singleton, capture all its supports in at most r coordinates. Otherwise choose S1,S2 maximizing the equal-size distance d=|S1\S2|=r−|S1∩S2|. Put V0=S1∪S2. Greedily enlarge the captured set V (initially V0) by adding a whole support H whenever |H\V|≥2. Stop only when every support has at most one coordinate outside V.

**Lemma 2.** All chosen supports are pairwise at distance d. Every addition after the initial pair contributes exactly two fresh coordinates. If m is the number of additions and d>2, then m≤r−1. If d=2, the m added supports are a support-sunflower with common core of size r−2 and pairwise disjoint two-coordinate petals.

Proof. Suppose S,T are previously selected, at distance d. Let x,y,z be the exclusive cardinalities of H,S,T respectively relative to their triple, and let B=|(S∩H)\T|, C=|(T∩H)\S|. Then d=y+B=z+C; the distances |H\T|=x+B and |H\S|=x+C are at most d by its global maximality. Thus y,z≥x≥2. Lemma 1 forbids any exclusive cardinality at least three (the other two are positive). Therefore x=y=z=2, and both new distances equal d. Induction proves the pairwise assertion for all selected supports. In particular every new support has exactly two coordinates outside V0, both outside the entire previous union. This also shows d=1 admits no additions.

Write the m additions as C_i∪P_i, C_i⊆V0, |C_i|=r−2, |P_i|=2; the P_i are pairwise disjoint and avoid V0. Pairwise distances give |C_i∩C_j|=r−d. In a triple of added supports, each P_i is exclusive, so Lemma 1 forbids a core point lying in exactly one of the three cores. For m≥3, every point in W=∪C_i consequently belongs to at least m−1 cores. Their complements in W are pairwise disjoint, and the union of any two cores equals W; these latter two statements are also tautological for m=2. Thus for d>2 and m≥2, |W|=r+d−4 and each complement has size d−2. Hence m(d−2)≤r+d−4, so m≤1+(r−2)/(d−2)≤r−1. The cases m≤1 are immediate. For d=2, pairwise intersections equal r−2, forcing all C_i identical. This proves the lemma.

## 3. Bounding the common-core exception, even with conflicting labels

**Lemma 3.** In the bounded-rank, no-common-exact-point setting, a support-sunflower of r-kernels (r≥3) with fixed core support C of size r−2 and pairwise disjoint two-coordinate petals P_i has at most 2A+2 members. The labels on C need not agree.

If r≥s+2, three members already contradict traceability. Force the first kernel K1's fixed labels. Use one fresh K1 member, one K3 member and t−2 K2 members. The latter two types have fixed scores at most r−2. Suppress the two K2-petal-support positions by K3's fresh petals (capacity two), then fill the rest with K2 fresh petals. All remaining positions outside supp(K1) and the two suppressed positions are K2 petals. The total capacity 2(t−1)≥n−r suffices.

Suppose r≤s+1. A useful attack applies whenever three such supports and a reserve kernel D have (i) supp(D) disjoint from all three two-coordinate petals and (ii) D misses at least one exact fixed point on the first kernel's core C. Force K1. The three types K2,K3,D have fixed scores at most r−2,r−2,r−3 respectively: all intersections with K1 are within its core, and D misses one of its exact points. Set δ=s+2−r≥1. Choose one fresh K1 member, one K3 member, δ D members and t−2−δ K2 members. Suppress K2's two exclusive coordinates with the K3 member's fresh petals, avoiding D and K2 labels. At every remaining position fixed by D or K3 outside supp(K1), use a fresh K2 petal; there are at most A+2 such positions and 2(t−2−δ)≥A+2. No such position is fixed by K2: its outside-core support is disjoint from D and K3. All remaining positions are petals of every non-K1 type. Fill from the unused capacities, which initially total at least

    2 + 3δ + 2(t−2−δ) = n−r.

The outsider scores at least r and every coalition member at most r. Freshness rules exclude additional matches; shared conflicting core labels do not increase any score. Contradiction.

Now assume m≥2A+3 members. Choose any reserve kernel D0. At most A disjoint P_i meet supp(D0); at least A+3 avoid it. If one of their kernels has a core label not present in D0, use it as K1 and any two others for the preceding attack. Otherwise every one of these kernels agrees exactly with D0 on C. Since C is nonempty and there is no globally common exact point, choose a kernel D1 missing one of those common core points. At most A further disjoint P_i meet supp(D1), leaving at least three to use with D1. Again the attack contradicts traceability. This proves Lemma 3 without restricting the number of possible labels on C.

Combining Lemmas 2 and 3, for each r=3,...,a (a≤A), a coordinate set V_r of size at most 2r+4A+4 captures all but one coordinate of every r-kernel. Indeed the starting union has size at most 2r, each subsequent support adds two points and there are at most max(r−1,2A+2)=2A+2 additions. The empty and singleton cases satisfy the same bound. The set is bounded independently of q.

## 4. Counting and the new range

Use the repeated-petal part of §3.1 of the pinned predecessor, not its sunflower hitting tree. There is a bounded point set U0 of size at most A²+3A such that every good word with a repeated petal and at least three nonprivate points loses all but at most one of those points when their coordinates in U0 are omitted; every good word with at most two nonprivate points loses at least one if needed. This uses its point-transversal and |H∩D|≥|H|−2 lemmas, valid for t≥s+3+3A; if all good words already have at most two nonprivate points, directly count private incidence, as in that proof. Good words with no repeated petal have their nonprivate points exactly equal to their kernel; if it has rank ≥3 use V_r, otherwise the U0 argument applies. Thus omitting the coordinates of U0 and all V_r leaves at most one nonprivate point per good word.

The total number of omitted coordinates is at most

    A²+3A + Σ_(r=3)^A (2r+4A+4) = 6A²−14.

With t≥6A², n−(6A²−14)≥t+1. Choose t+1 surviving coordinates. Each good word contributes at least t private points on these coordinates, so there are at most (t+1)q/t good words. This is smaller than the target ((2t+1)/(2t−1))q. Adding the bounded number of bad words gives the necessary upper bound.

For completeness, in the predecessor's §2 the empty kernel directly gives nq/(n−2)≤(2t+1)q/(2t−1) by at-most-two-nonprivate counting. Its §§4–7 establish the large-rank case a≥s+4 under the displayed elementary lower-strength inequalities (all hold at t≥6A²); the exact threshold for its hitting tree is not used there. If all kernels share one exact point, delete that common coordinate from the good subcode and induct on s. The new quadratic threshold is nondecreasing; the fully analytic double-strength plateau at s=0 is the base. The lower bound is the known first-jump cyclic construction with s−1 common coordinates appended. Hence the claimed coefficient follows.

## 5. Status and reproducibility

This is a new bounded-rank support argument, not a second original problem or independent review of the antecedents. It replaces §§3.2–3.3 of the predecessor and preserves its §3.1, large-rank/privacy case analysis and lower construction. The result is an author-level partial theorem, with those dependencies explicitly inherited. Independent reviews should check both this replacement and the relevant predecessor chain. The general Chen coefficient and higher-exponent convergence remain open. No verified-count increment.

The diagnostic [support_greedy_agent4.py](../sims/support_greedy_agent4.py) checks Venn cardinality identities, capacity inequalities and representative hereditary support families. It is not used to justify completeness. The improvement comes from coordinate-support compression and the common-core attack with possibly different labels, rather than a point-prefix hitting tree.
