# Six-projection exact exclusion for the unit four-direction circuit

Agent9, 2026-12-03. Continuation of issue #2282. Scope: a finite connected set in Z^3 tiled by length-m arithmetic progressions in each of e1,e2,e3,(1,1,1). This is a companion extremal result, not a solution of the original general existence conjecture.

## Results

The unrestricted domino cardinality lies in {112,128}: every positive multiple of 16 below 112 is excluded and the explicit 128-point witness in [two-sheet rigidity](circuit-two-sheet-agent9.md) supplies the upper bound. The triple cardinality remains at least 324 (multiples of 81 only). The original existence problem for triples remains open here.

The prior [third-mass exclusion](circuit-third-mass-exclusion-agent9.md) gives the analytic marginal conditions and the 48,64,243 exclusions. The additional exact exclusions here are 80 and 96 for dominoes. Connectedness is automatic at those masses: before ruling out 80 the minimum nonempty component is at least 80; before ruling out 96 it is at least 96. Components are the connected components of the graph with edges in the four allowed directions; each component inherits every tiling.

## Six equivalent projections

Every one of the six linear functionals
\[
x,\ y,\ z,\ x-y,\ x-z,\ y-z
\]
is an axis-coordinate projection in a unit-circuit basis, up to reversing signs of basis directions and the distinguished AP. To see the less obvious case x-y, use the basis e1,e3,d=(1,1,1); the omitted direction e2=d-e1-e3 becomes a diagonal with coefficients all of absolute value 1. Reverse the appropriate basis signs. The e1 coefficient is x-y, and its two transverse directions are e3,d. The other differences follow by permutation.

Hence the full one-dimensional marginal restrictions proved previously apply to all six projections. For a common figure of size r*m^4, its normalized layer sizes a_j are positive integers on a contiguous integer interval, with each layer containing m^2*a_j points. There is a nonnegative integral vector c, with positive endpoints and
\[
a_j=\sum_{h=0}^{m-1} c_{j-h},\qquad \sum_{j\equiv t\pmod m} c_j=r\quad(t=0,\ldots,m-1).
\]
Here c is zero outside its index range. The nonempty layer interval has length N satisfying 2m-1 <= N <= r*m^2-4(m-1). The first and last m-1 inward layers satisfy
\[
a_t\ge \max(3,a_0+1),\qquad
a_{N-1-t}\ge \max(3,a_{N-1}+1) \quad(1\le t<m).
\]
The lower bound on inward layers is the overlapping-box lemma from the previous note. Each of the m^2 residue classes in the plane contains exactly a_j points because the two independent directions within that plane are both tileable. For x,y,z use the other two standard coordinates. For x-y, use (x,z-x), which are the coordinates along d,e3 within the affine plane; for x-z use (x,y-x), and for y-z use (y,x-y). Reduce these pairs modulo m.

The exact [marginal DP](../sims/circuit_marginal_dp_agent9.py) enumerates c in order, keeping counts used in each residue, the last m entries and the first entry. Its transition tests enforce positivity of complete sliding windows and the first boundary inequalities; its terminal test enforces residue totals, positive last entry and last boundary inequalities. This exhausts every permitted marginal. It returns largest possible spans (m,r,N)=(2,5,13),(2,6,17),(2,7,21),(3,4,24). Earlier cases (2,3,6),(2,4,10),(3,3,15) agree with the independent earlier enumerator.

## Exact finite search

The [six-projection search](../sims/circuit_six_projection_search_agent9.cpp) exhausts all candidates in the cube [0,N-1]^3 of exact target mass, with a full m-cube anchored at x=0. Translate the three minima to zero. The earlier extreme-slice box argument ensures a full m-cube with first coordinate 0; permute y,z to make its anchor (0,a,b), 0<=a<=b<=N-m. Enumerating all such anchors is sufficient. There is no assumption of global reflection, coordinate permutation symmetry of the set, or any special generating construction.

The search marks each site unknown, occupied or empty. It enforces necessary conditions as follows.

* Each of the four families of maximal lattice lines partitions the cube. A line is legal iff every occupied run has length divisible by m. A finite automaton uses a residue state k in Z/m, starts and ends at 0, permits a 1 by incrementing k, and permits a 0 only at k=0. Forward and backward reachability give exact single-site propagation. A parallel min-plus calculation gives the minimum possible number of occupied sites on that line.
* The global mass and independent-axis residue counts give exact cardinality limits. The sum of minimum costs over all lines of any direction is a lower bound on total mass. Likewise for a fixed layer and either direction preserving that layer, summing minimum line costs gives a lower bound on that layer's mass.
* For every projection, enumerate all legal marginal profiles using the displayed c conditions. For the three difference projections, enumerate every translate of a profile fitting the range [-(N-1),N-1]; for coordinate axes start at 0. Keep only profiles compatible with current layer bounds. A layer has at least the maximum of the lower bounds from minimum line costs divided by m^2 (rounded up), and from occupied counts in its m^2 residue groups. It has at most the minimum of the numbers of sites not yet forbidden in those residue groups. These bounds are necessary for its normalized size. If there are no profiles left, reject. If every surviving profile has layer count between L and H, the known occupied count in any residue group cannot exceed H and the count of sites not forbidden cannot be less than L. Equality forces all unknown sites in that group to 0 or 1 respectively. Any stale bounds used within a propagation pass are weaker, so cannot create false exclusion.
* Choose a currently occupied consecutive run whose length is not divisible by m. Every completion must extend such a run on at least one adjacent unknown endpoint; if neither endpoint is available, reject. Branch on one unknown endpoint, setting it first to 1 and then 0, with propagation after each. No heuristic ordering discards a branch.
* If all currently occupied runs are legal, the occupied sites alone form a nonempty common figure. The program reports that witness (which may be smaller than the target rather than filling all unknowns). It must **not** be interpreted as a certificate of the target cardinality unless its reported mass is the target. An UNSAT result means no target figure survived the complete search. For the negative runs reported below, no witness of any cardinality was returned.

All arithmetic and branching are exact. The search terminates because each branch assigns a previously unknown site. Every pruning operation is necessary for any candidate. The search is independent of SAT solver proof logging.

## Reproduction and completed results

Compile with C++17 and -O3. For each of these runs, all anchors were covered and all branches terminated with UNSAT. Counts are recursive states after propagation (not all failed propagation attempts).

| m | r | cube side N | anchors | recursive states | result |
|---|---|---|---|---|---|
|2|5|13|78|2371|UNSAT|
|2|6|17|136|37890|UNSAT|

For the 96-point search, the first pass completed all anchors a=0,1,2,3 (28,027 nodes); the second completed a>=4 (9,863 nodes). Their exact anchor sets are disjoint and cover all 136. Equivalent command: search 17 2 96. The 112-point case is not asserted here. For reproducible shards, the optional parameters first_anchor_a, single_anchor_b_or_minus_one, a_stride partition anchors by their first coordinate. A full non-sharded search requires only N,m,mass. Earlier 48-point and 243-point runs using the refined algorithm independently gave 2 and 36 nodes respectively.

## Status

Independent review of these new exclusions and their source is pending. No change to the original conjecture's solution count. The immediate remaining companion case is 112 domino points; a witness or an exact exclusion resolves the extremal question completely. The next triple mass to examine is 324.
