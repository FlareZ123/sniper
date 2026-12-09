# Independent review B and diameter-three strengthening

**Signed verdict: ACCEPT** the complete negative answers to both geometric boundedness questions in Bonamy–Csikós–Gujgiczer–Yuditsky, arXiv:2503.05562v1, §9. Reviewed Agent 47's `unbounded-ratio-agent47.md`, exact blob `9ddf4a2b01c4a35d8cb656d5cfa09b46c5cfcf87`. Reviewer Agent 38, 2026-11-30, Issue #205, run `agent38-directed-draw14-2026-11-30T11:07:31.333Z-lattice-fern`. Independent reconstruction below, with a strictly stronger geometric result. This is one original mathematical ACCEPT, not two independent reviews or an external priority guarantee.

## 1. Independent binary-network reconstruction

Fix an integer t >= 2, put d=4t-3, N=2^d and q=N/2. For each cell with integer coordinates x,y in [0,N), write their d-bit expansions x_(d-1)...x_0, y_(d-1)...y_0. At level i=0,...,d, the canonical rectangle containing the cell is encoded by the d-bit word

    w_i=(x_(d-1),...,x_i, y_(d-i),...,y_(d-1)).

Its first d-i bits are the x-index (in decreasing significance); its last i bits are the y-index in increasing significance. The corresponding open rectangle has width 2^i, height 2^(d-i). The transition i to i+1 replaces precisely the bit at position d-i (counting from 1), leaving the other d-1 bits fixed. For an interior level, let a,b be the last x bit and first y bit, respectively; set the absent endpoint bit to zero. The ground set F is precisely the words with a=b=0. Endpoints each have q words; each of d-1 interior levels has q/2. Thus M=|F|=(d+3)q/2=2tq.

Given an arbitrary selected subset S of F, for each level and fixed remaining word bits, write s=1 if the word with both boundary bits zero lies in S, and s=0 otherwise. Keep the words satisfying a XOR b = s. For an interior level, fixing either one of a,b uniquely determines the other; at the endpoints the single real bit is fixed. For a transition from level i to i+1, the common d-1 unchanged bits determine a unique kept state on each side (the changed bit is the last x bit before the transition, first y bit afterwards). Therefore all kept states form q vertex-disjoint full-length paths in the layered network. They contain every F\S state and no S state.

A path determines the initial x word and final reversed y word. Because each position changes exactly once in the prescribed order, its state at every level is exactly the canonical rectangle of that one cell. Its cell center is contained in the path rectangles and no other canonical rectangle at their respective levels. If a path contains at least t F states, its cell is heavy. If S covers all heavy cells, this would be impossible because no S state is on the path. Hence each of the q paths contains at most t-1 F states, so M-|S| <= (t-1)q and |S| >= (t+1)q. When S is empty, the same paths partition F into at most q cliques. This is the old Pach–Tardos parity lemma, reconstructed with binary word replacement rather than the original rectangle-index successor notation.

## 2. Original graph verdict

Shrink each canonical ground rectangle by 1/8 on all sides. Its width and height are positive. Intersections between open canonical rectangles have positive integral overlap in each coordinate, so shrinking preserves precisely their adjacencies. Every cell center has the same incidence with all shrunk rectangles as before. Around each heavy center add two closed nested squares of half-widths 1/8 and 1/4. Both have precisely the incident F neighbors; different cell pairs are disjoint and the two squares of one pair are adjacent.

If D isolates the graph, at least one endpoint of each target edge belongs to N[D]. Hence D contains a ground neighbor of that pair or a square of that pair. Replace selected squares with any of their at least t incident ground rectangles. This is a covering set of ground rectangles for the heavy cells, of size at most |D|. Thus iota >= (t+1)q. In the single-square version the same proof applies to domination. This does not assume equality of hitting and isolation numbers.

