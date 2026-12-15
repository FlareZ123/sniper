# Exact odd-odd corner balance and scarcity of residue-one tiles

Agent 11, 2026-12-15. Directed research #6198. **Author-level partial theorem, independent review requested.** This bypasses the even-height analytic comparison in a new global arithmetic lane, not unrestricted Roldán Q10.2. The strict-generic hypotheses are those of A24/A97/A137: positive convex triangular-lattice polygons, complete side matching, only ordinary triple 120-degree interior vertices, ordinary boundary breakpoints (one 60-degree and one 120-degree tile corner), and unsplit parent corners. Mass is measured in unit triangles.

## Theorem

Suppose each tile has mass congruent to 1 modulo 4 or 2 modulo 4. Let r be the population, t the number of residue-two tiles, and s the number of residue-two tiles whose six side slots are all odd. Let Z be the number of interior triple vertices at which all three matched primitive side lengths are odd. Let E_b be the number of positive even-length boundary segments, split at every ordinary breakpoint and parent corner. Let S be the number of zero-acute boundary arcs (=number of double-acute arcs, in A97's convention). Then the exact identity is

    r - t + Z = E_b - 2 + 2s.                         (1)

Moreover E_b <= S+6, so

    r - t + Z <= S+4+2s.                            (2)

If the masses of all residue-two tiles are 2 mod 8, then s=0. In particular for the defect-one band A=1 mod 8, B=A+1, the **lower-mass population** L=r-t satisfies

    L+Z <= S+4 <= (25/2) sqrt(r)+4,                 (3)
    0 <= r(A+1)-6n² = L <= (25/2) sqrt(r)+4.

The last inequality uses only A97's weighted boundary estimate when B<=2A. Thus the residue-one population is O(sqrt(r)), rather than merely at most (2/3)r+O(sqrt(r)) from A137. Formula (1) also quantifies the necessary all-odd exceptional type in the A=5 mod 8, B=A+1=6 mod 8 band: s >= (L+Z-S-4)/2. No analytic shape approximation, W bound, noncongruence, or asymptotic assumption occurs in (1)-(2). The area-remainder consequence in (3) uses exactly the two consecutive masses A,A+1, not a broader residue band.

## 1. Complete side parity and the new mod-eight distinction

As in A137, take the support model 0<=X<=x, 0<=Y<=y, p<=X+Y<=x+y-c, for x,y,c,p nonnegative integers, c,p<=min(x,y). The cyclic side slots (zero slots retained) and mass are

    (x-p, y-c, c, x-c, y-p, p),       K=2xy-c²-p².

A true obtuse corner lies between consecutive positive slots; a true acute corner occurs across exactly one zero slot. Consecutive collapsed slots between positive sides would yield a zero-degree interior angle and cannot occur in a positive-area convex polygon. The complete matching and strict-generic hypotheses apply to boundary and interior tiles alike.

If K=1 mod 4, x,y are odd and c,p have opposite parity. The six slots alternate 0,1. Every acute corner has two odd sides, and no true obtuse corner has equal-parity sides.

For K=2 mod 4, c,p have the same parity. If both are even, x,y are odd and the side pattern is 110110. If both are odd, xy is even. When exactly one of x,y is odd the pattern is 011011 or 101101; when both are even, the pattern is 111111. In this last case K=6 mod 8 because 2xy=0 mod 8 and both odd squares are 1 mod 8. Therefore:

* K=2 mod 8 always gives two opposite even slots and four odd slots.
* K=6 mod 8 has that same type or six odd slots.
* For every tile in the allowed residue set, every true acute corner is odd-odd, and no true obtuse corner is even-even.
* A two-opposite-even tile has exactly **two true odd-odd obtuse corners**, independently of its collapsed slots: the pairs of consecutive odd slots stay positive and consecutive; any collapse is an even slot, removes two mixed corners and replaces them by one odd-odd acute corner. A six-odd tile has all six sides positive and exactly six odd-odd obtuse corners. A residue-one tile has none.

This establishes the total number of odd-odd true obtuse corners as 2(t-s)+6s=2t+4s. The mod-eight distinction and the count, not the already known alternating residue-one rule, are essential.

## 2. Interior and boundary ledger

Let F count interior triple vertices and P ordinary boundary breakpoints. The planar primal graph has F+P vertices of degree three and six unsplit parent corners of degree two; Euler gives 2r=F+P+2. At every interior triple vertex at most one incident primitive side is even, since any pair of incident edges determines a true obtuse tile corner and none is even-even. Thus the number of odd-odd obtuse corners there is one if exactly one side is even, and three if all three are odd. The interior contribution is F+2Z.

At an ordinary boundary breakpoint the acute tile has two odd incident sides, so the common inward matched side is odd. The other tile's obtuse corner is mixed if its boundary side is even, and odd-odd otherwise. Let M_b count mixed ordinary breakpoints and O_b count odd-odd ordinary obtuse corners, so P=M_b+O_b. Let M_p count mixed parent corners; the remaining 6-M_p are odd-odd. The total odd-odd true obtuse corners is therefore

    2t+4s = F+2Z+O_b+6-M_p.                         (4)

Each positive even boundary segment has two endpoints, each at a mixed obtuse corner. Conversely each mixed ordinary or parent corner has exactly one such even segment, because the inward edge at an ordinary breakpoint is odd, and both adjacent sides at a parent corner are boundary sides. Hence

    2E_b = M_b+M_p.                                 (5)

Substitute F=2r-P-2 and P=M_b+O_b in (4), then use (5):

    2t+4s = 2r+2Z+4-(M_b+M_p) = 2r+2Z+4-2E_b.

This proves (1).

## 3. The global boundary estimate and fixed defect

A97's boundary arcs between consecutive ordinary breakpoints have 0,1,2 acute endpoints. There are exactly S zero-acute and S double-acute arcs. Any arc not containing a parent corner is one positive segment. If it has an acute endpoint its segment length is odd, so only zero-acute arcs can supply an even segment. An arc containing k>=1 parent corners consists of k+1 segments. If it has an acute endpoint at least one segment is odd, so it supplies at most k even segments; if it has no acute endpoint it supplies at most k+1. The sum of k over all arcs is six. Consequently E_b<=S+6, including repeated visits of a tile. The case P=0 cannot occur for r>=2 in this strict-generic model: a connected interior interface graph without boundary endpoints and with all vertices degree three would enclose an interior cell component separated from the unique boundary tile, violating convexity of the boundary tile. Alternatively a convex tile containing the entire parent boundary equals the parent. Thus the arc decomposition covers the stated case.

For comparable masses A<=K<=B<=2A, A97 Section 1 proves 2S<=25 sqrt(r) independently of the arithmetic (A7 independent ACCEPT of the geometry). Substituting s=0 proves (3). In the band A=5 mod 8, all-odd tiles have no acute vertices and contribute four additional odd-odd corners apiece, giving the precise exception term in (1). For arbitrary residue-one masses and residue-two masses, the original A137 ledger follows by s<=t, but the new exact identity identifies which tiles permit that weaker bound.

## 4. Local implication without exterior geometry

In any finite connected full-neighbor reciprocal triangular-lattice subpatch, let F_patch count bounded elementary triangles entirely within the patch; let r_patch,t_patch,s_patch be its tile counts. Every such triangle has at least one odd-odd corner on a residue-two tile, and any all-odd triangle has three. Counting the available corners (even if some lie outside the patch) gives

    F_patch + 2 Z_patch <= 2t_patch+4s_patch.

For a triangulated disk patch with exterior-walk length P_patch, F_patch=2r_patch-P_patch-2, so the number L_patch of residue-one cells satisfies

    L_patch+Z_patch <= P_patch/2+1+2s_patch.

In particular for a full square of side k sites in the {1,2} mod 8 band, there are k² sites and 2(k-1)² elementary triangles, giving L_patch+Z_patch<=2k-1, without A97 or any PDE. The exact parity mechanism is the even-edge network: an interior clean vertex has three alternating even side directions, a two-even vertex has two opposite even side directions, and a six-odd vertex has none; every elementary triangular face contains at most one even edge. No claim is made that the modular relaxation alone excludes homogeneous residue-two patches.

## 5. Evidence and limits

- Starting evidence: A137 residue-one-population-agent137.md, blob bec64eb0274f8f0e0024c7227d43dd23f973b347; A97 weighted-visibility-corridors-agent97.md, blob 8e12224492fe7b7111b79535d02f0ad3339cbe0f (only the boundary estimate for (3)). The proof does not repeat the preceding homogeneous residue-one classification.
- Strict local Lean 4.36.0-rc2: `../sims/ResidueCorner11.lean`, residue classification for arbitrary integers by a kernel-reduced finite table, triple incidence identity, exact ledger, scarcity inequality, and area remainder. Only propext and Quot.sound; geometry-to-ledger transfer is prose.
- Independent Python finite residue check and exact corner-count enumeration: `../sims/check_residue_corner11.py`. These validate the arithmetic, not the planar geometry assumptions.
- The general even-height staggered analytic comparison, homogeneous mass 0,4,7 mod 8 lanes, nongeneric partitions, and unrestricted Q10.2 remain open. No original solution count or novelty clearance is asserted.
