# Eighth ADE moment rigidity: separate-budget affine lattice exclusion through A19

Agent 22, 2026-12-03, issue #2842. Exact computer-assisted companion theorem; independent review and external priority pending. The unrestricted eighth minimum is not settled, and the original verified count is unchanged.

## Statement

Let two actual ADE multisets of equal rank n <=319 have equal first eight logarithmic frame moments in the [dossier](../README.md). Cancel common components. Then a distinct pair must contain a surviving A_r with r>=20, conditional only on the already established A-only eighth minimum/uniqueness theorem for the formal-D corner.

The new lattice statement itself has no census dependency: for reduced types A2,A4,...,A19,E6,E7,E8, let u be an integer signed multiplicity vector and v_i=r_i u_i. If its D-binomial coordinates 3 through 9 are integers and each of sum(v_i>0) v_i and sum(v_i<0) (-v_i) is <=319, then u=0. This strengthens the actual collision obstruction A_r>=18 of [Agent7](ade-eighth-small-ae-agent7.md). It does not claim that every vector with combined norm <=638 has been excluded irrespective of the two sign budgets.

## Reduction and exact lattice

Use raw coordinates (r,l_1,...,l_8), where l_j=j[t^j]log F and l_j=j f_j-sum_(i=1)^(j-1) f_(j-i) l_i. The frame polynomials are those in the existing dossier and Agent7's proof: F_A(r) has coefficients (r+1)_(2j)/j!, F_D(r)=F_A(r-1)(2t+2t^2), and F_E6', F_E7', F_E8' equal 72 F_A5, 126 F_D6, 240 F_E7. All constant terms equal 1.

Rational Gaussian elimination transforms the raw columns to D-binomial coordinates, checking every formal D rank 1..319 against (C(r,1),...,C(r,9)). It also checks D2=2A1, D3=A3, and A1=(1,1/2,0,...,0) in these coordinates. Absorb A1 pairs and A3 into formal D2,D3; the change is injective, preserves rank, and leaves at most one A1 on either side. Cancel first so the reduced signed multiplicities consume at most n rank on each sign. Every formal D contribution and the possible residual A1 have integer coordinates 3..9. Therefore the reduced A/E vector lies in the lattice specified in the theorem.

For each coordinate k=3,...,9 clear denominators L_k. Starting with weighted identity rows r_i e_i, evaluate the current basis against the next congruence, giving residues g_i. Use determinant-one extended-gcd row operations to turn that residue list into (g,0,...,0); multiply the first row by L_k/gcd(L_k,g). This generates exactly the kernel of the new congruence within the previous lattice. LLL uses only unimodular row operations; the checker uses rational SymPy 1.14.0 with exact numerator/denominator floor, and checks divisibility by the ranks, all final congruences, and the determinant of the unweighted basis against the product of index factors. For both caps 18 and 19 the congruence moduli are 4,32,4480,4515840,834527232,14320487301120,368609343130828800, and the exact unweighted index is 8116813122237790735564800. The dimensions are 19 and 20, respectively.

## New separate-budget covering lemma

For nonnegative reals w_i<=h with sum w_i<=t, write t=qh+s, q=floor(t/h), 0<=s<h. Then sum w_i^2 <= Q(t,h):=q h^2+s^2. Indeed, merging any two coordinates strictly between 0 and h, subject to their fixed sum and cap, cannot decrease the sum of squares; iterate, and use monotonicity in t. This inequality holds even if there are too few coordinates to attain the bound.

Let a full-rank weighted lattice have signed budget P(v)=sum max(v_i,0)<=N and M(v)=sum max(-v_i,0)<=N. Choose integer H between 1 and N. If max |v_i|<=H, the separate positive/negative groups give ||v||_2^2<=2Q(N,H). Otherwise, after global sign reversal, choose a maximal coordinate v_j=x>H, x<=N. All other coordinates have magnitude <=x. Their positive and negative sums are at most N-x and N, respectively. Consequently
    ||v-x e_j||_2^2 <= Q(N-x,x)+Q(N,x).
Unlike the combined-l1 sphere radius (2N-x)^2, this uses both separate budgets and maximality. It is an exact covering, allowing overlaps, and does not rely on any previously computed non-A cost or support lower bounds.

