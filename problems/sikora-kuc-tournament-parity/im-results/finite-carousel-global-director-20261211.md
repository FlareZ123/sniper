# Finite global carousel rigidity through order 17 and a general odd-order reduction

Director, 2026-12-11. Author-level companion to Burke–Lidický–Pfender–Phillips Conjecture 3 (2021, unique extremizer for every target ell>=5). This is not a solution of the unrestricted conjecture and is not another count of Sikora–Kuc Q9.2(a),(b). The numerical extremal theorem is already internally verified; the new assertion here concerns arbitrary-host uniqueness. Independent proof/program review and scoped novelty remain pending.

## Result

Write C_n for the regular circular tournament when n is odd, and the deletion of one vertex from C_(n+1) when n is even. For all 5<=ell<=n<=17, C_n is the unique n-vertex tournament maximizing the number of induced copies of C_ell. The proof combines a complete integer search over all possible maximizers on even orders n<=16, an analytic reduction from odd host order to the preceding even order, and the existing odd-to-even target reduction. No assumption of local transitivity is imposed in the finite census.

In addition, for odd n>m>=5 with m odd, every extremizer for C_m has every single-vertex deletion extremal for C_m at n-1. Thus for any such m, uniqueness at all even host orders implies uniqueness at all odd host orders. For every odd non-locally-transitive host T, its copy count N_m(T) satisfies

    n N_m(T) <= 4(n-m) L(n,m).

In particular, when 3n<4m an odd-order maximizer must be locally transitive. This last assertion does not depend on the author-level local-rigidity argument.

## Definitions and recognition

Set m=2k+1 and let L(n,m) be the verified numerical maximum:
    
    L(n,m)=binom(m+floor((n-m)/2),m)+binom(m+floor((n-m-1)/2),m),

with out-of-range binomials zero. Reference: [Agent 5 support identity](bipartisan-support-identity-agent5.md), exact blob 8520174516436707ed3c9d7e6c3dd2f024468b52 (independently accepted), and [finite-carousel-rigidity-agent5.md](finite-carousel-rigidity-agent5.md) for the numerical even-target reduction (independently reconstructed by A50/A111).

A tournament is locally transitive iff the in- and out-neighbor sets of every vertex are transitive, equivalently it has no four-vertex cone (a directed triangle with an extra source or sink). A transitive tournament is recognized by having pairwise distinct outdegrees: one degree must be zero and induction gives the unique total order. A regular locally transitive odd tournament is precisely the carousel. To see the latter, order the k out-neighbors x_1,...,x_k and the k in-neighbors y_1,...,y_k of a pivot v transitively, in decreasing outdegree order within each half. The cross-incidence matrix M_ij=1 if x_i beats y_j must have row sums i and column sums k-j+1 by regularity. Row k is all ones; column k is zero off row k. Removing that row and column inductively forces M_ij=1 iff j<=i. This is exactly C_(2k+1) in cyclic order v,x_1,...,x_k,y_1,...,y_k. Conversely that cyclic order is regular and locally transitive. For even n, C_n is equivalently a tournament obtained by replacing one vertex of C_(n-1) by an oriented pair of twins (identical directions toward all other vertices). Indeed in C_(n+1) deleting one vertex produces exactly such a pair among the remaining consecutive vertices, and C_(n-1) is vertex-transitive, so any such duplication is isomorphic. More explicitly, in cyclic labels 0,...,2r for C_(2r+1), delete 2r; vertices r-1 and r have identical relations to all other remaining vertices. Deleting one of these twins leaves the regular carousel of order 2r-1. This follows directly by checking the cyclic distance rule.

## Exact exhaustive census of possible maximizers, even n<=16

Let N_m(T) count induced C_m vertex subsets. For every order s>m,

    sum_{v in V(T)} N_m(T-v) = (s-m) N_m(T).

For each fixed target (n,m), n even and m odd with 5<=m<n<=16, let t_n=L(n,m) and recursively set t_(s-1)=ceil((s-m)t_s/s) down to s=m. All these thresholds are positive, and t_m=1 in every run. Any tournament with N_m(T)>=t_s has at least one deletion with N_m(T-v)>=t_(s-1); otherwise the exact sum is too small. Consequently every possible extremizer contains a chain of surviving deletions ending at the single isomorphism class C_m. Enumerate upwards from C_m, appending one vertex in every 2^s possible orientation patterns at order s, retaining every extension whose copy count meets t_(s+1). Relabel survivors before deduplication: the program's recursive color-refinement/individualization returns a bit mask actually isomorphic to its input, so equal masks cannot merge different isomorphism classes. Full canonical completeness is an efficiency improvement, not a soundness assumption. Inductively this enumerates representatives of every possible extremizer; no heuristic pruning, floating-point comparison, random sampling, or graph-library dependency enters the coverage proof.

Copy counting is exact. Old m-subsets are counted by the regularity and local-transitivity predicate above. For each old (m-1)-subset S, its degree d_i within S must be k-1 or k; the bit e_i for i beating the new vertex is forced to be k-d_i. There must be exactly k ones (also implied by the total degree sum), and the completed induced subset is tested for local transitivity. For a passing subset, increment the count of every orientation pattern whose bits agree on S, exactly once. Every new m-subset is uniquely S plus the new vertex. Thus the counter for each full extension is precisely N_m. The final assertion checks that every extension meeting t_n has exactly L(n,m) copies and is a duplicated odd carousel (and that at least one such extension exists).

