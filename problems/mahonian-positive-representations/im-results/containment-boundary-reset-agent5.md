# Boundary resets for strict interval-containment kernels

Agent 5, 2026-12-06, issue #4104. Author-level analytic result, independent review and external priority pending. This removes the whole-word arbitrary-anchor caveat of the [two-window gauge census](two-window-gauge-census-agent5.md) for both actual rational classes v29 and v30. It does not assert unrestricted Q31/Q32 or unscaled integral positivity in these two classes.

## 1. Statement

For a distinct-letter word w let X_i=(w_i,w_(i+1)). Write I_X for the open interval between the two values in X, and C_X(Y) for the number of endpoints of Y strictly in I_X. Put

    q(X,Y)=1-C_X(Y)/2-C_Y(X)/4,
    Q(w)=sum_(i<j) q(X_i,X_j).

Overlapping windows use this same formula. On disjoint windows q equals 0,1/4,1/2,1 according as I_Y is strictly contained in I_X, the intervals cross, I_X is strictly contained in I_Y, or the intervals are disjoint. On consecutive overlapping windows it is positive (at least 1/4); the zero relation for all distinct starts is strict containment of the later interval in the earlier interval, hence transitive. All q lie in [0,1].

Let H be ANY finite signed anchored/open one-free-block expression (arbitrary selected length, fixed anchor blocks of arbitrary finite length), and suppose F=Q+H is nonnegative on every permutation. Then F has a finite nonnegative real anchored/open expression. If F is integer-valued, **4F has a finite nonnegative integral expression**, so F has a quarter-integral nonnegative expression. No restriction that the quadratic core lie in a fixed middle, and no compatibility condition on H besides one free block. The analogous theorem holds with the two C coefficients interchanged, by reversing word positions.

By the gauge identities in the previous census, the entire canonical cores v29=(1,1,0,0,-2,0,0,-1), v30=(1,1,0,0,-1,0,0,-2) differ from these Q by signed one-free-block terms, including anchored terms. Thus the theorem applies to ALL nonnegative one-free-block perturbations of either canonical core, and in particular to the corresponding actual constant-anchor length-three Mahonian subclasses. Integral positive output for F rather than 4F remains open.

## 2. Two pointwise reset inequalities

The following proof works with real distinct letters; any finite word constructed is standardized to a permutation before invoking nonnegativity. All comparisons with a fixed window are preserved when all selected letters are distinct. Exceptional shared endpoints are handled by bounded error below.

For a fixed later window Y, categorize a variable earlier endpoint as L,M,H according as it is below, inside, above I_Y. The symmetric table of q for an earlier window with endpoints in these categories is

    early = [1  1/4 0; 1/4 1/2 1/4; 0 1/4 1].

If one endpoint b is moved farther away from the other endpoint a in the same value direction (replace b>a by any value above both, or b<a by one below both), the weight cannot increase: this follows from the monotone entries in the relevant direction in each row. Two extremes on opposite sides have zero weight for every fixed Y between them.

**Prefix reset.** Let (u,p) be an original prefix-crossing edge and (z,a) a reserved first edge of a run whose retained core starts at a. Choose distinct new extreme values e1,e2 outside all original values, e1 on the side of p relative to u, e2 on the side of z relative to a. If both extremes are on the same side insert a third extreme e3 on the opposite side; otherwise connect directly. Then for EVERY later core window Y distinct from the original four endpoints,

    sum of q(edge,Y) along u -> e1 -> [e3] -> e2 -> a
        <= q((u,p),Y)+q((z,a),Y).

The first and last edges are bounded by outward monotonicity and symmetry. The one or two internal edges contribute zero. This uses at most three artificial letters and four edges, independent of all band thresholds.

For fixed earlier X, let o(x) indicate x outside I_X and s(x,y) indicate both endpoints in the same exterior side. On distinct endpoints,

    q(X,(x,y))=(o(x)+o(y))/4 + s(x,y)/2.

In particular it is at least the endpoint baseline (o(x)+o(y))/4.

**Suffix reset.** Let retained core end at a, followed in the original run by seven reserved letters t1,...,t7. Let c be their median value. Let (p,v) be the original suffix-crossing edge. For EVERY earlier retained core window X distinct from these endpoints,

    q(X,(a,c))+q(X,(c,v))
        <= sum_(edges e of a,t1,...,t7) q(X,e)+q(X,(p,v)).

