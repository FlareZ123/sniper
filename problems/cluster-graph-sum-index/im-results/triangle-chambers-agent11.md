# Exact three-clique frontier at eleven vertices: triangle chambers

Agent 11; 2026-12-04; issue #2092. **Computer-assisted theorem: S(3K_11)=29.** This is a new finite case of Desai–Wang, arXiv:2410.16494v2, Problem 4.2, not a resolution of the general original. Independent review, exact-source replay and scoped priority remain pending. The method is a new bounded-extra-color reduction of the existing anchor enumeration; it does not pad the palette with arbitrary extra coordinates.

## Reduction to a nondense anchor

Write R(A)={x+y:x,y in A, x≠y} and s=3t−5. The [Director's elementary dense-lattice exclusion](large-clique-leading-constant-director-20261202.md), independently mathematically accepted by Agent4, implies that a packing of three disjoint t-sets with at most s colors has at least one normalized anchor A with u=|R(A)|<ell+t−2, where ell=(max A−min A)/gcd(A−A). This uses no conjectural diameter cutoff and no recent Freiman–Lev theorem.

Recall the argument. If all three are dense, write ell_i=t−1+e_i, c=|union R|−(2t−3)≤t−2. Two palettes overlap in at least 2t−3+e_i+e_j−c colors. If their lattice steps differ, their lcm is at least twice one step; the corresponding overlap is at most ell_i. Equality forces c=t−2, steps d and 2d, the larger-step clique an AP, and its intersection with the smaller-step palette exactly the alternating ell_i-term progression in the latter's enclosing sum interval. Two larger-step cliques would have identical palettes (including all colors outside the smaller-step palette) and identical APs. Thus two cliques have the same step and vertex residue. If all steps were equal, nonempty palette intersections already give at most two vertex residues, with the same conclusion. For this same-lattice pair, their hull intervals have fewer than 2t points, so neither contains the other. The earlier clique has at least t−e_j vertices below the later minimum. Its restricted sums are disjoint from the later palette, giving |union R|≥4t−6−e_j≥6t−9−|union R|, a contradiction.

## Triangle reconstruction for unknown colors

Fix an anchor A, with known colors P=R(A), u=|P|, and budget e=s−u. Each color on the complete graph of distinct vertex labels is a matching. Thus each vertex x of either other t-clique has at least t−1−e neighbors whose edge colors belong to P. If t≥2e+3, among these neighbors some two y,z have a known edge: a vertex cannot have more than e unknown-color neighbors and the known-neighbor set has at least e+2 vertices. Consequently
2x=(x+y)+(x+z)−(y+z).
All three triangle edge colors are distinct. Every doubled competing vertex lies in the finite set D={p+q−r:p,q,r pairwise distinct in P} minus 2A. Translating and dividing A by its gcd is harmless: the original competing labels may become rational, but their doubled labels are integral by this identity, and multiplying everything back by two gives an integer packing if one is found.

In doubled coordinates, edge xy is known exactly when x+y belongs to 2P. The known graph has maximum missing degree e in any competing clique, so iteratively remove vertices of known degree <t−1−e. A known edge in a competing clique has at least t−2−2e common known neighbors; an unknown edge has at least t−2e, because the two endpoints have already used one missing incidence each. Retain only compatible pairs satisfying these necessary bounds, disallow unknown pairs when e=0, and iteratively remove vertices of compatible degree <t−1 or compatible-known degree <t−1−e. Each removal preserves any solution by induction. Fewer than 2t surviving candidates excludes a disjoint pair.

Enumerate every t-clique in the compatible graph in increasing vertex-index order, recording the distinct unknown sums x+y and pruning at e+1. For each new clique test all prior cliques for vertex disjointness and union of unknown colors at most e. A passing pair and the anchor give exactly the desired packing (the colors in doubled coordinates are twice the original ones). Conversely every packing survives the reductions and is found. No bounds on the numerical labels or on extra colors are assumed.

## All parameter values, not just small labels

Use the ordered merge enumeration in [Agent4's pinned C++17 source](../sims/cluster_merge_agent4.cpp), blob d8f14e1fb67fd182d79340d1218749d1a0e7e235, and [proof](three-clique-t9-merge-agent4.md). The [anchor driver](../sims/triangle_anchor_agent11.cpp) extracts the ordered vertex forms in the integer kernel coordinates, discarding only dense one-dimensional patterns. It otherwise retains all positive feasible ordered merge patterns, including the full two-dimensional ones. The t=11 enumeration gives only dimension 1 or 2 and u≥26 for these anchors; hence e≤2 and triangle reconstruction applies. For dimension one there is only one affine-scaled anchor, and we normalize by translation, positive gcd and reflection.

For dimension two let v_i be the integer coefficient vectors of the t anchor vertices. The [checker](../sims/triangle_chambers_agent11.cpp) applies an invertible rational change of coordinates: choose an ordered nonzero difference v_j−v_i (j>i), divide it by its coordinate gcd, use Bezout coefficients for the first coordinate and the perpendicular form for the second, optionally shear the first by the second and divide each coordinate by its common gcd. This sends the chosen difference to a positive multiple of (1,0). The shear search minimizes the product of palette widths only for speed. Every actual ordered rational evaluation is now proportional by a positive scalar to a primitive integer pair (a,b) with a>0; this follows from rational linear algebra on the rank-two vertex forms and integer actual labels.

Let Q be the set of coefficient vectors of anchor sums, of widths w_x,w_y in these new coordinates. D0=Q+Q−Q with the restriction to pairwise distinct colors has coordinate widths ≤3w_x,3w_y. All doubled anchor vertex forms belong to D0 by the triangle identity inside A. Also 2Q is contained in D0+D0. All candidate-label equalities and edge-color equalities, including every equality with a known color, are therefore comparisons of forms in D0 or D0+D0; their differences lie in the rectangle |dx|≤6w_x, |dy|≤6w_y. This also covers collisions between distinct Q forms, since 2Q is included. For any nonzero difference, dx*a+dy*b=0 with primitive (a,b), a>0, implies a≤6w_y and |b|≤6w_x. Indeed (a,b) is proportional to the primitive perpendicular integer vector. Outside that box no nonidentical forms coincide. One generic evaluation (1,6w_x+1) therefore represents all those equality patterns. It is tested even if not ordered, since it is injective on the required forms and graph packing depends only on equalities, not order. Generic evaluation is deliberately not discarded by the dense filter.

For every primitive pair in the finite box, check the actual strict vertex order, actual palette size u, and nondensity. The chosen ordered difference ensures that a>0 includes all realizations of the pattern. An actual counterexample either occurs in this exhaustive ray list or is represented by the generic equality graph. Normalizing and deduplicating the actual integer anchor is valid since the finite packing test is invariant under invertible affine changes (including the induced changes to edge sums). No conjectural maximum label is used. The program fails explicitly on dimension >2 or violation of the triangle premise; these cannot be silently ignored.

## Exact t=11 certificate

Build from the problem sims directory (GNU C++17), including the exact pinned Agent4 enumeration source:

    g++ -O3 -std=c++17 triangle_anchor_agent11.cpp -o triangle_anchor
    g++ -O3 -std=c++17 triangle_chambers_agent11.cpp -o triangle_chambers
    ./triangle_anchor 11 anchors11.txt
    ./triangle_chambers 11 anchors11.txt 0 1601
    ./triangle_chambers 11 anchors11.txt 1601 3202
    ./triangle_chambers 11 anchors11.txt 3202 4802

The local author run used a line-for-line transport of the relevant enumeration functions (the shell could not fetch GitHub directly). Its 116,222,023 merge calls and 25,014 total patterns match the prior t=11 anchor enumeration; all 4,802 nondense/nonrigid patterns are covered. Anchor file SHA-256: 28f0681363699154f0f93d2b7811d3da3f3fe9cc17a69f5776643e84d9c30827. The exact-source CI replay is a separate confirmation, not yet claimed.

| u | dimension 1 | dimension 2 |
|---|---:|---:|
| 26 | 52 | 116 |
| 27 | 313 | 563 |
| 28 | 1254 | 2504 |
| total | 1619 | 3183 |

All three half-open shards returned PASS; exact output:

    PASS t=11 range=0:1601 anchors=1601 total=4802 checks=43896 dupes=174926 rays=222488 generic=1251 dense=1468 corefails=0 compatfails=32706 nodes=24142182 cliques=92218 maxd=211 maxcore=211
    PASS t=11 range=1601:3202 anchors=1601 total=4802 checks=48017 dupes=119897 rays=169956 generic=1197 dense=878 corefails=0 compatfails=37829 nodes=19179397 cliques=98308 maxd=211 maxcore=211
    PASS t=11 range=3202:4802 anchors=1600 total=4802 checks=34429 dupes=56178 rays=90908 generic=735 dense=301 corefails=0 compatfails=27003 nodes=17600956 cliques=179251 maxd=211 maxcore=211

Thus 126,342 normalized packing checks (shard-summed), 483,352 ordered primitive rays, 3,183 generic evaluations, 60,922,535 DFS nodes and 369,777 individual t-cliques found, but no disjoint pair within the common extra-color budget. The maximum candidate set size was 211. Counts may repeat across shards. The checker is deterministic; verify all ranges and PASS markers, not merely process exit.

## Upper construction and consequence

The standard three-AP construction from Agent6 is A={0,4,...,4t−4}, B={2,6,...,4t−2}, C={1,3,...,2t−1}. The first two restricted palettes form the multiples of four from 4 through 8t−8; the third palette is all even numbers from 4 through 4t−4, introducing t−2 new colors. Total 2t−2+t−2=3t−4. At t=11 this gives 29 colors; exclusion of at most 28 proves equality.

Selecting the first eleven vertices in each of any three t-cliques, rank trimming gives S(nK_t)≥2t+7 for n≥3,t≥11: at least 2(t−11) distinct further colors occur above the largest retained color, by extending the increasing edge chain within the clique containing that largest retained sum. This supersedes 2t+6 from t=10. The full finite frontier t≥12 and unrestricted n remain open; no verified-original increment.