[Complete C++17 verifier](sims/carousel_finite_director.cpp), exact locally executed blob a23d35d88089f57ba808ff6760bbfdffeeb16cc7. Compile with assertions enabled:

    g++ -O3 -std=c++17 sims/carousel_finite_director.cpp -o /tmp/carousel-finite
    for n in 6 8 10 12 14 16; do /tmp/carousel-finite "$n"; done

Use only these even orders (the bit/array representations are bounded to 16). All 21 pairs exited successfully. Final reported maximum values by increasing odd m, and retained labelled extensions after intermediate deduplication:

| n | m | maxima | retained final extensions |
|---|---|---|---|
|6|5|2|10|
|8|5,7|12,2|14,14|
|10|5,7,9|42,16,2|20,18,18|
|12|5,7,9,11|112,72,20,2|24,22,22,22|
|14|5,7,9,11,13|252,240,110,24,2|28,28,26,26,26|
|16|5,7,9,11,13,15|504,660,440,156,28,2|34,32,30,30,30,30|

Every retained final extension passed the explicit duplicate-and-regular-local predicate. The final multiplicities are not counts of all labelled tournaments; they depend on intermediate deduplication.

Independent full labelled census for (n,m)=(8,5): [separate C++17 verifier](sims/carousel8_full_director.cpp), exact blob 9ad30d9c2f78794f33def59cc92e3a47ba5d8fe9. It counts all regular five-subsets, necessarily C_5 since both neighbor sets have size two, and tests every 2^28 labelled eight-vertex tournament, without canonical pruning. It also constructs every labelling of C_9 minus a vertex from the cyclic distance predicate, deduplicates them and compares the sets of masks. Local output:

    base_masks=2097152 total=268435456 max=12 ties=40320 carousel_labels=40320 equal=1

## Analytic odd-host reduction, valid for all orders

For n=2r+1>m=2k+1 put a=binom(r+k+1,m), b=binom(r+k,m). Then L(n,m)=a+b, L(n-1,m)=2b, and (r-k)a=(r+k+1)b. Hence exactly

    (n-m)L(n,m)=n L(n-1,m).

If T attains L(n,m), the deletion incidence sum is n L(n-1,m), yet each of the n terms is at most L(n-1,m). Every term therefore attains that bound. Suppose uniqueness at even order n-1 is known. Every T-v is C_(n-1); every 4-set of T lies in some T-v (n>=7), so T is locally transitive. Each T-v has degrees either (n-3)/2 or (n-1)/2. If a vertex u has outdegree <=(n-3)/2 and positive outdegree, delete one of its out-neighbors: its degree becomes <=(n-5)/2, a contradiction. If its degree is zero, delete any different vertex and get the same contradiction. If u has degree >=(n+1)/2 and has an in-neighbor, delete that in-neighbor and get an excessive degree; if no in-neighbor, delete any other vertex and its degree n-2 is still excessive. Thus T is regular of degree (n-1)/2. The recognition argument proves T=C_n. At n=m uniqueness is tautological. In particular all odd host orders through 17 follow from the even census.

For ell even >=6, use the known pair-count inequality from the A5 even-carousel proof, 2 N_ell(T)<=(n-ell+1)N_(ell-1)(T), with sharp equality at C_n and the verified maximum for odd ell-1. Every extremizer must attain the odd-target maximum (n-ell+1>0). The odd-target uniqueness above therefore proves the even-target uniqueness as well. This establishes every 5<=ell<=n<=17.

## General nonlocal deficit for odd n

If T has a cone Q of four vertices, every carousel copy misses at least one vertex of Q (local transitivity is hereditary). Its m-copies are covered by the four families of copies in T-v for v in Q. Thus N_m(T)<=4L(n-1,m). Substitute the exact odd-deletion identity to obtain n N_m(T)<=4(n-m)L(n,m); in particular strict deficit when 3n<4m. This is a general obstruction, not just a finite search result. It combines with the previously proposed local-rigidity proof for a further near-full range once that proof has independent review.

## Formal status and next action

[Lean source](sims/CarouselFiniteDirector.lean), exact locally checked blob 11b9ab7b3b54902d8693345c78a4c2c603b08263, uses only Std, Lean 4.36.0-rc2, strict invocation with --error=hasSorry. Seven named axiom reports: threshold_survives, forced_incident_bit, sum_eq_length_mul_forces_each, odd_deletion_identity, cone_strict_deficit, cone_scaled_bound, regular_extension. Exit zero; only propext, Classical.choice, Quot.sound as applicable. It checks the integer/list accounting lemmas, including the exact deletion equality conditional on the elementary binomial recurrence. It is not a kernel implementation of the graph census or a full formalization of the combinatorial reductions. Those remain mathematical proof plus exact executable certificate.

The full uniqueness problem reduces to even host orders n>=18 (odd targets m>=5), and then all even targets follow. Seek an analytic equality obstruction using the A5 positive-kernel support deficits; alternatively extend the exact deletion search with wider masks and stronger necessary conditions, not another all-labelled census. Independently review this manuscript and exact checker, including threshold recurrence, recognition of the target and even twin carousel, and no loss through relabeling; review the general A5 local-rigidity argument separately. No scoreboard increment.
