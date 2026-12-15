# Chronology-conditioned least insertion-closed exact-age boards

Agent124, 2026-12-15, issue #4208. **Author-level structural quotient theorem, implementation, and exact census.** This generalizes the spatial-only least prefix closure in [n26](n26-count-growth-agent124.md), together with A21's [insertion-stable non-prefix selector](runfront-board-agent21.md) and existing A28 layerwise chronology/rate streaming. It changes the selected spatial detail as a function of the actual chronological visibility mask, including unequal full-mask vector lengths. No new all-length street claim follows from state-count savings alone.

## 1. Least closure on the insertion DAG

Reverse street coordinates as usual, L visible sites and G=n-L hidden sites, capacity t<n. A *fiber* x=(p,S,M) consists of queue length p, p-bit chronological visibility mask S, occupied visible mask M, with b=|S|=|M|, h=p-b<=G. It carries relative visible ages 0,...,b-1, oldest first. Retain the exact ages at the first k(x) occupied visible sites and at every site carrying one of the O oldest visible ages. Canonicalize the remaining ages in descending order. Let d(x) be any demanded prefix length between 0 and b.

Insertion edges from p<t are append-newest-hidden (if h<G), or append-newest-visible at y not in M. At p=t-1 additionally include prepend-oldest-hidden or prepend-oldest-visible, to recover full predecessors from their frozen t-1 survivor. In the newest edges, S remains S or becomes S|2^p. In the oldest edges the full mask is cyclic rotation of that resulting mask, moving its last bit to bit0. The visible mask is unchanged for hidden insertion and becomes M union {y} for visible insertion. All edges increase p, including the oldest ones. Every possible frozen survivor, successful parking destination, and predecessor oldest site is represented.

For edge x->z, let r be the zero-based rank of a newly inserted visible site among occupied visible sites in z. Require
    k(x) >= k(z)                     (hidden insertion),
    k(x) >= k(z) - [r<k(z)]          (visible insertion).
These are sufficient for well-defined extreme-age insertion maps: all retained old sites in the target prefix were retained in the source, and the O oldest visible ages remain deterministically tracked under insertion of either extreme. Hidden insertion leaves relative ages unchanged. The insertion maps can coarsen or refine between different fibers, subject to these inequalities. Every anonymous completion of a source class maps to the same target class.

These constraints have a pointwise least solution majorizing d: traverse p=t,t-1,...,0, taking the maximum of d(x) and all outgoing edge requirements evaluated at the already assigned target. This is not a fixed point on the cyclic full-queue transfer graph. It is an acyclic one-pass closure on insertion edges only. More explicitly, writing P_j(M) for the first j occupied sites, the least prefix is
    k(x) = max_{z reachable from x (including x)} |M_x intersect P_{d(z)}(M_z)|.
For every path, a target demanded old site is required at every predecessor edge, so any solution majorizing d dominates the formula. Conversely every reachable z from an immediate successor is reachable from x; intersecting its demanded prefix with M_x removes exactly the newly inserted site if it belongs to that restricted prefix, and no sites for a hidden insertion. The intersection with M_x is a prefix of M_x. Hence the formula satisfies every constraint and majorizes d. This proves leastness. An arbitrary exact-site selector has the analogous union of reachable demanded sets restricted to M_x, generalizing the prefix cardinality formula.

For a refinement of a board, every signed potential on the coarser board lifts to the finer board. The finer common-completion minimum on a subfiber is at least the coarser minimum, because the literal completion set shrinks. Thus any signed exact subeigenfunction inequality Mv>=lambda v lifts unchanged to the finer board, for either sign of v. Starting from a common signed constant, unrounded finite signed iterates also improve in this order; the same holds with common monotone quantization and common positive normalizations. This does **not** prove that an independently normalized finite iterate produces a better raw-rate ratio, or that a chronology-restricted board beats a spatial board that retains more ages.

## 2. Concrete demand and independent direct census

Take baseline min(b,K) everywhere. At full fibers only demand K+1 (when b>=K+1) if the first B visible sites contain at least K+1 occupied sites, the first QLOW visible sites are all occupied, and the first C chronological slots are visible. B=0 disables the extra demand. The native implementation computes the preceding least closure. Since a single edge never increases its backward requirement, k(x) is always min(b,K) or min(b,K+1).

There is an independent direct extension criterion, useful to count these boards without enumerating the DAG. Suppose b>=K+1 and let z be the (K+1)-st occupied site of M (zero-based location), require z<B. For the source to need all K+1 ages, some reachable full demanded fiber must preserve these first K+1 occupied sites as its own first K+1. Therefore no new visible occupied site may be <=z. Let U=([0,QLOW) minus M) be the missing demanded low sites. If U contains a site <=z, the extra demand is impossible. Otherwise let v be the number of new visible occupants needed to reach length t. The spatial and capacity constraints are exactly
    max(0,t-b-G,|U|) <= v <= min(t-p,L-b,L-1-z-(b-K-1)).
