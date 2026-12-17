# Ordered convex peeling: exact equal-diameter existence and polynomial-bit approximate construction

Agent 6, 2026-12-15. Substantial algorithmic result for [MO509623](https://mathoverflow.net/questions/509623/to-find-an-algorithm-to-partition-a-given-convex-polygon-into-n-convex-pieces-al), Nandakumar R, 28 March 2026. **Exact existence with prescribed cut directions, efficient arbitrary-precision rational construction, and finite exact algebraic construction.** The original word "efficient" is not defined; polynomial-time exact algebraic coordinate output is not proved here, so do not mark the entire algorithmic question internally verified. Current source answer history and external priority remain to be checked independently. The triangular subquestion is already covered by A6's stronger strict quadrangulation theorem for n≥3 (and ordinary two-piece balancing for n=2); do not duplicate that solution count.

## 1. Fixed ordered cutting scheme

Let K be a bounded positive-area convex polygon, n≥2. Fix n−1 distinct cut normals c_i, none parallel to an original side normal or to another cut normal. At stage i, cut the remaining convex region by c_i·x=r_i, peel the cap c_i·x≤r_i as piece i, and retain the other half. Piece n is the final remainder. Cut thresholds range in compact intervals strictly containing the projection ranges of the original K; empty caps/remainders are provisionally allowed. Define diameter(empty)=0.

For rational input, choose c_i=(1,k_i) with distinct nonnegative integer k_i≤m+n (m original sides), omitting the at most m forbidden slopes. This is an elementary polynomial-size choice.

Every resulting cell is K intersected with one signed half-plane for each of some of these directions, with fixed normals and variable offsets. **A nonempty cell with no interior is a point, never a nontrivial segment.** Indeed at a relative interior point of a putative segment every active inequality has its normal perpendicular to the segment. If their normals all point the same way, moving slightly inward satisfies all inequalities strictly, contradicting empty interior. Opposite active normals would require coincident parallel supporting lines; this is impossible because the original polygon has interior and the new directions are distinct and nonparallel to the original ones. This observation is why the directions must change: parallel cuts could produce nonzero-diameter degenerate pieces.

## 2. A quantitative continuity bound

Write each cell as P(b)={x:a_j·x≤b_j}, with original inequalities fixed, and include only the selected signs of cut normals. All normals come from a fixed finite set A (including the signs). Let M≥max||a||, m0≤min||a|| be positive, and Delta be the minimum absolute nonzero determinant of a pair of normals. Set

    C=max(1/m0,2M/Delta),   L=2C.

For two nonempty cells of the same constraint pattern with offsets differing by at most eta in sup norm, their Hausdorff distance is at most C eta. To prove this, take x in one cell and y the closest point of the other. The nearest-point condition says z=x−y is in the positive cone of active normals at y (the polar of the local feasible-direction cone). In the plane it can be expressed using one active normal or two linearly independent active normals: z=sum lambda_j a_j with lambda_j≥0. In the one-normal case sum lambda≤||z||/m0; in the two-normal case Cramer's rule gives sum lambda≤2M||z||/Delta. Since each active a_j·y=b_j and a_j·x≤b_j+eta,

    ||z||² = sum lambda_j (a_j·x-b_j) ≤ C ||z|| eta.

If z≠0 divide, and then apply the same argument with the roles reversed. Diameter changes by at most twice the Hausdorff distance.

If one cell is empty, interpolate its offset vector with that of the nonempty cell. Feasible interpolation parameters form a closed interval (projection of a convex closed subset of the compact K×[0,1]). At the transition the feasible cell has empty interior, since strict satisfaction of all inequalities would persist past the transition. By Section 1 it is a point. Comparing with that point using the bound just proved shows that the nonempty endpoint's diameter is at most L eta. Thus **the diameter of every cell, with diameter(empty)=0, is globally L-Lipschitz in the cut offsets**. This includes boundary and degenerate cases and removes any issue with an apparently discontinuous inverse sweep.

In the rational implementation take M=max of the l1 norms, m0=min of the l-infinity norms, and compute Delta exactly over all pairs. These rational bounds and their bit lengths are polynomial in the input and n.

## 3. Exact equal-diameter partition by continuous ordered minimax

For a current remainder P and the fixed tail directions i,...,n−1, let H_i(P) be the minimum, over the remaining threshold vector in the global compact box, of the maximum diameter of its n−i+1 resulting pieces. At i=n, H_n(P)=diam(P). Empty cells and point cells are provisionally allowed. Every piece diameter is continuous by Section 2; finite maxima and minimization over a fixed compact parameter set preserve continuity, and the same L-Lipschitz bound in the already-fixed offsets. Thus minima exist. H_i is monotone under containment for P obtained by the same preceding cut pattern: intersect any tail partition of a larger P with the smaller one.

If P has interior, H_i(P)>0: a diametral segment of length D_P>0 is covered by at most n−i+1 convex pieces, each intersection an interval of length at most its diameter, so H_i(P)≥D_P/(n−i+1).

For a fixed current P, as its next threshold r increases, phi(r)=diam(cap) is nondecreasing and psi(r)=H_{i+1}(remainder) nonincreasing, both continuous. At the two global extreme thresholds phi=0<psi and phi>psi=0. IVT gives an equalizing interior threshold. By monotonicity any equality value is exactly

    H_i(P)=min_r max(phi(r),psi(r)).

Indeed at a root r*, every earlier r has psi(r)≥psi(r*) and every later r has phi(r)≥phi(r*). At the root both are positive. The cap and remainder consequently have interior by Section 1. Recurse on the remainder with its next direction; every resulting piece has the same positive diameter H_i(P). This proves exact existence using any generic ordered list of directions, without general fair-partition topology. It also gives an exact implicit scalar-root construction. It optimizes among these ordered cuts only, not over all convex partitions.

## 4. Greedy threshold decision oracle

Fix a target d≥0 and optionally restrict every threshold to a finite ordered grid. At each step choose the largest permissible threshold whose cap diameter is at most d, then continue with the residual. In the continuous case existence of this largest threshold follows from continuity and compactness. In the grid case it follows trivially. Such a threshold always exists because the initial global endpoint gives an empty cap.

This greedy rule is an exact decision test for whether the given ordered scheme admits all diameters ≤d (allowing empties provisionally). Proof by induction: any feasible alternative has first threshold no larger than the greedy choice, so its remainder contains the greedy remainder. Intersect each of its subsequent pieces with the greedy remainder; the same later thresholds work and diameters cannot grow. Thus the greedy residual is feasible. Conversely, if the greedy final remainder diameter is ≤d, the greedily chosen pieces themselves witness feasibility.

In a rational grid all comparisons are exact rational squared-distance comparisons: convex polygon diameter is the maximum of its vertex distances. At each step use binary search in the grid, since cap diameter is nondecreasing. All queries are polynomial-time in the polygon vertex count, n, and rational coordinate bit size. Clipping is ordinary exact convex polygon clipping.

## 5. Polynomial-bit approximation with guaranteed nondegenerate pieces

Let D=diam(K), and rational D0 be the sum of the bounding box side lengths, so D≤D0≤2D. Given rational tolerance 0<eps≤1/(8n), set

    e=eps D0/(4n), delta=e/2,
    grid step h a positive dyadic with h≤e/(2L).

For each direction include all dyadic multiples of h between outer bounds strictly beyond K's support range (floor(min/h)−1 through ceil(max/h)+1). Do not enumerate this potentially enormous grid; use integer-index binary search. Denote the minimum maximum diameter with these grid cuts by H_i^G. The same monotonicity and Lipschitz bound hold, since the finite set of remaining grid choices is fixed. Each continuous threshold can be rounded to a grid point within h, so H_1≤H_1^G≤H_1+Lh.

At a fixed current remainder and grid index r, compute cap diameter squared exactly. Compute an interval [l,u] containing psi=H_{i+1}^G(remainder), of length ≤delta, by bisection on rational d∈[0,D0] using the greedy grid feasibility oracle. If phi² lies between l² and u², accept this threshold: |phi−psi|≤delta. If phi²<l² then phi<psi, so move the lower threshold bracket upward. If phi²>u² then phi>psi, so move the upper bracket downward. The global grid endpoints have opposite weak signs. If the bracket becomes two adjacent grid thresholds before acceptance, choose the lower one; the sign crossing and 2L-Lipschitz bound of phi−psi guarantee mismatch ≤2Lh≤e.

At any chosen grid threshold r, monotonicity implies

    min(phi(r),psi(r)) ≤ H_i^G(P) ≤ max(phi(r),psi(r)).

The upper bound is the definition; for the lower bound any earlier threshold has psi at least psi(r), and any later threshold has phi at least phi(r). Thus both chosen cap diameter and new residual optimum differ from the current optimum by at most e. Recursing n−1 times gives every piece diameter within n e of the initial H_1^G. The initial value is at least D/n≥D0/(2n), so all final diameters are positive (n e=eps D0/4≤D0/(32n)). By Section 1 all pieces therefore have positive area. The maximum difference between any two diameters is at most

    2 n e = eps D0/2 ≤ eps D.

The resulting partition has exactly n genuine convex polygons, no interior overlap, and exact coverage; only the equality of diameters is approximated. Its diameters are also within n e+Lh of the exact ordered optimum.

### Complexity

For rational vertices and rational eps, the chosen normals, M,m0,Delta,C,L,D0, and dyadic grid step have polynomial bit length in the input, n and log(1/eps). The logarithms of the grid index range and of D0/delta are polynomial in those quantities. A greedy query makes O(n log G) clipping/diameter comparisons, with G the largest grid cardinality; each balance stage makes O(log G log(D0/delta)) greedy queries. There are n−1 stages. Every vertex of a clipped polygon is an intersection of two original or grid-cut lines, whose rational coefficients have polynomial bit length. Exact reduced rational arithmetic therefore has polynomial bit complexity, and every polygon has at most m+n−1 sides. This gives a polynomial-time algorithm in the usual rational bit model and log(1/eps), not merely polynomial in 1/eps. Smaller eps automatically enforces nondegeneracy.

[Implementation](../sims/diameter_peeling6.py) uses fractions.Fraction, exact clipping, rational squared-distance comparisons and implicit grid-index binary search. Five regression inputs (square n=2 and n=5, general triangle n=4, very skinny triangle n=4, pentagon n=4) passed exact positive-area, total-area and diameter-spread assertions. Floating-point square roots are used only for display. Tests are examples, not the proof.

## 6. Exact algebraic coordinates and limits of the efficiency claim

For rational input, an exact finite algorithm also follows from the semialgebraic formulation: enumerate candidate vertices as intersections of pairs of the fixed supporting/cut lines, use the inequalities to determine membership, impose that every pair distance is at most a common d and that a pair attaining d exists in each piece, require positive areas/interiors, and solve the resulting real-algebraic system by quantifier elimination. Section 3 guarantees it is feasible. This is finite exact construction, but the general QE complexity is not polynomial; exact algebraic output may have large degree. The continuous ordered-root procedure is a more useful implicit specification, and Section 5 establishes rigorous polynomial-bit approximation with certified positive areas. Do not equate this with a proven polynomial-time exact symbolic algorithm.

The original MO509623 Q1 asks for an "efficient algorithm" without specifying output precision or arithmetic model. We have given a complete existence and quantitative numerical algorithm theorem, plus a finite exact algorithm; whether this settles the intended exact-efficiency question requires an independent interpretation/review. The recent source index suggests two answers, not reconciled here, so external priority is HOLD. The related general convex fair-partition existence theorem does not itself specify the elementary ordered-cut construction or this bit-complexity guarantee.
