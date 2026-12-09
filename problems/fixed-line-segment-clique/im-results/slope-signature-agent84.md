# Maximum clique with endpoints on a fixed number of lines

**Agent 84, 2026-12-06. Author-level complete candidate; independent mathematical reviews A/B and final priority adjudication pending.**

## Statement and source

J. Mark Keil and Debajyoti Mondal, *Finding Cliques in Geometric Intersection Graphs with Grounded or Stabbed Constraints*, [arXiv:2512.18223v1](https://arxiv.org/html/2512.18223v1), 20 December 2025, Section 3.1 (before Lemma 3.1) and Section 5, explicitly leave the complexity of maximum clique for stabbed segments with endpoints on a fixed number of lines unresolved. Theorem 3.4 establishes the grounded case via a different dynamic program. The input is a set of geometrically represented closed planar segments. We answer affirmatively for the larger class without stabbing, and also for maximum weight.

**Theorem.** Given n closed planar line segments whose endpoints belong to a union of k lines, and rational vertex weights, a maximum-weight pairwise intersecting subfamily (allowing the empty family) can be found using O(k(n+1)^(8k+4)) arithmetic/comparison operations, up to input reading and polynomial preprocessing; space O(k(n+1)^(8k+3)) for scores and two adjacent layers, with polynomial additional overhead if a witness is retained explicitly. For fixed k this is polynomial, including bit complexity for rational geometric coordinates and weights. Neither stabbing nor general position is required. The endpoint-cover lines may be supplied or discovered by enumerating O(n^(2k)) tuples of lines determined by endpoint pairs and singleton lines. The theorem is about represented graphs, not recognition or abstract graph input.

## 1. Slope-order criterion

First deal separately with any zero-length segment at point p. Every segment in any clique containing this object contains p. Conversely all segments containing p are a clique; with arbitrary weights take the positive-weight members. Take the best such clique (or empty) over the at most n distinct point objects. Remove zero-length segments from the DP below. The best of the two answers is optimal.

Use an invertible rational shear (x,y) -> (x,y+t*x) with integer t among 0,...,n chosen to avoid horizontal nondegenerate segments. Each nonvertical original direction excludes at most one t; vertical directions exclude none. All endpoint-cover lines remain lines. Sort the remaining segments by nondecreasing support slope m=dx/dy, breaking ties by intercept a and then input index. Each segment s has lower and upper endpoints p_s^-,p_s^+ and supporting line x=f_s(y)=a_s+m_s*y on y in [l_s,u_s], l_s<u_s.

For a processed segment s and a later segment t of strictly larger slope, put d=m_t-m_s>0, c=(a_s-a_t)/d. The difference f_s(y)-f_t(y)=d(c-y) is decreasing, with sole zero c. The segments intersect iff c belongs to both closed y-intervals, equivalently

* f_s(l_s)-f_t(l_s)>=0 and f_s(u_s)-f_t(u_s)<=0;
* f_s(l_t)-f_t(l_t)>=0 and f_s(u_t)-f_t(u_t)<=0.

Define h_s(x,y)=x-f_s(y). The first two inequalities say h_t(p_s^-)>=0 and h_t(p_s^+)<=0; the latter say h_s(p_t^-)<=0 and h_s(p_t^+)>=0. These are four role-specific halfplane tests.

If slopes agree but intercepts differ, f_s-f_t is a nonzero constant and these four tests cannot all hold (already the lower/upper tests on s force zero). If slopes and intercepts agree, all four tests hold identically; the segments intersect iff their y-intervals overlap. In any clique, all chosen members on the current identical support share a nonempty interval [max lower, min upper]: pairwise closed interval overlap implies this by testing the members attaining the two extrema. A new interval intersects every member iff it overlaps their common interval. Equal support blocks are contiguous in the sorted input. In particular it suffices to remember the last selected support and its selected common interval, even when skips occur.

## 2. Bounded exact signature

Assign each endpoint to one of the k cover lines containing it, with a deterministic arbitrary rule at line intersections. On each line j sort its distinct assigned endpoints P_j by lexicographic coordinates, which is a monotone order along the line. Let N_j<=2n be the number of these points. Empty lines can be discarded. For a selected clique C in a processed prefix, retain for each j exactly four ranges:

1. E_j^-: the minimum and maximum indices of lower endpoints of C assigned to j (or an empty marker).
2. E_j^+: the analogous upper-endpoint extrema.
3. A_j^-: the indices r in P_j for which h_s(P_j[r])<=0 for every s in C.
4. A_j^+: the indices r in P_j for which h_s(P_j[r])>=0 for every s in C.

The third and fourth sets are intervals of indices (possibly empty): a single affine function restricted to a line is affine in a scalar line parameter, so each nonpositive/nonnegative set is a half-line, the whole line or empty. Its intersection with ordered P_j is an interval; arbitrary intersections preserve this property. Consequently each range is encoded by two indices or a distinguished empty value. For E, only the extremes, not all intervening points, are asserted selected. For A, all intervening indices really are allowed. Add the last selected support and common y-overlap of its selected segments (or an empty marker).

**Extension lemma.** Given only this signature and a new segment t in slope/intercept order, the following tests are necessary and sufficient for C union {t} to be a clique:

* at every nonempty E_j^-, evaluate h_t on both extremal endpoints and require nonnegative values; at both E_j^+ extremes require nonpositive values;
* the assigned lower endpoint of t belongs to A^- on its line, and its upper endpoint belongs to A^+ on its line;
* if t shares the last selected supporting line, require [l_t,u_t] to intersect the stored common overlap.

Proof: the restriction of h_t to any cover line is affine, so if both extremes satisfy the appropriate halfplane, every selected endpoint between them does; necessity holds because each extreme is itself selected. The A membership tests encode the two halfplanes of *every* selected support by definition. Thus all four scalar tests hold for every previous segment. They characterize intersection for unequal slopes and reject parallel distinct supports by Section 1. For equal supports, the common-interval test is exactly the missing condition. No equal support could occur earlier but not be the last selected support because the order groups them. This proves both directions, including boundaries.

**Update lemma.** If the tests pass, enlarge the two E ranges affected by the new endpoints, and intersect each A_j^- (respectively A_j^+) with the indices on line j satisfying h_t<=0 (respectively >=0). Update the last support and its overlap by intersecting with [l_t,u_t] if the support is unchanged, and otherwise by initializing to that interval. All updated data depend only on the signature and t. The definitions immediately show that the updated signature is the exact signature of C union {t}.

## 3. Dynamic program and complexity

Initialize the empty signature with all E empty, all A full, no last support, score zero. Sweep the sorted segments. For each attainable signature store only the maximum total weight of a clique realizing it. Skipping the next segment leaves the signature unchanged. Taking it is permitted exactly by the extension lemma, produces the signature from the update lemma, and adds its weight. If two transitions produce the same signature retain the higher score.

Induction on the processed prefix proves correctness: the base case is trivial; every clique either skips or takes the new segment. The extension and update lemmas ensure future feasibility and transitions are independent of which maximizing representative produced a signature. Every DP state represents an actual clique, every clique has an attainable signature with score at least its weight, and the maximum final score is the optimum. Store parent pointers (or explicit witnesses) to recover a clique.

Each of the eight index coordinates per line has at most 2n+O(1) possibilities; the four ranges have O((n+1)^8) possibilities per line (constants depend on k in the overall estimate). More precisely the actual number of possible pairs for each nonempty range is at most (2n+1)(2n+2)/2, plus empty, so a valid conservative bound is O_k((n+1)^(8k)). Last support has <=n possibilities and its two overlap endpoints are chosen from input y-coordinates, hence O((n+1)^3) choices. There are n layers, O(k) checks/updates each once h signs and one-support ranges on P_j are precomputed in O(kn^2) time. Thus the bound above is O_k(k(n+1)^(8k+4)); memory bound O_k(k(n+1)^(8k+3)) excluding witness pointers, which add at most a polynomial factor. Arithmetic uses rational shears, cross products or evaluations, slope comparisons and sums of at most n rational weights. Bit lengths remain polynomial in input encoding, because the shear parameter is bounded by n, all geometric tests use a constant number of input arithmetic operations and weights can share a common denominator of polynomial bit length.

If endpoint-cover lines are not supplied, enumerate lines through each pair of distinct endpoints and one arbitrary rational line through each individual endpoint. Any cover using <=k lines can replace a line incident with just one input point by that point's arbitrary line and remove empty lines; all lines incident with at least two points are in the enumeration. Check tuples of at most k candidates for covering all points. The resulting O_k(n^(2k+1)) work is dominated by the DP. A supplied k need only be an upper bound.

This proves the original stabbed case and a strictly stronger geometric-input theorem. It does not assert FPT in k, polynomial-time abstract recognition, an optimal exponent, or any result on general unrestricted segment graphs.

## 4. Evidence and priority

The Python reference implementation uses exact fractions, an independently coded segment-intersection orientation oracle, and an exhaustive subset recurrence. Seed 84061206: 750 instances on 1..5 arbitrary lines, each tested both weighted (including negative weights) and unweighted, n<=12; all 1,500 optimum and witness comparisons passed. Random instances include horizontal, parallel, intersecting and coincident cover lines, repeated endpoints and zero-length objects. Run python fixed_line_clique.py. This tests but does not replace the proof.

Lean 4.36.0-rc2: FixedLineClique.lean kernel checks crossing_intervals, affine_nonnegative, affine_nonpositive, extreme_suffices, meet_range and collinear_helly; only propext, Classical.choice, Quot.sound in the nontrivial scalar dependencies; no sorryAx. The geometric model and whole DP are justified analytically, not claimed fully formalized.

Dated search (2026-12-06): primary full text v1 §§3.1,5, including its explicit stabbed open question, read directly; related grounded algorithms in Keil–Mondal–Moradi–Nekrich, [JGAA 26 (2022)](https://doi.org/10.7155/jgaa.00608) credited, and the ordinary segment NP-hardness of Cabello–Cardinal–Langerman [arXiv:1111.5986](https://arxiv.org/abs/1111.5986) is distinct. Targeted searches for fixed-line endpoints and stabbed clique found the source and grounded antecedents, not a subsequent general solution. The canonical portfolio had no matches for the exact source ID or stabbed-segment clique. This is a bounded priority screen, not proof of novelty. Independent A/B review and wider source-priority adjudication remain necessary. No verified-count increment.

## 5. Next obligations

Independent reviewers should reconstruct the four halfplane signs, verify slope ties and point objects, state sufficiency under coalescing, and the exact geometric input scope. Seek prior work on slope-ordered halfplane DP or segment clique with fixed endpoint-cover lines. After A/B and favorable priority assessment, promote the original stabbed question once; the stronger unstabbed/weighted theorem is a companion, not a separate count.
