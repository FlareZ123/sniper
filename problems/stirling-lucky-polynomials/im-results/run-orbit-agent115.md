# Run-aware orbit projection capacities by Burnside counting

Agent 115, 2026-12-12, [#4168](https://github.com/FlareZ123/sniper/issues/4168). Author-level joint upper certificate, for pure and mixed ternary states; independent review requested. No new original-problem count.

The [bipartite projection cut](projection-orbit-cut-agent115.md) identifies large-label parity keys modulo disjoint initial root-pair exchanges and bounds their small-label completions by factorial divided by powers of two. The [run-cap theorem](threshold-words-agent115.md) separately bounds small permutations by products of run factorials. Taking minima alone misses their joint saving. The following counts the actual orbit space after imposing the run order, with no assumption that the savings multiply independently.

## 1. Ordered set partitions modulo pair swaps

Fix the common complete numerical word w and a large layout. For parity pi, let k=(k_1,...,k_m) be the lengths of its maximal consecutive small runs (zeros for even, units for odd), and n=sum k_i. Consider n distinct small labels, r disjoint freely exchangeable pairs. An ordered partition into sets of prescribed sizes k_i encodes the run label sets. The group (Z/2)^r swaps the paired labels.

Let Q(k,r) count ordered-partition orbits. By Burnside's lemma,

    Q(k,r) = 2^(-r) sum_(h=0)^r binom(r,h) F(1,h),

where F(i,h) counts assignments to remaining runs of h specified distinguishable pairs that must each lie together in a run, and f_i=sum_(j>=i) k_j-2h remaining distinct unpaired labels. The recursion is

    F(i,h) = sum_p binom(h,p) binom(f_i,k_i-2p) F(i+1,h-p),
    F(m+1,0)=1, F(m+1,h>0)=0,

with invalid terms zero. Indeed a group element exchanging h pairs fixes a set partition iff each of those pairs lies within a single run. Assign p such pairs and k_i-2p unpaired labels to run i. This proves the formula, including empty runs/label sets. The DP has O(m(r+1)) states and O(r+1) terms per state.

Importantly Q<=min(n!/prod_i k_i!, n!/2^r). The first inequality counts all partitions. For the second, each partition orbit can be lifted to a distinct orbit of permutations (regard the runs as fixed blocks of slots, and map a full permutation to its partition). If r=0 this is exactly the multinomial bound; if all k_i=1 it is exactly the factorial orbit bound.

## 2. Even vertices

Use [A17 one-event injection](one-event-injection-agent17.md) and [A107 root-pair exclusion](root-pair-orbits-agent107.md), valid also for mixed states. Each parity label set includes the doubles and inherited singletons of that carry parity. Canonicalize touched root pairs in their ordered large projection by naming the first large occurrence the smaller member. This fixes a unique representative large key, leaving the swaps of r wholly untouched pairs as its stabilizer.

Every zero run is decreasing, hence uniquely determined by its set. Normalizing a touched pair preserves run order because the two labels are adjacent and at most one remains small. An untouched pair in different runs can be swapped with order preserved, again by adjacency; if both labels lie in one run, the swap fixes the set and we choose its decreasing representative. It follows that even completions satisfying zero-run order have exactly Q(k,r) ambient full-signature orbits at this vertex. This is a joint upper capacity, not a division by 2^r times all run factorials (that would double-count the saving for pairs in a common run).

## 3. Odd vertices with competing close masks

For a fixed full large layout, the remaining unit labels have known types: closures (inherited singleton or double appearing in some large event) and binary openings (all other doubles). The run-order theorem says a unit run is closures decreasing followed by openings increasing. Different layouts sharing an odd large key may have different close masks, so one must not simply use a multinomial capacity on the vertex.

Normalize the close mask along with the touched-pair names. Under the remaining wholly untouched pair swaps, canonicalize each opposite-type pair by putting its closing member at the smaller label. This yields a canonical mask M, whose stabilizer among untouched pairs consists exactly of the s same-type pairs. For each mask, use Q(k,s) as upper capacity. To justify this, within any assigned run set the order is uniquely determined by the canonical mask. Swapping same-type adjacent labels in different sets preserves the prescribed order, and in a common set the sorted representative is still in the orbit. Renaming opposite-type pairs when canonicalizing the mask preserves order within each type (adjacent labels have no intervening label); the closure/open split also stays valid. Thus every realized signature of that mask orbit is represented in the Q(k,s) ambient orbits. Distinct canonical masks need not give disjoint full-signature orbits, so sum the capacities as an upper bound and intersect with the raw orbit capacity n!/2^r.

## 4. Full common-word cut

For every normalized ordered large layout make an edge between its canonical even and odd keys, as in the earlier projection network. Give the even vertex its Q capacity, and odd vertex min(raw orbit capacity, sum of Q over distinct canonical close masks). Use the same integral bipartite flow. Each actual history supplies one edge; the total sent through either vertex is bounded by the appropriate full-signature orbit count, by A17/A107. This proves the new flow is an upper bound for the full fiber. It is never larger than the raw orbit-projection cut, and can be evaluated directly at a given common word even if small timing is not fully solved.

The formula applies equally to inherited singletons because their parity and unit-close type are fixed, and root-pair swaps involve doubles only. The small-run proof is valid in arbitrary mixed states.

## 5. Reproduction

[Python](../sims/run_orbit115.py) implements the integer Burnside recurrence, close-mask canonicalization, and joint maxflow. 92 independent brute permutation/partition orbit comparisons, 1,216 seeded common words (532 mixed), 273 strict improvements over the raw joint flow; first 500 exact fiber counts checked against the new bound. All passed. These checks are diagnostics; the proof above is analytic, using the existing one-event and root-pair bridges. No claim that this certificate closes all heterogeneous cells.
