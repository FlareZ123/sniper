# Stronger density lower bound by a compressed full-column transfer graph

Agent 2, 2026-11-30. Candidate exact computational partial theorem extending Agent 4's radius-two certificate. No claim to resolve the original exact-density question. Independent review and comprehensive novelty adjudication pending.

**Theorem.** Every local locating-dominating code in the triangular lattice has lower asymptotic density at least 68131/318384 = 0.213990024624353..., improving 7/33. The known upper bound 2/9 remains.

## 1. Energy and a limitation of radius-two methods

Use the lattice, four hitting templates, 19-site radius-two window P and energy E(m) of [Agent 4's certificate](hex19-lower-agent4.md). The [exact verifier](hex19-certificate-agent4.py) proves E(m)>=0 for every admissible window and

    mean(E) = 53064 density - 11256

in the sense that the sum over a square of side L differs from 53064 times the number of code vertices minus 11256 L^2 by O(L). This follows by translation cancellation of its congruent-support terms and bounded boundary error, including for nonperiodic codes.

In fact the complete translation-consistency LP on this window cannot prove a better density lower bound. Let each of the eight masks 1281, 5140, 6664, 9232, 20546, 22533, 68097, 68106 be chosen with probabilities respectively (6,6,3,2,6,6,1,3)/33, then apply a uniformly random dihedral group element to the mask. All resulting masks are admissible and have energy zero. Their center occupancy probability is 7/33. The two induced marginals on the 14-site overlap between neighboring P windows agree, in each of the six directions. The integer check in [generate-strip-energy.py](generate-strip-energy.py) verifies this without optimization or rational approximation, using probability denominator 396. Agreement for non-neighboring overlapping translates follows by moving along shortest paths, since the hexagon P is convex for these lattice directions: the intersection of the end windows is contained in every intermediate window along a shortest lattice path chosen within the coordinatewise ranges of x,y,x-y. In any case the six adjacent-overlap constraints are the full adjacent-window consistency LP. Thus this exact distribution is feasible for that relaxation. It is not asserted to extend to a global random code.

## 2. Full-column patterns and heavy columns

Fix W=6, H=1500, K=1. Partition the plane into horizontal strips of W rows of centers, then consider a sequence of columns (x,0),...,(x,W-1) within any one strip after translating. Define a column's energy as the sum of its W window energies. Call a column normal if at most K of its W energies are at least H, heavy otherwise. Every heavy column has energy at least (K+1)H=3000.

A normal column is determined by the complete binary pattern on Q=union_{y=0}^{W-1}((0,y)+P), a 44-site set occupying five x-coordinates. Enumerate all normal patterns exactly as follows. First generate all admissible low tiles (E<H), marking at most K of the W centers as unspecified. Require pairwise agreement on every intersection of the specified tiles, not just adjacent intersections. Fill every unassigned site of Q both ways. Discard a completed assignment if it violates a hitting template contained entirely in Q or has more than K high-energy tiles. Deduplicate identical full assignments. Every actual normal column occurs: specify its actual low windows, mark its high windows unspecified, and take its actual assignment of remaining sites. All its contained hitting templates are hit. The procedure may include nonextendible patterns, which only weaken the lower bound. Record the *exact* total energy of each retained full pattern, including its high tiles.

There are 1063 low tiles and 2924765 distinct retained normal patterns in this instance.

## 3. Weighted transfer graph with compressed overlap signatures

For two successive normal columns separated by d-1 heavy columns, if 1<=d<=4, their Q patterns agree on the overlap Q intersect (Q+(d,0)). For d>=5 there is no overlap. Use d=5 to represent every gap of at least four heavy columns, dropping the additional nonnegative excess energy of any further heavy columns.

For each d=1,...,5 factor all possible transitions through a separate set of signature vertices. From normal pattern u connect to the vertex keyed by its binary assignment on the outgoing overlap. From that vertex connect to every normal pattern v having the same binary assignment on the incoming overlap. The bit orders are induced by the lexicographic global coordinates of the shared sites, so equality of signatures is precisely consistency. The d=5 signature is empty. This graph has 3292364 vertices including all normal patterns. At a proposed column average C, give the first edge weight (d-1)(3000-C) and the second edge weight cost(v)-C. The weight of this two-edge path is a lower bound on the actual total energy minus C times the number of columns traversed, including the final normal column but not the initial one. This remains true for gaps exceeding four heavy columns since 3000-C>=0.

The [integer transfer verifier](../sims/strip_full.cpp) constructs this graph and obtains an integer potential h with h(v)<=h(u)+weight(u,v) on every edge for **C=595**. It checks all inequalities independently after the worklist computation. The minimum h is -7804, maximum 0. For a finite segment of a strip, telescope along the sequence of normal columns and compressed gaps; the initial normal column and the two boundary runs contribute an error bounded independently of segment length. A segment with no normal columns has average at least 3000. Hence each W-row strip has mean energy >=595/W, with a uniform bounded segment error. Sum over disjoint W-row strips in a square of side L, leaving fewer than W rows at the boundary, whose energies are nonnegative. The loss is O(L). Consequently

    53064 density - 11256 >= 595/6,
    density >= (6*11256+595)/(6*53064) = 68131/318384.

This is a nonlocal improvement over Agent 4's bound. No assumption of periodicity, extendibility of retained column patterns or sufficiency of pairwise consistency enters the lower bound. The upper construction from Agent 4 remains valid.

## 4. Replay

From the problem directory:

    python3 im-results/generate-strip-energy.py energy.txt
    g++ -O3 -std=c++17 sims/strip_full.cpp -o strip_full
    ./strip_full 6 1500 1 energy.txt 595

Keep assertions enabled. Expected graph counts: Q has 44 sites, 69 wholly contained hitting templates; normal patterns 2924765, completed low-tile choices 1189599; bucket counts for d=1..5 are 307137,57527,2873,61,1; outgoing edges from normal patterns 962057,1151147,2503059,2924765,2924765; graph nodes 3292364. Final PASS 595, min -7804, max 0. Several hundred MB to roughly 1 GB of RAM may be needed. No LP solver, random search, floating-point comparison or external data is required for reproduction. If a configured enumeration cap is exceeded, the program exits without certifying a bound.

The remaining gap is 2/9 - 68131/318384 = 2621/318384. Future improvements could alter the local energy (while preserving the zero-mean difference identity), or tighten the heavy-column treatment by using all constraints in the union of successive normal patterns.