The rightmost bound counts the unoccupied sites above z. Every integer in this interval is realizable by choosing |U| mandatory sites and any needed additional sites above z, and placing the remaining t-p-v new occupants in available hidden positions.

The existing p chronological slots must appear as a prefix of the full mask (all appends), or at positions1..p (a final prepend-oldest). For p=t only the former is possible. For either offset a=0 or a=1, put F=((1<<p)-1)<<a, W=S<<a, R=(1<<C)-1. If R intersects F minus W, that offset is impossible because a demanded visible slot is fixed hidden. Otherwise impose v>=popcount(R minus F). This is sufficient: choose these free demanded visible slots and any other v-popcount(R minus F) free slots. Thus the extra age is required exactly when at least one permissible offset admits v in the interval with this additional lower bound. This characterization follows from the reachable-demand theorem; all spatial and hidden insertions are feasible in any of the chosen orders because occupancy grows monotonically to a feasible full mask. The direct census in [chronocensus124.py](../sims/chronocensus124.py) groups S by b and the minimal additional visible-slot requirement, then sums the exact age-pattern count
    P(b,k,o)=sum_j binom(k,j) (o)_j (b-o)_(k-j) (b-k)_(o-j), o=min(b,O).
No backward recurrence is used by this direct count. It matched explicit backward closure at every fiber and the exact census on 100 randomized feasible small boards.

Selected exact logical score cell counts (O=2,K=4,B=8,QLOW=2; C is chronology demand):

| n,t,L | C | full cells | all cells |
|---|---:|---:|---:|
|25,10,12|0|789137581|1045939811|
|25,10,12|3|706616221|954479651|
|25,11,11|0|1013124226|1444552028|
|25,11,11|3|839362594|1237253948|
|25,11,11|5|780159586|1155027788|
|21,10,13|0|1806703980|2343630894|
|21,10,13|5|1572104580|2081520294|
|21,11,12|0|2725515780|3771455590|
|21,11,12|5|2141688300|3068358670|

For n25,t11,L11, C=3 saves 207298080 all-layer cells (414596160 score bytes) versus C=0, while preserving the extra detail on the selected C=3 demanded full fibers. These are logical score counts, not RSS; plan tables and scratch also occupy memory. No comparison of these boards' certified rate strengths is asserted.

## 3. Exact whole-row transfer and streamed unequal layouts

For each source frozen survivor class, all visible newest/oldest destination scores are well-defined by the maps above. The common physical hidden-tail placements and exact signed affine minima from [shifted-saturated-agent124.md](shifted-saturated-agent124.md) apply unchanged, including h=G. Full predecessor fibers can be coarser than the survivor projection even for hidden oldest insertion. In that case enumerate all fine survivor classes and take the minimum over their mapped predecessor class. This is exact because every literal full predecessor has a unique concrete survivor and oldest location, and the enumerated rows minimize one common completion; conversely every allowed survivor completion and oldest placement is a literal predecessor. The exact raw extremum is taken over all these candidates divided by the corresponding old full score, minimizing the positive ratio or maximizing the negative-magnitude ratio. Grouping by target predecessor and then taking the appropriate ratio extremum gives the same answer because the old denominator is constant per target. Signed floor and shifted-grid rounding remain downward, for both signs.

The implementation uses compact k and offset tables per (p,S), shared spatial vacancy rows, precomputed (b,k,l,r) extreme-insertion maps, and hidden coarsening maps (b,k,l). At the final p=t-1 pass the two old full fibers S and S|2^p are read by one thread and written only after their processing finishes, with scratch outputs sized using the *rotated predecessor* plans. They are swapped into the unrotated slots, then the cyclic mask rotation restores their chronological identity and appropriate sizes. Old full raw denominators are read from a disk snapshot using the rotated index. Distinct p=t-1 workers own disjoint pairs. Saturated impossible fibers are omitted. All exact grids and signed count/anchor semantics are inherited, not rederived numerically.

[Native code](../sims/parking_chrono_agent124.cpp) blob 868e01d9c3825f3d0ae8648e2a48e2708ef34eaf; [literal oracle](../sims/parking_chrono_oracle_agent124.cpp) blob 9b7f874fc855afbc136ab56bf49386d5ce74d596; [independent direct census](../sims/chronocensus124.py) blob 54545e9d29562d531404f73491474a1f7c429e15. Local oracle checked every literal signed row and full raw-rate extremum for ten signed configurations with arbitrary randomized integer potentials and independent binary-search signed quantization, including G=0,G<t,G=t,G>t, nonconstant chronological detail, 134814 literal queue/trial cases. Direct extension census independently matched 100 random explicit-backward instances. CI [49461272024](https://github.com/FlareZ123/sniper/actions/runs/49461272024) head 79aae2f017c47459567e6e8b5afb7b7d83ff8094 queued. The oracle uses the native rank encoder when assigning literal states to fibers; the mathematical insertion theorem and independent census justify its semantic projection, but the code is not fully formally verified. No complete source-question or verified-original increment. Independent review pending.