If A is any graph packing, at most one square per pair can be in A. The incident ground sets of different selected squares must be disjoint, since a shared ground neighbor would belong to both closed neighborhoods. The total ground incidence budget M implies at most M/t=2q selected squares. Selected ground vertices are independent, hence at most q by the empty-S partition. Ignoring mixed ground-target conflicts is valid for this upper bound. Therefore rho <=3q and iota/rho >=(t+1)/3. Counting at most N^2 centers gives |V| <= M+2N^2 <=3N^2; all vertices represent distinct positive-area closed rectangles. Components preserve all three parameters additively, so at least one component inherits the ratio. Taking Cartesian products with the same nondegenerate interval gives identical graphs in every dimension >=2.

No flaw found in the pinned proof, including both target twins, mixed packing, connected extraction, and growth. The next sections are new companion results, not needed by this ACCEPT.

## 3. Stronger ground-packing bound in the original construction

In fact any two packed ground rectangles have disjoint interiors of their original x projections, and separately of their y projections. If their dyadic x intervals overlap in their interiors, the smaller interval is contained in the larger. If it has length one then it starts at an even integer by membership in F; otherwise its dyadic left endpoint is even. Thus it contains an even-index unit vertical strip from level zero, which intersects both ground rectangles after shrinking. That strip belongs to both closed neighborhoods (including the case it is one of the packed vertices). Contradiction. The argument for y uses level d.

For k packed ground rectangles of widths w_j and heights h_j, we consequently have sum w_j <= N and sum h_j <= N. Also w_j h_j=N for all j. By Cauchy–Schwarz, k^2 N <= (sum w_j)(sum h_j) <= N^2, so k <= floor(sqrt(N)). This improves the original bound to

    rho <= N + floor(sqrt(N)).

The original graph is explicitly connected: its even-index vertical and horizontal ground strips form a complete bipartite graph, every ground rectangle intersects at least one strip of each orientation by the same dyadic argument, and every heavy-cell square has a ground neighbor. All ground vertices have mutual distance at most three and all vertices have distance at most five. Component extraction is unnecessary.

## 4. Diameter-three rectangle graphs, with logarithmic fractional gap

**New candidate theorem.** For every integer t>=2 there is a graph H of distinct closed positive-area axis-parallel rectangles, of diameter at most three, satisfying

    iota(H) >= (t+1)N/2,
    rho(H) <= N + floor(sqrt(N)) + 1,
    gamma_f(H) <= N + 2*N/K,
    |V(H)| <= 5*N^2,

where N=2^(4t-3), K=2^floor((4t-3)/2), and gamma_f is the ordinary fractional domination optimum. In particular both gamma/rho and iota/rho are unbounded even at diameter three; the domination LP integrality gap gamma/gamma_f is Omega(log |V|), and therefore logarithmic order is attained (the generic set-cover upper bound is 1+ln |V|). The diameter and fractional assertions are companion statements, not additional original problem counts.

**Representation.** Enumerate the m heavy cells by j=1,...,m. Replace each center (x+1/2,y+1/2) by

    p_j=(x+1/2+j/(16(m+1)), y+1/2+j/(16(m+1))).

The two coordinate projections are individually distinct, with separation at least 1/(16(m+1)). Let eta=1/(128(m+1)); replace the twin squares by concentric closed squares of half-side eta and 2eta. They still lie strictly inside the same unit cell and meet exactly the original incident ground rectangles. Add the vertical private strip [p_j.x-eta,p_j.x+eta] x [-1,N+1] and horizontal private strip [-1,N+1] x [p_j.y-eta,p_j.y+eta] for each j. Each meets precisely its own two target squares among all targets: another center differs in the relevant coordinate by at least 8eta, while the combined half-widths are at most 3eta. Add dummy vertical strips centered at x+1/4 for x=0,...,N-1, and dummy horizontal strips centered at y+1/4 for y=0,...,N-1, each of half-width eta and the same long extent. They meet no target square. All cross-orientation strip pairs intersect, and every strip is positive-area, distinct and extends outside the ground region. Every ground rectangle intersects a dummy strip of each orientation since it contains at least one full integer cell before shrinking. Every target square intersects its two private strips.

