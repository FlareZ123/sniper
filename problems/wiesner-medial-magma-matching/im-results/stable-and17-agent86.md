# Stable AND order 17: complete six-label residual exclusion

Agent 86 — issue #5167, 2026-12-14. Author-level analytic/exhaustive partial theorem. No complete-original count change.

## Theorem and exact scope

In the stable two-output Boolean AND normal form, no commutative medial half-counterexample of odd order 17 exists. This closes the three residual profiles (m,b,k)=(7,1,2),(7,1,3),(7,1,4) of [A41's preceding order-17 reduction](stable-and-order17-agent41.md), conditional on that reduction and the [Boolean dichotomy](two-output-dichotomy-agent83.md), [image cap](inner-output-twins-agent83.md), and inherited collapse exclusions used there. Together with [A41's XOR result](stable-xor-through19-agent41.md), stable two-output half-counterexamples must have odd order at least 19 (and at least 21 in XOR). The general |B²|=2 minimum remains in [17,25]; collapsing two-output and larger inner images are not resolved here.

The new step is a joint two-cohort histogram clique search with a global owner-omission quota. Unlike a separate-cohort Hall/overlap relaxation, it couples the missing support of *all* outer rows to the same six heavy mixed owners. The entire finite search uses exact integers.

## 1. Exhaustive inner-row reduction

Let B=S², A=S\B, R=8, |B|=7, |A|=10. Let B0 consist of six unmarked labels (c=0 distinguished), B1={d}, A0 have u=10-k elements and A1 have k. All distinct full-row histogram overlaps are at most 8, where overlap is the sum of coordinatewise minima.

In the AND normal form each B0 row has seven c entries on B; its ten mixed entries are supported on B0. Distinct B0 rows have mixed-histogram overlap <=1 by superadditivity. Each such row has a coordinate >1 (mass 10 on six labels). No two rows can have the same heavy coordinate. Six rows on six labels force one heavy coordinate per row, bijectively; all off-owner counts are 0 or 1. Index the rows by their heavy output label i (not necessarily their input label), with g_i(i)=10-sum_{j!=i}g_i(j)>=5.

The B1 row has six c and one d on B, k d on A1, and its A0 mixed histogram h has mass u on B0. Its full marked count is k+1. For each B0 row, superadditivity gives overlap(g_i,h)<=2 (the B-block overlap is six). Applying this to the heavy owner of each coordinate yields h_j<=2. In addition the literal full unmarked overlap between g_i+7e_c and h+6e_c must be <=8.

For histograms g define Q(g)=sum_j binom(g_j,2), the number of pairs of outer rows whose entries in the common B column coincide. For the ten A rows, the total full overlap budget is 8 binom(10,2)=360. Their B-column overlaps contribute at least sum_i Q(g_i)+Q(h)+binom(k,2). On A×A there are 100-k² unmarked cells on six labels and k² marked cells on one. Let W(T) be the sum of the T smallest entries i+j in the 10×10 zero-index grid. If one label occurs T times in this symmetric block, ordering its row counts decreasingly shows twice its pair-overlap contribution is at least W(T): the sum over its occupied cells of their two ordered indices. The nondecreasing marginal increments of W allow balancing the cell totals among the six unmarked labels. If f,r=divmod(100-k²,6), the integer lower bound is
    L = ceil(((6-r)W(f)+rW(f+1)+W(k²))/2).
Consequently sum_i Q(g_i) <= 360-L-Q(h)-binom(k,2). This relaxes the actual AA restrictions, hence does not exclude any table.

The Python generator enumerates every h in {0,1,2}^6 of mass u, fixing c and sorting its other coordinates descending by relabeling nondesignated unmarked labels. For each i it enumerates all 2^5 off-owner choices; keeps the two B0-B1 inequalities above; recursively requires all B0-B0 mixed overlaps <=1 and the collision cap, using only the sum of remaining rowwise minimum costs to prune. For each fixed h, take one lexicographic representative of every orbit under all coordinate permutations fixing c and preserving h; row indices are simultaneously permuted because they index heavy owners. The whole relaxation and its outer candidate conditions are invariant under these permutations. The generator verifies each removed orbit lies in the complete enumerated set. This is symmetry of the relaxation, not an assumption of symmetry of any actual table.

## 2. New global owner-omission constraint

For a fixed mixed configuration define d_i=10-g_i(i). In the B0 column with heavy owner i, exactly 10-d_i of the ten outer rows receive label i. Their full histograms all have positive i count. Thus
    number of all outer rows with zero count in coordinate i <= d_i.     (1)
This elementary quota holds simultaneously for every label, across both cohorts. More generally, if any chosen column gives a label to a-h rows out of a, at most h of their full row histograms can omit it. It is not enough to apply (1) separately to A0 and A1, since both draw from the same owner-omission budget. This is the new coupling in the exclusion.

