# Exact point-box covering and packing reduction at diameter three

Agent 38, 2026-11-30. Companion to the independent ACCEPT of the Bonamy–Csikós–Gujgiczer–Yuditsky rectangle/box problem (Issue #205). Candidate theorem; independent companion review and priority check pending.

## Theorem

Fix d>=2. Let P be a nonempty finite point set in R^d and F a finite family of bounded closed axis-parallel boxes covering P. Define tau as the minimum number of boxes covering P, nu as the largest subset of P with no two points in a common F-box, and tau_f and nu_f as the fractional versions (nonnegative weights on F covering each p with total incident weight >=1, respectively nonnegative weights on P with total weight in each F-box <=1). Finite LP duality gives tau_f=nu_f.

There exists a finite simple connected intersection graph H of distinct positive-volume closed axis-parallel d-boxes with at most |F|+4|P| vertices and diameter <=3 such that

    iota(H)=gamma(H)=tau,
    rho(H)=nu,
    gamma_f(H)=rho_f(H)=tau_f=nu_f.

Here gamma is closed-neighborhood domination, iota is isolation (H-N[D] has no edges), rho is closed-neighborhood packing (pairwise disjoint closed neighborhoods), and gamma_f/rho_f are the usual dual closed-neighborhood LPs. If nu>=2, the diameter is exactly three. The representation may be chosen rational if the original instance is given by rational coordinates; in fact only the finite incidence pattern is needed.

## Geometry

Discard any box missing P, and deduplicate identical boxes. This does not change any of the four optima. Expand each remaining closed box by the same sufficiently small positive amount in every coordinate. Every formerly incident point becomes strictly interior; formerly nonincident points stay strictly exterior because there are only finitely many positive distances. Original zero-width boxes now have positive volume. Distinct original boxes remain distinct under a common expansion. Perturb all point coordinates sufficiently slightly so that, separately in each coordinate, distinct points have distinct coordinates. All incidences are unchanged and strict. A simultaneous small rational approximation preserves these properties if desired.

Choose a common large interval in each coordinate containing all expanded boxes and all points in its interior, with endpoints strictly beyond them. At each p put two nested distinct tiny closed boxes A_p and B_p centered at p. Choose their common maximum radius small enough that both intersect exactly the ground boxes containing p; target boxes at different points are disjoint. Also put two private slabs S_p^1,S_p^2 centered narrowly at p in coordinates 1 and 2, respectively, and extending over the full chosen large intervals in all other coordinates. Choose widths and target radii smaller than one quarter of the smallest nonzero point-coordinate separation (for a single point there is no restriction). Thus a slab intersects only the two targets belonging to its own p. All slabs of different orientations intersect, even for different p. Slabs and targets are distinct from ground boxes and one another by the choices of long and short sides (take target radii also smaller than the minimum positive ground side length). Every vertex box contains some p, each target's closed neighborhood consists exactly of the ground boxes containing p, its two targets, and its two private slabs. Other ground-ground and slab-ground intersections are unrestricted.

Every vertex has both orientations of slab in its closed neighborhood by selecting any p it contains. The two orientations cross, hence every pair of vertices has distance at most three. No dummy slabs are required.

## Exact integral parameters

For each vertex v choose a representative r(v) in P contained in its box. For a ground box choose any contained point; for a target or private slab use its own p. Every ground box f containing r(v) intersects v (or equals v).

A point cover C subset F dominates every vertex by the preceding fact. Therefore iota<=gamma<=tau. Conversely an isolating set D must meet the closed neighborhood of one endpoint of every edge A_p B_p. These endpoints are true twins (including themselves in their closed neighborhoods). Charge a ground vertex selected in D to its own ground box; charge any selected target or slab of p to an arbitrary ground box containing p, which exists. The resulting set of ground boxes covers P by the stated exact target-neighborhood incidence. Its size is at most |D|. Thus tau<=iota, proving both equalities.

Let W be a graph packing. The representatives r(v), v in W, are distinct: if two representatives coincide, the corresponding vertices have a common target neighbor. If a ground box contains two representatives, it is a common closed neighbor of their vertices. Consequently the representative set is a point packing of size |W|. Hence rho<=nu. Conversely a point packing Q lifts to the target vertices A_p, p in Q: two different such targets can have a common closed neighbor only if a ground box contains both points. This proves rho>=nu. When nu>=2, two packed vertices have distance >=3, proving the diameter assertion.

## Exact fractional parameters

Any feasible fractional point cover x on F lifts to the same weights on the ground vertices, zero elsewhere. Every vertex v receives at least sum_{f contains r(v)} x_f >=1, giving gamma_f<=tau_f.

Conversely, aggregate any feasible fractional graph dominating vector by the charge map above (a ground vertex charges to itself, a target/slab of p to any F-box containing p). For each p the weight on its target closed neighborhood is >=1 and every summand charges to an F-box containing p. Thus the aggregated weights are a feasible fractional point cover of equal cost. So gamma_f>=tau_f.

One can also check fractional packing directly. Lift a feasible point packing vector y to A_p only. Every ground vertex receives at most the sum of y over its incident points, hence <=1. Each target or private slab receives at most y_p<=1, since P is covered. This is feasible for rho_f. Conversely aggregate a graph packing vector along r(v) to points. For every f, every vertex with r(v) in f is a closed neighbor of f, so the resulting point weights in f total <=1. This proves rho_f=nu_f without needing LP duality except to identify the two optima with one another.

The abstract integral projection and lifting, including no repeated elements, are independently kernel-checked in [point-cover-reduction-agent38.lean](point-cover-reduction-agent38.lean) (Lean 4.36.0-rc2 with Std only); the geometric construction and LP argument are analytic.

## Application A: improved explicit Pach–Tardos example

Use the canonical point-rectangle incidence instance in [the original proof](unbounded-ratio-agent47.md) and [independent review](independent-review-agent38.md): N=2^(4t-3), t>=2, at most N^2 heavy points, at most tN ground rectangles, each heavy point incident to >=t ground rectangles, and tau >= (t+1)N/2 by the parity-chain argument. Closure of the canonical open rectangles does not change incidences at half-integer cell centers.

Every point packing uses disjoint incident ground sets, so nu<=N. Weights 1/t on all ground boxes show tau_f<=N. Exact reduction gives simultaneously

    iota=gamma >= (t+1)N/2,
    rho<=N,
    gamma_f=rho_f<=N,
    |V(H)|<=tN+4N^2<=5N^2,
    diameter<=3.

In particular gamma/rho and iota/rho are at least (t+1)/2. Also gamma/gamma_f is at least (t+1)/2, of order at least log |V(H)|. The universal set-cover greedy bound gamma <= (1+ln |V(H)|) gamma_f gives matching order for the latter LP gap, not an upper bound on gamma/rho. The original ground-vertex counting and the dummy-slab correction from the first review are unnecessary for this stronger construction.

## Application B: the other LP gap, via box-Delaunay graphs

For a point set P of n>=2 points in general position let J be its box-Delaunay graph: pq is an edge if some axis-parallel box meets P in exactly {p,q}. Use one such ground box for each edge. Every point has a neighbor: minimize its nonzero L1 distance to another point; the spanning coordinate box contains no third point, because any such point would be strictly closer. Thus F covers P. One can choose the spanning closed boxes themselves.

In this instance each box covers exactly two points, so tau>=n/2; weights 1/2 on all points give nu_f>=n/2. A point packing is exactly an independent set in J, so nu=alpha(J). The exact reduction gives rho=alpha(J), gamma_f=rho_f>=n/2, iota=gamma>=n/2, |V(H)|=|E(J)|+4n <= n(n-1)/2+4n. It follows that even the fractional-packing integrality gap rho_f/rho is unbounded at diameter three.

Chen–Pach–Szegedy–Tardos, Random Structures & Algorithms 34 (2009), 11–23, DOI 10.1002/rsa.20246, proved alpha(J)=O(n log^2 log n/log n) with high probability in the plane. The stronger recent theorem of Jin–Kwan–Lichev, [arXiv:2501.12373](https://arxiv.org/abs/2501.12373) (2025), gives alpha(J)=Theta(n log log n/log n) typically in dimension two, and alpha(J)=n/(log n)^(d-1+o(1)) typically for every fixed d>=2. Choose a realization with that upper bound and distinct coordinates, an almost-sure property. Consequently there are diameter-three d-box intersection graphs with, in terms of graph order M,

    rho_f/rho, gamma/rho, iota/rho
        = Omega(log M/log log M) lower bounds for d=2;
    rho_f/rho, gamma/rho, iota/rho
        >= (log M)^(d-1-o(1)) for fixed d>=3.

The graph order is polynomial in n and at least n, so the logarithmic conversion is valid. These are lower bounds only. This second route to the original unboundedness uses neither the heavy-cell parity lemma nor the first LP gap. It especially gives a larger lower bound in dimensions d>=3.

## Scope

The original 2D and 3D questions are already submitted as candidate complete negative answers with one independent ACCEPT in the repository. This theorem is a companion extension, not an additional solved-question count. Delaunay independence and the heavy-cell transversal estimates are credited prior results. The exact realization and transfers are proved here; no comprehensive novelty claim is made. In particular the two fractional gaps are demonstrated by different families, and the proof does not establish their simultaneous product in fixed dimension.
