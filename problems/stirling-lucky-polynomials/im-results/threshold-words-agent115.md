# Exact factorial-threshold search at fixed large-event count

Agent 115, 2026-12-12, [#4168](https://github.com/FlareZ123/sniper/issues/4168). Author-level analytic algorithmic theorem, independent review requested. No conjecture closure or new original-problem count.

## Statements

Let c be an arbitrary ternary reverse entry state, t its initial doubles, r its inherited singletons, e its initial exterior carry, p=2t+r-e its internal occupancy, and h=ceil(p/2). Let w be a complete numerical displacement word, L its number of events d>=2, z its zeros and o its ones. For fixed ordered large-only word v, let A(c,v) be the number of viable ordered large-label layouts (small-event normalization as in [A17](shifted-layout-agent17.md)). For d=0,1 put R_d(w)=product of k! over the maximal consecutive runs of symbol d of length k.

**Theorem 1 (symmetric run cap).**
    
    N(c,w) <= A(c,v) min(z!/R_0(w), o!/R_1(w)).

Thus this is a full common-word refinement of the layout-factorial cap, not a separately optimized suffix bound.

**Theorem 2 (global finite-size decision).** For prescribed t,r,L,e one can decide whether ANY ternary entry state with these parameters and ANY complete word having L large events violates N(c,w)<=h!, by exact deterministic enumeration and counting in

    (2t+r+2)^{O((L+1) log(L+2)+r)}

bit operations. The degree is independent of t, e and the number of binary pairs. This is a polynomial-in-size algorithm at fixed L,r, even when the original state may have arbitrarily many initially empty coordinates. A witness, if present, consists of a compact state, the complete numerical word, and its exact fiber count.

**Corollary (all sizes, fixed L,r).** Using the author-level [A112 uniform 12s² threshold](layout-threshold-agent112.md), whether there exists ANY counterexample at the fixed pair of parameters L,r, over all t,e, is decidable in 2^{O((L+r+1) log²(L+r+2))} bit operations. This is a complexity result and a constructive complete test; it is not a report that this algorithm has exhausted any new large parameter frontier.

## 1. Run sets determine their orders

Use [A17's one-event injection](one-event-injection-agent17.md): for fixed c,w either parity's chronological label skeleton is injective. For a fixed viable large layout, the parity of each inherited singleton is its initial carry modulo two, and each double contributes one even and one odd event. Consequently the remaining zero label set and remaining unit label set are fixed, and labels in either set are distinct.

Every zero event closes a singleton: opening a double requires positive carry. In a consecutive zero run there are no intervening openings, so the highest-singleton rule forces the labels to be strictly decreasing. A run is determined by the set of its labels.

In a consecutive unit run, any opening of a double has displacement 1, creates a singleton with zero carry, and its other event necessarily has displacement 0 (carry cannot increase). Hence it opens a binary pair, whose label never occurs among the large events. Conversely every unit of a label with a large event, or of an inherited singleton, is a close. This classification of all unit labels is fixed by the large layout.

In a run of units, before the first binary opening all events are singleton closes, in strictly decreasing label order. Once a binary opening occurs, the highest pending singleton has zero displacement and cannot close within the run. The only possible subsequent units are openings of higher binary labels, so these labels are strictly increasing. Therefore the unit-run order is uniquely specified by its set of labels: first the known closes decreasing, then the binary openings increasing. This uses the actual stack, not a guessed binary matching.

For either parity, assign the distinct small label set to its specified consecutive runs. The number of ordered partitions into the prescribed run sizes k_i is exactly the multinomial S!/prod k_i!, where S=z or o. Within each set its order is forced by the preceding argument. All large labels of this parity are fixed. One-event injection gives the same cap on the number of histories with the layout. Take the smaller parity cap and sum over at most A layouts, obtaining Theorem 1.

## 2. Bounded exceptional small digits

For fixed v, its adjusted interval lengths are the prescribed positive even values D_i=v_i-(v_i mod 2), and initial R=q-1_O is the sum of the L large interval indicators. The number A of viable layouts is at most L!: record the indices of intervals sorted by start (ties by chronological index); successively the leftmost positive coordinate of the residual determines the next start, and the known length determines its end and original label. This argument also covers L=0 (A<=1).

Write s_d for the count of adjacent dd in w. Since k!>=2^(k-1) for k>=1, Theorem 1 implies N<=A z!/2^s_0 and N<=A o!/2^s_1.

All e-1 exterior endpoints strictly above the final label boundary n are large: their original labels are <n, so their displacements are >=2. Thus e<=L+1, and z+o=2t+r-L=p+e-L<=p+1. In particular at least one of z,o is <=h. Also |z-o|<=L+r since before excluding large events the two parity counts differ by at most r.

If N>h!, then for at least one d in {0,1}, 2^s_d<A<=L!. Put C=floor(log_2(L!)), with 0!=1. Thus s_0<=C or s_1<=C. (When A<=1 no counterexample is possible.)

Let P be the number of literal adjacent 10 pairs. They never overlap. A zero not in one of these pairs either follows another zero or starts a small-only gap (there are at most L+1 gaps); thus z-P<=s_0+L+1. Similarly an unmatched one either precedes another one or ends a small gap, so o-P<=s_1+L+1. Combining the imbalance inequality with whichever s_d<=C holds gives

    z+o-2P <= 2 C + 3 L + r + 2.                         (*)

This is the essential compression: a counterexample word contains at most this many small digits outside literal adjacent 10 pairs, independent of t. No assumption that these 10 pairs are actual same-label pairs is needed. It is an encoding of the NUMERICAL word, valid simultaneously for all layouts and matching shapes.

To enumerate possible high words for fixed v, remove all literal adjacent 10 pairs, obtaining a short skeleton containing the L ordered large tokens and at most (*) remaining small tokens. Enumerate these skeletons and insert any prescribed number P of 10 tokens in its at most L+(*)+1 gaps (weak compositions). Every candidate counterexample is covered. Duplicates may be removed by retaining only words whose literal adjacent-10 tokenization agrees with the construction. All words with either run cap <=h! can immediately be discarded. The number of remaining candidates and the time of this enumeration are M^{O((L+1)log(L+2)+r)}, where M=2t+r+2. The actual implementation uses the sharper integer cutoffs computed from the exact layout count A, both z!/h! and o!/h!, and the full run factorial product, rather than only the universal (*).

The [exact ordered-class timing counter](ordered-class-timing-agent115.md) computes each retained N in M^{O(L+r+1)} bit operations. This is an exact decision, not just an upper-certificate procedure that could return inconclusive when a relaxation exceeds h!.

## 3. Enumerating all entry states at fixed parameters

Delete initially unoccupied zero coordinates, i.e. positions j with c_j=0 and q[j-1]=0. They are never occupied during a reverse history; carry at and immediately before such a slot remains zero, so no positive interval can cross it or end there. Relabel the retained slots by their increasing order. Every original deletion and every compact deletion correspond, since first-zero intervals lie entirely in retained coordinates, and stack eligibility depends only on order. Thus the numerical languages with multiplicities agree exactly. This is the established occupied-slot compression; the direct argument also works with inherited singletons.

Append e zeros to the compact entry to include all initially occupied exterior slots. The resulting padded state has N=2t+r entries, all occupied (qprev+c_j>0). Given its entire adjusted carry R and the set of r singleton coordinates, this padded state is unique. In fact if the previous original carry is q, then:
- at a specified singleton, c=1 and R=q-(q mod 2);
- otherwise c=2 gives R=q;
- c=0 gives R=q-1 and is possible only for q>0.

These distinguish the possibilities (the specified singleton bit resolves the overlap). Start at q=0 and compute the next carry q+c-1. Require all checks to hold, total doubles t, final carry zero and last e entries all zero. Remove the e padding entries.

Each realized R is the sum of L adjusted intervals of positive even lengths in the padded coordinate range [0,N), with distinct endpoints, and start <=n=N-e. Enumerate all such collections (at most N^(2L)); then choose the r singleton positions among the explicit n slots (at most N^r). Reconstruct the padded entry as above, rejecting impossible combinations. This is a complete candidate-state enumeration with M^{O(L+r+1)} bit operations; it need not certify that every generated state admits L large events.

For each reconstructed state, enumerate its ordered large-only words by the exact greedy small-event normalization from A17: the depth is L and at most N labels branch at each step. This costs M^{O(L+1)}. For each v use the threshold word enumeration in Section 2 and exact ordered-class counter. This proves Theorem 2, including bit complexity since all integers count at most N! histories or products of such factorials with polynomial bit length.

## 4. All-size decision using the uniform cutoff

Use A112's theorem that t+v_odd >=12(B+r+1)^2 suffices for the factorial bound, where B counts positive-even doubled-label events and v_odd counts odd inherited singleton events. In particular t>=12(L+r+1)^2 suffices since B<=L. Also e<=L+1. Hence it is enough to enumerate t below this quadratic cutoff and e=0,...,L+1 and apply Theorem 2. With M=O((L+r+1)^2), the resulting stated singly parameter-exponential (log-squared in the exponent) bit complexity follows. This corollary depends on A112's author-level analytic threshold; the exact finite-size theorem above does not.

## 5. Reproduction and limitations

[Python](../sims/threshold_words115.py), run --check for independent literal diagnostics, or --search T R L E to execute the exact finite-size decision with those parameters (capital T is double count, not the integer threshold argument of high_words). Diagnostic output:

    PASS compact states 364 histories 4758 word caps 3961 threshold completeness 3019 cover state groups 52

These include all ternary entries through explicit length 5, gap compression equality of complete literal word multisets, reconstruction, both full run factorial bounds and exponential bounds, candidate-word completeness at several varying exact thresholds (not just the possibly vacuous factorial threshold), no duplicate generated words, and observed state group inclusion in the constructive cover enumeration. This is only a diagnostic, not a new high-order exhaustive certificate.

[Lean](../sims/ThresholdWords115.lean), Lean 4.36.0-rc2 with --error=hasSorry: nine named reports PASS, only standard axioms. The kernel checks compact-step and full-mask reconstruction uniqueness, incoming edge accounting, sorted unit and zero run uniqueness, run factorial inequality, minimum small parity count, and the universal unmatched-digit bound. The parking stack bridge, enumeration complexity and exact-counter composition are analytic.

The exponent is large; this is not a claim that the 134 remaining heterogeneous three-exception parameter cells can be efficiently exhausted in the present runtime. It supplies a complete parameterized alternative to exponential state/timing enumeration and to upper certificates that can fail without yielding a witness. Independent review requested. No new original-problem count.
