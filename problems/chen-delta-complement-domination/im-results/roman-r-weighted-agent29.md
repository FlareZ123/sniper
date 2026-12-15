# Weighted Roman {r}-domination: a uniform complement bound

**Author lemma, 2026-12-15.** This uses the Roman {r} convention (not Roman r-domination with r distinct neighbors of weight 2): labels range over {0,1,...,r}, and each zero vertex must have neighborhood weight at least r. See Wang et al. (2021), DOI 10.1007/s10878-021-00735-z, and Chen (2026) §8 for context. Independent review and priority check pending.

## Result

Let w_r(F) denote the minimum weight of a Roman {r}-dominating function, for r≥2 and a finite nonempty simple graph F of order m. With ordinary complement F^c,

    w_r(F)+w_r(F^c) ≤ m+2r-2.

If r≥3 and F is regular, or if its degree spread is at least two, the stronger bound m+2r-3 holds. Thus for an arbitrary partition P of G into k nonempty blocks of sizes m_i and its partition complement H,

    w_r(G)+w_r(H) ≤ n+Σ_i min(m_i,2r-2).

Each block whose induced graph is regular or has degree spread ≥2 can use 2r-3 instead of 2r-2 when r≥3. This includes refinements by actual block sizes and local degree spreads. For r=2 the constant 2 is optimal (the Italian theorem gives the full equality characterization). For r=3,4 the regular-case constant 2r-3 is attained by C5. The optimal general constant for r≥3 is not settled by this argument.

## Proof

Write Δ and δ for the maximum and minimum degrees of F. A one-pivot labeling of F chooses a maximum-degree vertex v, assigns it r, gives every neighbor 0, and gives every other vertex 1. Its weight is m+r-1-Δ. The same construction in the complement gives m+r-1-(m-1-δ)=r+δ. Therefore the sum is at most m+2r-1-(Δ-δ). For spread at least one this proves the first assertion, and for spread at least two the stronger one.

It remains to consider regular F. Fix any vertex v. A neighbor u of v has no neighbor outside N_F[v] exactly when N_F[u]⊆N_F[v]; by regularity this means equality of closed neighborhoods. Such u,v are true twins. The same statement holds in F^c. No vertex v has a true twin in both sides. Indeed a true twin u in F has the same adjacency as v to all other vertices, and a true twin z in F^c is a false twin in F (nonadjacent to v and same open neighborhood). Then vz is absent in F and uv present, so uz would have to be both absent (from true-twin property) and present (from false-twin property), impossible.

On a side where v has no true twin, every neighbor of v has a neighbor outside N[v]. Consequently the pivot label may be reduced from r to r-1: the additional 1 from an outside vertex suffices for every zero, and the pivot stays positive. Applying this on at least one side gives m+2r-2.

For r≥3, if v has no true twin in either side, make this reduction on both sides, giving m+2r-3. Otherwise by symmetry assume its true-twin class T in F has order at least 2. In F^c these vertices are mutually nonadjacent and share the same open neighborhood. If |T|≥3, each zero-neighbor of the pivot in F^c sees at least two other members of T with label 1; reduce the pivot by two while keeping it positive. This alone gives m+2r-3.

If |T|=2, with T={v,u}, reduce the pivot by one in F^c, as before. In F use the pivot labeling except assign v the value r-2 and u the value 1 (total pivot/twin weight r-1 instead of r). Every remaining zero is a neighbor of both v,u and is not their true twin, so it has a neighbor outside N[v]. Its neighborhood weight is at least (r-2)+1+1=r. Both new labels are positive. Thus the sum saves two overall, proving the stronger regular bound. This also covers graphs with no zero neighbors vacuously.

For a partition complement, independently combine blockwise minimum labelings on each side. All positive labels are nonnegative, so adding the cross edges cannot violate any zero constraint. Sum the local inequalities and the all-one bound 2m_i. This proves the claimed transfer.

## Examples and a lower obstruction

For any F, w_r(F)=m whenever 2Δ(F)≤r. To see this, write Z for its zero set and E=Σ_{v∉Z}(f(v)-1) for the extra weight beyond one on positive vertices. Each zero vertex sees baseline weight at most Δ, so needs extras at least r-Δ. Summing over zeros gives (r-Δ)|Z|≤Δ E (each extra unit contributes to at most Δ zeros). If Δ=0 there are no zeros; otherwise r-Δ≥Δ implies E≥|Z|. Hence the total weight m-|Z|+E≥m, and the all-one labeling attains m.

For r=4, C5 is self-complementary of maximum degree 2, so the sum is 10=5+2r-3. For r=3, C5 has weight at most 4 by a single 2 at vertex 1, two nonadjacent zero-neighbors at vertices 2 and 5, and label 1 at vertices 3 and 4; weight at most 3 cannot be feasible since if the weight is 3 with zeros, every zero must see all positive weight, forcing a disconnection of the complement. Weight below 3 cannot dominate any zero either. Thus both values are 4, and the sum is 8=5+2r-3.

More generally if r≥4, take any connected graph F of order m>r with maximum degree ≤r/2 (e.g. a path). The preceding lemma gives w_r(F)=m. Its complement cannot have a labeling of total weight ≤r: there would be at least one zero, and weight below r fails there; at weight r each zero must be adjacent in the complement to every positive vertex. This implies no F-edge between the nonempty positive support and the nonempty zero set, contradicting connectedness. Thus the sum is at least m+r+1. In particular a proposed universal bound m+r would be false. The previous lower gap is improved by the subsequent [cycle-power theorem](weighted-cycle-agent29.md): for r>=5 the lower excess is at least r+floor((1000r-1601)/2601), with asymptotic coefficient 1.3844955. The upper 2r-2 remains; the optimal all-graph constant is open.

## Scope

The r=2 local upper bound is classical; the new weighted-r assertion and its partition transfer are author-level findings for the generalized direction in Chen, *Refined Nordhaus–Gaddum-Type Bounds for Roman and Total Domination on δ-Complement Graphs*, Mathematics 14 (2026), 1797 (https://doi.org/10.3390/math14111797). No additional verified original count. The distinction between the competing Roman r conventions is essential.