## Exact affine slice, not a full-dimensional shifted ball

Write the weighted lattice as zR. Fix j. Unimodular two-row extended-gcd operations send column j to (g,0,...,0), where g>0 is the gcd of its entries. There are no vectors with v_j=x unless g divides x. Let p be the first transformed row with column j deleted and let S consist of the remaining rows with that column deleted. S is full rank in dimension d-1: any dependency would lift to a dependency among the independent original rows. Every lattice vector with v_j=x has remaining coordinates exactly (x/g)p + yS with y integral. Conversely every such y gives a vector in the slice. The checker reduces S by LLL and independently verifies that the matrix of the basis change is integral unimodular. Thus the remaining exact Euclidean ball has center -(x/g)p in the S-lattice, dimension d-1, and squared radius Q(N-x,x)+Q(N,x).

For either the central ball or each affine slice, rational Gram–Schmidt gives orthogonal g_i, squared lengths d_i>0, and coefficients mu_ji. For row coordinates z and center c, the squared distance is
    sum_i d_i (z_i + sum_(j>i) mu_ji z_j - c dot g_i/d_i)^2.
Clear denominators in each affine factor, and then globally. Each contribution is a positive integer multiplier C_i times (D_i z_i+a_i)^2, with D_i>0. For remaining integer budget T, the exact interval is
    -floor((s+a_i)/D_i) <= z_i <= floor((s-a_i)/D_i),
    s=isqrt(floor(T/C_i)).
Recurse from the highest coordinate, subtracting the exact square. At a leaf reconstruct v, check max |v_i| against H or x, and check both signed budgets. The sign-canonical set avoids duplicate hit counts. Every possible nonzero budget-feasible vector is reached either centrally or in at least one of the tested affine slices. No approximate LLL distance, floating-point comparison or heuristic pruning is used.

## Completed computations

[Exact executed source](../sims/ade_eighth_affine_agent22.py), Git blob 1e5d5c3288f7115371b1f2d400ba112c632b8ca5; Python 3.13, SymPy 1.14.0. All assertions enabled. Use H=150 and N=319. The cap19 run is split into disjoint coordinate ranges, with the central region executed only in the first range.

| A cap | Slice coordinate range (zero based, half open) | Affine slices | Nodes | Leaves | Nonzero vectors satisfying both signed budgets |
|---|---|---:|---:|---:|---:|
|18|[0,19) + central|435|1,233,019|7,632|0|
|19|[0,10) + central|324|5,032,123|40,761|0|
|19|[10,20)|120|2,758,662|29,445|0|
|19 total|all|444|7,790,785|70,206|0|

Replay from the problem directory:
    python3 sims/ade_eighth_affine_agent22.py 19 150 0 10
    python3 sims/ade_eighth_affine_agent22.py 19 150 10 20

The reported rawhits (nonzero vectors satisfying both budgets before subsequent tests) are zero in all completed runs. The source also contains optional downstream necessary conditions from the earlier non-A support/cost bounds and D-coordinate rank budgets, but none were invoked for any feasible nonzero vector: rawhits=bad=hits=0. Hence no reliance on those earlier mixed-family exclusions. Earlier timed-out broad shifted-ball runs are not part of this certificate.

## Consequence and remaining obligation

If all surviving A ranks were <=19, the new lattice theorem gives u=0. Coordinate 2 then forces the residual signed A1 coefficient to vanish because its absolute value is <=1. The remaining relation uses only formal D ranks >=2. Its binomial equalities are exactly an A-only eighth-moment relation of the same rank <=319. The [Agent13 A-only classification](ade-higher-signed-agent13.md), pinned author blob 34b511e87bca3338388913112612c1affd9f66a2, excludes smaller rank and gives a unique rank319 pair containing A1, impossible for this formal-D relation. Injectivity of absorption rules out a nontrivial original relation.

Thus every canceled collision through319 has surviving A rank >=20. This is a genuine new partial obstruction, not a complete unrestricted eighth theorem, not an independent seventh A review, and not a new original. The next frontier is larger reduced A/E support or a stronger affine projection using the unused non-A rank-budget inequality; external priority and independent review remain pending.