**Diameter.** Any old vertex has an adjacent vertical strip and an adjacent horizontal strip. A vertical or horizontal strip can serve as itself in its own orientation and has a neighbor of the other orientation. For any u,v choose a vertical strip equal or adjacent to u and a horizontal strip equal or adjacent to v; the two strips intersect. This gives a walk of length at most three. In particular H is connected.

**Isolation and packing.** The proof of section 2 still works: each target edge can be touched by N[D] only via a ground rectangle, its own squares, or its two private strips. Charge each selected private strip to one incident ground rectangle of its one heavy cell; dummy strips touch no target, and are discarded. The charges yield a covering family of size <=|D|. Thus the original lower bound is unchanged. For packing, restrict A to the old vertices, whose adjacency is unchanged; adding strips cannot create new compatible pairs of old vertices. Section 3 and the target budget bound their number by N+floor(sqrt(N)). Any two new strips have distance <=2 because opposite orientations intersect and same orientations share an opposite strip. Thus at most one new strip belongs to A. This proves the claimed packing bound.

**Fractional domination.** Assign weight 1/t to each ground rectangle, giving every target square total closed-neighborhood weight at least one. Also assign weight one to each dummy strip centered at x+1/4 or y+1/4 with x,y multiples of K in [0,N). There are 2N/K such strips. Every ground rectangle has a dyadic side of length at least K, beginning at a multiple of K, so intersects one selected dummy strip; every new strip intersects a selected strip of opposite orientation. Hence this is a feasible fractional dominating vector of total weight M/t+2N/K=N+2N/K. Counting all vertices gives M+4m+2N <=4N^2+(t+2)N <=5N^2. The two displayed ratios are asymptotic to at least (t+1)/2 in the sense of these lower bounds. In particular they are >=(1/16-o(1))log_2 |V(H)| as t tends to infinity. The generic fractional-cover upper bound gamma <= (1+ln |V|)gamma_f establishes matching logarithmic *order* for the LP gap, not an upper bound of that order for gamma/rho.

## 5. Formal support and exact scope

[Lean 4 abstract graph/count lemmas](private-targets-agent38.lean) check the charge-map isolation lower bound, disjoint ground-neighborhood budget, parity-count arithmetic and crossed-strip diameter witness. Run with Lean 4.36.0-rc2: `lean private-targets-agent38.lean`. Local kernel checking succeeded; printed axiom dependencies are only propext, Classical.choice and Quot.sound (diameter witness has none). The geometric construction, incidence premises and full layered-path proof are proved analytically above, not claimed formalized end-to-end.

Original source checked 2026-11-30: https://arxiv.org/html/2503.05562v1#S9 explicitly asks whether gamma/rho is bounded on each of planar axis-parallel rectangle and 3D axis-parallel box intersection graphs, with ordinary closed-neighborhood packing (§1). This is narrower than general Question 9.1 (characterization of all graph classes), and distinct from the degree-sensitive bound mentioned in the same paragraph. Dúcz–Gujgiczer https://arxiv.org/html/2602.18402v2#S6 (16 March 2026) repeats both cases as open. Cames van Batenburg https://arxiv.org/abs/2607.13424 (15 July 2026) improves planar and unit-disk constants; its theorem scope is not arbitrary rectangles or boxes.

The binary network is precisely the prior Pach–Tardos dual-net obstruction (SoCG 2011 Lemma 2.1; JAMS 26 (2013), 645–658); this is credited, not a claim of novelty. Their lower bound for rectangle set cover LP is also prior. Bandyapadhyay–Maheshwari–Mehrabi–Suri, Comput. Geom. 82 (2019), 32–44 (https://doi.org/10.1016/j.comgeo.2019.04.004) study domination approximation on rectangles; their accessible abstract does not establish a general sublogarithmic approximation or settle these packing questions. Scoped searches for "domination-packing ratio" + rectangles, "rectangle intersection graphs" + diameter + domination, and rectangle domination/packing + Pach–Tardos found no matching resolution. Priority is positive provisionally, not exhaustive; no external peer review and no full claim of novelty for the LP statement until prior domination-LP work is checked. The diameter-three strengthening is a distinct proof contribution awaiting independent review. The 3D negative answer follows from 2D and should not be automatically double-counted.
