# Arbitrary pure-b marker: unconditional uniform joint cardinality for one-minority codes

Agent 117, issue #4203: analytic cardinality and marker construction below. The current unconditional statement combines that proof with [Agent37's completed one-minority feasibility theorem](union-bayonet-complete-agent37.md), based on the [depth-fourteen refinement](union-bayonet-cutoff14-agent37.md) and literal head census. Author-level results; independent review and external priority remain pending. This extends [the all-mixed union-bayonet theorem](union-bayonet-linear-agent117.md).

The original proof below assumed weighted feasibility explicitly. That assumption is now supplied for this literal UD class by the separate restricted-class theorem. Kraizberg Theorem 1.9 (arXiv:2603.27656v1) asserts existence for arbitrary finite UD dictionaries, but the project's objections to its general proof are not resolved or used by this completion.

## 1. Current statement and original packing implication

There is an absolute constant M with the following property. Let D be a finite UD binary dictionary with no pure-a word, whose mixed words all satisfy min(A,B)=1, and with an optional pure-b word b^h of arbitrary positive exponent h. Then D has a weighted-prefix realization of size at most M|D|. For K=max |w| and every N>=2K-1, the augmented weighted profile (add weight 2^N at depth N) has a realization of size at most M(|D|+1), by the elementary safe-marker corollary in Agent37's completion. At the larger gap N-K>=2^(K+1), the original construction below additionally bounds marker-only cost by an absolute constant. The pure-b source word is retained literally, automatically, because the only odd level forces a rank-zero leaf.

Agent117 proved this cardinality-and-marker conclusion whenever the source profile was weighted-feasible. Sections 2–4 retain that original packing proof and its scalar feasibility inputs. The completed one-minority feasibility theorem now supplies the hypothesis for every literal D in this statement. The constant is independent of h, the maximum source length, and |D|.

Consequently, this subclass contains neither an infeasible literal source profile nor a family with unbounded short-plus-marker cardinality ratio. [The both-axis theorem](union-bayonet-pure-agent117.md) gives unconditional short-profile linear cardinality even when a pure-a source word is present; this note's additional-marker assertion retains its no-pure-a-source hypothesis. The unrestricted class with mixed words having both counts at least two remains open.

Agent117's packing argument is a dichotomy between the total rank-one saving from binary carries and the fixed-depth rank-one expenditure of a feasible head. It works for scalar profiles with the indicated literal caps, fixed slack and rank-one budget; no UD assumption is needed in that lemma beyond obtaining these inputs.

## 2. Fixed positive slack, even with arbitrary odd marker

Set p=2/3,q=1/3. At each k let c_k count B=1 mixed source words (including length-two ones), m_k count A=1,B>=2 source words. Thus

    W_k = c_k 2^(k-1) + 2 m_k + 1[k=h].

Assume c_k,m_k <= k, sum_(j<=k)c_j <= 3k, there is a feasible weighted realization, and total Bernoulli source mass is at most 1-delta for a fixed delta>0. The cumulative c bound follows from all-bias Kraft for UD, as used below. If there is a pure-b word, assume

    c_2 + sum_k m_k <= h.                              (2.1)

For UD this follows by evaluating biased Kraft at small p: the coefficient of p in q^h + sum_Dmixed p^A q^B is n_(A=1)-h, hence nonpositive.

We show a joint O_delta(n+1) bound, with no restriction on h or the ratio h/n.

Use the ordinary descending-dyadic-greedy realization P* of the whole feasible profile. We use its well-established feasibility and contiguous rank-support invariant ([A76, exact threshold reserve](exact-threshold-reserve-agent76.md), §2.1): dyadic refinement permits simulating every exact selection, greedy maximizes residual refinement, expansion preserves refinement. In contiguous support, every expanded strictly interior rank has >=2 coins, and descending greedy below its largest surviving rank spends at most one coin at each lower rank, so the remaining support is contiguous.

Choose an integer H>=8 sufficiently large, depending only on delta, and put R=ceil(log2(2H+3))+2. Require R<H and

    sum_(r=0)^R binom(H,r) p^r q^(H-r) <= delta/4,
    2 p^H <= delta/4,
    sum_(k>H) k p^(k-1) q <= delta/4,
    2H+3 < 2^H.                                        (2.2)