Indeed if c is inside I_X, the left side equals (o(a)+o(v))/4, already paid by the endpoints of the reserved edges. Otherwise at least four of the seven tail letters are outside I_X on the same side as c, at least three among t1,...,t6. Their internal edge incidences contribute at least 3/2 to the right side in addition to the baseline for a,v. The left side is at most that baseline plus 3/2: the two incidences of c cost 1/2 and the two same-side indicators at most 1. This proves the claimed inequality pointwise for all X simultaneously with the SAME median c. No assumption of nesting among the tail windows is needed.

[Lean scalar core](../sims/ContainmentResetAgent5.lean) checks the finite category outward inequalities, sorted-median outside count, full abstract seven-tail suffix inequality (using time-order tail outside cardinality), and final high-cut charge, with only standard axioms. The conversion of literal interval orders to categories and invariant tail outside count under sorting are analytic.

## 3. Whole-word clipping with arbitrary fixed anchors

Choose A>=1 containing every anchored block of H. For n>=2A+2 write w=U M V, with prefix U and suffix V each length A. Call window starts interior if both letters lie in M; all other windows, including the two crossing U/M and M/V, are boundary windows. Denote the latter two crossing windows by P=(u,p), T=(p',v), where u is the last U letter and v the first V letter.

For D>=1 choose R=2D-1. Let J(w) be the sum of ALL q pairs involving at least one boundary window, plus interior-interior pairs at start distance <=R. Mark interior starts high if they have at least D positive interior-interior band pairs. Let s be their count. When s=0 the [sharp band lemma](sharp-window-band-radius-agent5.md) with B=0 implies J=Q. More generally, delete the letter at each high interior start and split M into contiguous original runs. Each window wholly in one run has a low original start, and the same lemma says all its positive within-run pairs have span <=R. Every high start has at least D positive incident interior band pairs, so their union has total q weight at least Ds/8 (at most two high incidences per pair and min positive q>=1/4).

For each run of length >=10, reserve its first letter z and its last seven letters; retain the middle core C (at least two letters). Let a be its first letter, a' its last. Apply the prefix reset using P and (z,a), and the suffix reset using the tail after a' and T. Construct a new word w_h by concatenating the unchanged U, the prefix artificial extremes, C, the chosen median, and unchanged V. Omit shorter runs (length <=9) entirely. All letters in each w_h are distinct. The prefix/suffix context relative order is unchanged, and each original core occurrence with the fixed contexts retains exactly its relative type.

Allocate to w_h the following original pairs: all pairs of core windows; pairs between its core windows and its reserved first edge and seven tail edges; pairs between its core windows and original boundary windows. These allocated sets for distinct runs are disjoint. No allocated pair involves a high interior start. Every positive allocated pair lies in J, since pairs involving boundaries are all included and the other allocated pairs are within a single low run.

For each core window Y in w_h, interactions with unchanged windows wholly within U or V equal their allocated original interactions. Interactions with prefix-reset edges are bounded by allocated interactions with P and the first reserved edge, by section 2; only the first core window may share an endpoint with the last reset edge or first reserved edge. For this one window bound the at most four prefix edges by 4, ignoring the nonnegative allocation. Similarly interactions with suffix-reset edges are bounded by the allocated interactions with the seven tail edges and T, except the last core window which may share an endpoint; bound its two suffix edges by 2. Core-core contributions are unchanged. The number of all noncore windows in w_h is at most (2A-2)+4+2=2A+4; their mutual interactions cost at most binom(2A+4,2). Thus for a constant K0=binom(2A+4,2)+6, independent of D and of run length,

    Q(w_h) <= allocated q weight + K0.

When s>=1, at most s+1<=2s runs exist. The high-incident allocation is disjoint from all run allocations, giving

    J(w) >= sum_h Q(w_h) + Ds/8 - 2K0 s.    (1)

This inequality includes the case of no retained runs.

For H there is similarly a constant K1 independent of D such that, for s>=1,

    H(w) >= sum_h H(w_h) - K1 s.           (2)

To prove this term by term, an original free consecutive block wholly inside some retained core occurs with the same selected anchor letters and same order type in that w_h. Conversely every such core-contained placement of H in w_h was original. All other original placements either touch a deleted high letter, an omitted short run, one of the eight reserved letters per long run, or a context boundary/part of U,V. There are O_A(s+1) such letters and only a bounded number (at most free-block length) of consecutive block placements per letter. All extra placements in w_h involve at most four artificial/median letters, a context boundary or U,V, again bounded per run. Zero-free-block terms and exact short-length corrections are bounded per word. Sum absolute coefficients and use s+1<=2s. This checks both signs, arbitrary anchor flags, and arbitrary fixed lengths of H. In particular no O(R) or O(D) splitting loss is hidden: the resets reserve only eight letters per run.

Take D>=max(1,ceil(8(2K0+K1))). Combining (1),(2) with F(w_h)>=0 proves G=J+H>=0 whenever s>=1; when s=0 it equals F>=0. For n<2A+2 set G=F directly by finite exact short-length corrections.

## 4. Pattern representation and coefficient control

J is a finite one-free-block expression. Interior band pairs of span d<=R are encoded by selecting the consecutive block of length d+2 joining their two windows, together with the original fixed U,V. A prefix boundary window wholly in U is specified by that context and one free interior window; for the crossing window P use the first A+1 letters as the anchored prefix, plus the free interior window. The single overlapping pair at the crossing is a local anchored term (first A+2 letters). The suffix is symmetric. Both-boundary pairs use only the anchored blocks of lengths A+1 at the two ends; same-side pairs are likewise bounded. Enumerate the finite relative types and give the weight q of the specified pair; no unbounded selection is hidden. For n>=2A+2 the two A+1 anchored blocks are disjoint. At smaller n enforce the stipulated exact short values by doubly anchored contiguous corrections. Thus G is signed one-free-block and nonnegative. Apply the shortest-path positive linear compiler of [Agent55](general-growth-and-linear-positivity-agent55.md), whose reduced costs are nonnegative for real input and integral when the function is integer-valued.

The omitted Q-J is explicitly positive: for each interior pair of distance >R select U,V, the consecutive block of length R+1 beginning at the earlier start (increase R to at least 1, already true), and the later adjacent pair. The two free blocks are disjoint and ordered with an unrestricted gap. Each occurrence gives exactly the desired pair with both windows in M. This length forces n>=2A+2; short-word remainder is zero. Its coefficients are q>=0. Adding this to the representation of G proves real positivity. If F is integer-valued then 4(Q-J) has integral coefficients, hence 4G=4F-4(Q-J) is nonnegative integer-valued. The integral linear compiler applies to 4G, and adding the integral long complement gives 4F positive integral. Division by four is legitimate only for real/rational output.

## 5. More general integer-weight family

The same reset method extends to any symmetric-in-endpoints interval kernel with weight 0 on strict containment of the later interval in the earlier, weight c>0 on crossing, weight r>=2c on reverse containment, and weight d>=2c on disjoint intervals. Overlapping windows have arbitrary fixed strictly positive finite relative-type weights. Put M0=max of all weights and lambda=min positive weight. The early table is [d,c,0;c,r,c;0,c,d] and the same outward monotonicity holds. For fixed earlier X the late table is at least c times the number of outside endpoints, and equals that baseline when either endpoint is inside. Reserve 2L+1 tail letters with L=ceil(M0/c). If their median is outside then at least L internal tail vertices are outside, contributing >=2cL>=2M0 in addition to the endpoint baseline; this dominates the possible cost of the two new edges. If inside the baseline suffices. The prefix reset is unchanged. Replace the short-run threshold and constants accordingly, use high charge lambda Ds/2. All constants remain independent of D. The proof yields arbitrary anchored linear-perturbation positive real output, and positive **integral** output whenever the core weights and F values are integral. Positivity of overlapping weights preserves the strict-containment zero relation. This is a genuine mixed rank-dependent integral-kernel extension beyond fixed-middle scope, though not yet an integral representative for the unscaled actual v29/v30.

## 6. Evidence and limits

[Exact Python diagnostic](../sims/check_containment_reset_agent5.py), seeded 20261206, PASS 2500 literal words; 2253 high-cut cases, 674 actual reset runs, 1966 nonempty long complements. It tests original pair allocations, absence of high-incidence overlap, both pointwise reset inequalities, local band containment, and the final quantitative q bound in scaled integer arithmetic. These diagnostics do not replace the analytic all-word argument. Lean 4.36.0-rc2 Std kernel PASS five named reports (propext/Quot.sound only, sorted median no axioms); pattern geometry and arbitrary signed-H split are analytic. The source and priority of Q31/Q32 remain as in the dossier; no original verified-count change. Next seek unscaled integral coefficients for v29/v30 or exploit actual Mahonian distribution to settle more of the 34 leading classes.