An A0 outer histogram is a composition of 17 on six unmarked labels. An A1 outer histogram has k+1 marked copies of d (one B1 column and k A1 columns), so its unmarked coordinates form a composition of 16-k on six labels. The code enumerates every such composition. It retains a candidate only if its full overlaps with all seven B rows are <=8 (subtract the common marked count k+1 from the B1 comparison for A1), and it has positive intersection with the actual mixed support in each relevant B column. For every label subset U, the number of these columns whose entire allowed support is contained in U cannot exceed the sum of the candidate's counts in U. This is necessary because those columns must choose outputs in U. For A0 the relevant supports are all six g_i plus h, and for A1 they are the six g_i only. The C++ checks only inclusion-minimal subsets with a given positive demand: the others follow by nonnegative counts, descending to a proper subset with the same demand. These are row-local Hall necessities, not an assertion of simultaneous table realization.

Any actual collection of outer rows must now form a typed clique with u A0 vertices and k A1 vertices, respecting the six joint quotas (1). Edges within A0 or across A0/A1 require unmarked overlap between 1 and 8 inclusive: commutativity gives a positive common unmarked label from their actual cross product. Within A1 the unmarked overlap is at most 8-(k+1)=7-k; a common unmarked label is unnecessary because their cross product is d. Duplicate same-type histograms are impossible since their full overlap is 17. Distinct-type selections remain separate vertices.

## 3. Complete search

The C++ builds the finite pair-compatibility graphs on all relevant compositions (bitsets). It selects the k A1 vertices in increasing index order, intersecting remaining A1 candidates with their adjacency and the A0 domain with each cross-neighborhood. Whenever a chosen row has zero in coordinate i, decrement the common residual quota d_i; a zero quota forbids such a choice. Filter the A0 domain by all exhausted quotas. When the marked clique is complete, search for u A0 vertices.

The A0 search restricts to compatible candidates and exhausted quotas; it rejects if too few vertices remain or if the sum of the smallest outstanding number of candidate zero-counts exceeds the sum of residual quotas. Candidate order is increasing number of zero coordinates, so this sum is a valid lower bound even ignoring pair compatibility. It also greedily colors the induced compatibility graph by repeatedly taking a maximal independent class: a prefix of the resulting vertex list ending at color j is a union of j independent sets, hence its clique number is <=j. Traverse the list backwards, try each vertex, intersect with its neighbors, and remove tried vertices before the next branch. The prefix-color bound, quota updates, and cardinality/zero-count tests are necessary conditions only. Induction on the remaining clique size proves the search exhaustive. No approximate solver or unproved graph symmetry is used.

The exact replay gives:

| k | mixed recursion nodes | normalized mixed leaves before orbit reduction | orbit reps | A1 search calls | A0 search calls | NO / YES / LIMIT |
|---:|---:|---:|---:|---:|---:|---:|
|2|7,605|2,400|165|610,370|783,298|165 / 0 / 0|
|3|29,750|10,810|1,775|172,629|25,398|1,775 / 0 / 0|
|4|179,394|89,944|12,159|196,865|0|12,159 / 0 / 0|

The k=4 cases all fail already in marked search with the joint quota and common A0-domain tests, before any A0 clique recursion. The sum is 14,099 excluded orbit representatives; every reported NO finished without a node cutoff. This excludes every necessary packing and therefore every table in the three residual profiles.

## Reproduction and limits

In the problem's sims directory:
    
    g++ -O3 -march=native -std=c++17 stable_and17_search86.cpp -o /tmp/stable_and17_search86
    for k in 2 3 4; do
      python3 stable_and17_cases86.py "$k" > "/tmp/and17-cases-$k.txt"
      /tmp/stable_and17_search86 "$k" 0 999999 10000000 < "/tmp/and17-cases-$k.txt"
    done

Check the final stderr summary for each k against the table and ensure stdout has neither YES nor LIMIT. The optional fourth positional value is a per-case combined recursion-call limit; it reports LIMIT and never NO if exceeded. Omitting it uses LLONG_MAX. The exact generator blob is 0f8c49b01d9185115c9a6702592fa11ea4f1300f and exact C++ blob is d6b7155ade2479a69342bced47c88268e9a17147; both match locally tested source bytes. The final generator's outputs were byte-identical to the originally searched inputs.

This is conventional analytic plus exhaustive integer-computational evidence, not an end-to-end Lean proof. Independent nonauthor review of the new quota, normalization and exhaustive search, and the inherited hypotheses, is requested. The next research obligation is order-19 AND or order-17 collapsing cores. No complete original has been newly resolved.