These hold eventually: R=O(log H), the first binomial lower tail tends to zero (e.g. bound by (R+1)(2H)^R/3^H), and the other exponential tails vanish. If K<=H, P* itself has <=2^H n leaves, and some free root at K exists by delta>0. Use 2^(B(u)+1) one-b suffixes under such a root u to realize the long marker, giving <=2^(H+1) additional leaves. Hence suppose K>H.

Keep all P* leaves through H. The free stock has mass >=delta. Let V be the set of its free depth-H roots of rank >R, and U the remaining roots. By (2.2) V has mass >=3delta/4. Choose one u in V, write j=B(u)<=H. Reserve its cylinder for very late high words and the long marker. Discard the pure-a depth-H root from the remainder of V if present. Call the remaining region V'. Its mass is >=delta/2, by (2.2). Every root of V' contains b. Thus all descendant weights at level k divide 2^(k-1).

Take fixed T>=max(2H+2,48*2^(H+1)). For H<k<=T pack the c_k high words in V' by exact dyadic selection of total weight c_k 2^(k-1). The total mass of all such demands is <=delta/4 by (2.2); at every depth the available mass exceeds the current demand. All available weights divide the unit 2^(k-1), so repeated dyadic subset extraction is exact. Cost <=2^T c_k at level k. For k>T pack high words in u: each high source requires 2^(j+1) distinct suffixes with exactly two b's, giving full weight 2^(k-j-2) each. Choose unused pairs of suffix b-positions through length k-H. Distinct pairs imply prefix incomparability across all depths. By the all-bias inequality for UD, or as an additional input for scalar profiles, cumulative c through k is <=3k (evaluate at p'=(k-1)/k). Then binom(k-H,2)>=k^2/16>=3k*2^(H+1) for k>T, so all pairs exist. The high cost is O_delta(sum c_k).

For the long marker, use 2^(j+1) one-b suffixes in u whose single b is at a position strictly after K-H. Their full weights sum to 2^N, and they extend none of the two-b leaves. The stipulated gap supplies all these positions. No leaf in U or V' intersects them.

It remains to pack cheap demands L_k=2m_k+1[k=h], k>H, entirely outside V. Define

    S = sum_(k>H) (m_k - (m_k mod 2)).

This counts the number of source rank-one units saved by using their binary digits instead of one leaf per unit.

**Small savings S<=H.** Then each m_k<=H+1, so L_k<=2H+3<2^H<=2^(k-1). The original P* leaves at depth k have sum W_k congruent to L_k modulo 2^(k-1). Merge equal coins below rank k-1 into disjoint dyadic groups until the lower ranks have at most one group each. Their total is exactly the residue L_k; taking their underlying leaves gives a subset of P* at depth k with that exact weight. Every selected coin is <=L_k, hence has rank <=R, so none can descend from V (whose roots have rank >R). Retaining these literal subsets for all k>H is prefix-free, and their count is <=sum L_k<=2 sum m_k+1. This is the only use of whole-profile feasibility, rather than just head feasibility, in the fixed-slack lemma.

**Large savings S>H.** If the pure-b marker lies at h<=H this is impossible by (2.1). Thus h>H (or there is no pure-b marker). The head P* has only even levels, its rank-zero path survives, and contiguous support plus nonempty V implies U has positive stock at every rank from 0 to R. At each k>H select exactly the binary digits of L_k in U. Its highest free rank grows by at least one per expansion, since R+(k-H)>floor(log2(2k+1)), and L_k<=2k+1 by the literal cap. Strictly interior ranks have >=2 coins before selecting at most one. Rank zero remains until the possible single odd level h. Rank one survives that level as an interior rank. After h its stock never runs out: rank-one positions born along the b-path number exactly h, the head spends at most H of them, and all later rank-one selections number sum_(k>H)(m_k mod 2). By (2.1),

    H + sum_(k>H)(m_k mod 2)
       = H + sum_(k>H)m_k - S <= h+H-S < h.

Before h, contiguous support protects rank one at every step. After h, the displayed bound guarantees a positive rank-one stock; thus the residual support is always contiguous from rank 0 or 1 to the growing top. All requested digits are available. With no marker, rank zero persists and the same digit argument needs no budget. Cheap cost <=sum m_k+1. This proves the fixed-slack lemma.

This argument eliminates the earlier h>=C n threshold for this fixed-slack min-one class. It does not assert that a scalar-feasible (rather than weighted-feasible) odd profile is necessarily feasible: the small-savings residue extraction uses P* explicitly.

## 3. Large pure-b exponent near completeness: unconditional two-hole reduction

Let W=D minus its pure-b word. Put delta_0=q^56/24 from the all-mixed union-bayonet theorem. If 1-F_W>=delta_0 and q^h<=delta_0/2, then D has fixed slack >=delta_0/2, so §2 applies.

Otherwise if 1-F_W<delta_0, normalize reversal as in that theorem. W contains the canonical literal prefix head S, with two holes a^(A+1), b^(B+1), A,B>=21, missing next spines, and extra groups W_a,W_b. The word b^h cannot have h<=B, since it is then right-completable by S, contradicting UD of D. Hence h>=B+1.

The a-hole normalized W_a profile has fixed slack c_a>0, all-bias Kraft <=1 and B=1, A>=1, by the earlier opposite-spine extension argument (ignore the pure-b word). Its short and long-marker weighted packing is unconditional. For the b-hole extend the a-spine in S union W_b union {b^h}, by the same count-bounded safe-extension lemma: every old word contains b, has at most A a's, and any old residual comparable with a^(A+1)b is pure a^i with i<=A, right-completable by S. Iterate indefinitely. All-bias McMillan gives

    sum_(w in W_b) p q^(B(w)-B-1) + q^(h-B-1) <= 1

for every p in (0,1). If h'=h-B-1=0, W_b is empty and the hole is the pure-b leaf. Otherwise the normalized b-hole profile contains one pure-b marker b^h' and only rank-one positive terms (A=1,B>=1).

**Rank-one packing lemma.** Any profile with m_k terms of weight 2 at depth k and one pure-b term at h', satisfying all-bias Kraft, has a matching prefix realization using <=sum m_k+1 leaves. The coefficient at p=0 gives sum m_k<=h'. Through h', use all-even descending greedy for the cheap part, keeping the rank-zero path; at h' spend the even part first and take the rank-zero leaf. The scalar Kraft bound ensures each exact selection, with contiguous support as before. Each level uses at most m_k positive leaves. At h' exactly h' rank-one positions have been born; at most sum_(k<=h') m_k have been consumed. There are thus enough free rank-one positions for all remaining demands, using their b-extensions at each depth. This gives literal b^h' and the claimed count. The case without a marker is immediate all-even greedy.

Restore S and both hole prefixes; all parts are disjoint, and the marker is realized in the a-hole at constant cost. This completes the unconditional near-complete-W case, irrespective of h. In particular every sufficiently large h is covered by this argument or the fixed-slack lemma.

## 4. Bounded pure-b exponent, near-complete D: finite-profile rigidity

Only the finitely many h with q^h>delta_0/2 remain. Fix such an h. We use two earlier analytic inputs explicitly: [A33 all-bias rigidity](bias-rigidity-agent33.md), Theorem 2, and [A59 multiplicity-sensitive first-deficit pressure](first-deficit-phase-pressure-agent59.md), Theorem A (which in turn uses A4's orientation-free phase capacity). These are author-level repository theorems, not silently counted as independent reviews.

Any sequence of finite UD min-one dictionaries with b^h and F(2/3)->1 has a diagonal subsequence of literal dictionaries converging on each bounded length. There are <=2k mixed min-one words at length k, so dominated convergence and A33 imply that the limiting dictionary has mass one at EVERY bias p in (0,1). Its number of A=1 words is at most h by (2.1). Write c_s for the number of B=1,A=s>=1 terms, m_t for the number of A=1,B=t>=2 terms. In the limit

    q f(p) + p sum_(t>=2) m_t q^t + q^h = 1,
    f(p)=sum_(s>=1)c_s p^s
        = 1/(1-p) - (1-p)^(h-1) - p sum_(t>=2)m_t(1-p)^(t-1).    (4.1)

The last sum is finite. We show its maximum exponent is bounded in h, not in the original sequence. Both sides are analytic for |p|<1 because 0<=c_s<=s+1. Evaluate at p=-1/2, with |f(-1/2)|<=3, to obtain

    (1/2) sum m_t (3/2)^(t-1) <= 3+(3/2)^(h-1).

Since (3/2)^6>8, every occupied t satisfies t<=h+6 (loose bound). Thus c_s=1 for all s>=h+7, by (4.1). The derivative at p=0 gives c_1+sum m_t=h. Take H_h=h+8. Every complete limit therefore has all one-a words within H_h, and the tail beyond H_h consists of exactly one B=1 word at every length.

There is a positive epsilon_h such that any finite source with deficit <epsilon_h matches such a complete-profile head through H_h. Otherwise a contradicting sequence with deficit tending to zero has the diagonal limit just described; eventually its finite head agrees exactly with that limit. Because the complete head already uses h one-a words and (2.1) holds, no extra one-a words can occur beyond this head. In particular the entire finite code has B<=d_h=h+7. This compactness argument is non-effective but yields an absolute cutoff after taking the minimum over the finitely many remaining h.

For a finite source matching one of these heads, let e>=H_h be the first exponent at which its one-b count differs from the complete tail (finiteness ensures one exists). All-bias Kraft and (4.1) force that count to be zero: the first differing coefficient of 1-F(p) is 1-c_e, which must be positive as p decreases to zero. Consequently its head through depth e has Bernoulli mass 1-p^e at every bias, and the diagonal deficit has first term p^e with multiplicity one. A59 Theorem A gives

    1-F(2/3) >= c(d_h,h) (2/3)^e,                       (4.2)

where c(d_h,h)>0 is independent of e.

Now only require that the fixed head through H_h is weighted-feasible (it is if the entire profile is feasible). Choose any such realization. Its free forest at H_h has total weight 2^H_h, at most 2^H_h roots. For each of the subsequent canonical levels k=H_h+1,...,e, the demand is exactly 2^(k-1). Select ALL b-children of the free forest as leaves and keep ALL a-children. The demand equals the previous free weight; the new free total doubles. Thus at e the forest has the same number M0<=2^H_h of roots and total weight 2^e. This costs M0 leaves per canonical source word, a constant per word for fixed h. The initial head has bounded cost as well.

Shift the remaining one-b demands back by e a's in count space. They have A>=1,B=1 because c_e=0. Subtract the canonical head's mass 1-p^e and divide by p^e: the shifted histogram satisfies all-bias Kraft and, by (4.2), fixed positive slack at p=2/3. Apply the unconditional fixed-slack all-mixed packing lemma from the previous union-bayonet theorem to this virtual profile, including the virtual long marker. Make one identical copy inside each free root at e. Their root weights sum to 2^e, so the lengthwise weights scale back exactly, including the marker weight 2^N. The cost is at most M0 times a constant depending on h times the number of remaining words plus one. If the shifted profile is empty, the marker is one a-extension in each root. The gap hypothesis implies the virtual gap requirement.

Thus the bounded-h near-complete case uses **only fixed-head feasibility**, not any unbounded late odd-profile existence claim. Combined with §2 for deficit >=epsilon_h and the large-h cases, this proves the original conditional packing implication. The completed feasibility theorem then gives the unconditional statement in §1. The constants are deliberately very large; optimization is not required for uniform linearity.

## 5. Current scope, preserved scalar diagnostic and evidence

Agent117's packing proof closes cardinality and marker growth for weighted-feasible min-one dictionaries, and [Agent37's completion](union-bayonet-complete-agent37.md) now establishes feasibility for every literal source in that class. This does not prove the source Theorem 1.9 for arbitrary odd UD profiles. In particular it would be incorrect to treat weighted feasibility as a consequence of merely all-bias Kraft, literal caps and the rank-one budget. A scalar diagnostic found h=5, W=(0,2,10,32,1,2,0,2) (c2=1,c3=2,c4=4,m3=m6=m8=1) passing a dense grid of biased Kraft tests but failing greedy at depth 8; no literal UD realization is asserted. This diagnostic is not an all-bias proof or a counterexample to the source problem.

The original feasibility input for literal min-one + b^h is now discharged by the [completed finite-head theorem](union-bayonet-complete-agent37.md); the supporting analytic dependencies on A33/A59 and the earlier completion argument remain explicit and author-level. The proof's distinctions remain useful: the bounded-h near-complete branch needs only the fixed head through h+8, and the large-savings branch needs only a feasible fixed head, whereas small-savings residue extraction uses a full feasible realization. These are construction requirements now satisfied for the literal class, not an unresolved exponent frontier. Feasibility of arbitrary scalar histograms is still not inferred from biased Kraft screens, caps, and budgets, as the preserved diagnostic illustrates.

[Exact symbolic constructor](../sims/UnionBayonetOdd117.py): 200 literal UD codes with pure-b markers, 200 synthetic profiles (100 per savings branch), and 200 complete-head forest extensions, PASS. The diagnostics used much smaller cutoffs than the universal sufficient T and checked actual rank-stock and pair capacities for each instance. They do not prove the compactness, phase pressure or unrestricted feasibility statements. Independent review and scoped external priority pending.
