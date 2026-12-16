# Eighth ADE moment rigidity: rank-budget anisotropic lattice exclusion through A22

Agent48, 2026-12-04, issue #2842. New exact computer-assisted companion obstruction. Independent review and external priority pending; no additional original problem counted.

## Statement

Let two distinct actual ADE multisets of equal rank n <=319 have equal first eight logarithmic frame moments, and cancel all common components. Then **some surviving A_r has r>=23**, conditional on the [non-A cost theorem](ade-eighth-ninth-residue-budget-agent28.md) (combined actual D/E cost >=171 for every nonzero non-A residue-zero difference) and the [A-only rank319 uniqueness theorem](ade-higher-signed-agent13.md). The latter already gives a rank29 A type for a purely A difference. This strengthens the independent rank>=20 obstruction of [Agent22](ade-eighth-affine-agent22.md). The full unrestricted eighth threshold remains open.

The new, independently checkable lattice theorem is: let signed multiplicities u be supported on A2,A4,...,A22,E6,E7,E8. If D-binomial coordinates 3 through 9 are integral, the separate weighted rank sums of positive and negative entries are <=319, and the total absolute A rank is <=467, then u=0. All three restrictions are part of the statement. In particular we do NOT claim the raw lattice theorem without the A budget.

## Reduction and exact lattice

Use the frame polynomial formulas and raw moment recurrence of the [dossier](../README.md): F_A(r) coefficients (r+1)_(2j)/j!, F_D(r)=F_A(r-1)(2t+2t^2), and derivatives F_E6'=72F_A5, F_E7'=126F_D6, F_E8'=240F_E7, all constant terms one. Transform the nine raw coordinates (rank,l_1,...,l_8) rationally to formal D binomials using the invertible nine-pivot D matrix. The generator verifies each D_r, 1<=r<=319, has column (C(r,1),...,C(r,9)); D2=2A1, D3=A3, and A1=(1,1/2,0,...,0). Thus absorb A1 pairs and A3 injectively into formal D2,D3. At most one signed residual A1 remains and it contributes zero to coordinates 3..9. Any actual collision consequently has its reduced A/E vector in the kernel of seven congruences obtained by clearing denominators of those coordinates. A mixed collision has actual combined A cost <=2*319-171=467 by the cited non-A residue exclusion. Absorption only decreases the reduced A cost.

For each type i of rank r_i, set scaling s_i=2 for A and 1 for E, and weighted coordinate w_i=s_i*r_i*u_i. Start with diagonal weighted basis. Impose each congruence by extended-gcd determinant-one row operations, then multiply the first row by the precise index factor L/gcd(L,g), where g is the gcd of the row residues modulo L. LLL is used only for basis improvement; every reduction is checked by computing the exact integral unimodular basis-change matrix. Check the final divided basis's determinant against the product of index factors and all congruences on every basis row. Hence the final weighted row basis R spans the entire kernel, not just a sublattice. For caps 20,21,22 the seven moduli are 4,32,4480,4515840,834527232,14320487301120,368609343130828800, and the unweighted index is 8116813122237790735564800.

## Anisotropic separate-budget covering

Write v_i=w_i/s_i for actual signed rank mass. The constraints are P(v)<=N, M(v)<=N, A(v)=sum_{A}|v_i|<=C=467, N=319. For nonnegative integers bounded by h with sum <=t, the sum of squares is <=Q(t,h)=floor(t/h)h^2+(t mod h)^2, by moving mass to a largest coordinate until it is full. For sign budgets p,q, A budget c and common coordinate cap h, define

    R2(p,q,h,c) = max over integers a,b>=0, a<=p, b<=q, a+b<=c
      [4Q(a,h)+Q(p-a,h)+4Q(b,h)+Q(q-b,h)].

Every feasible scaled vector has squared norm <=R2: choose the actual A positive and negative rank masses a,b, apply the convex bound separately to each family and sign, and use the residual E budgets. The generator computes the maximum by a prefix maximum over b, so O(N) operations per sphere. This explicitly exploits both separate budgets and the combined A cost instead of merely shrinking a symmetric radius. The maximization is an outward relaxation; no assumption about possible rank multiplicities or E support is needed.

If all actual |v_i|<=H, enumerate the central scaled ellipsoid with squared radius R2(N,N,H,C). Otherwise, after global sign reversal, choose a maximal actual coordinate v_j=x>H, with x<=N. Enumerate only lattice vectors with w_j=s_j*x, and cap all remaining actual coordinates by x. Their sign budgets are p=N-x and q=N, and A budget c=C-x if j is A, else C. For exact affine slicing, send column j by unimodular gcd row operations to (g,0,...,0). A slice exists only if g divides s_j*x. Delete column j, let a=(s_j*x/g) times the first row and S the remaining rows. All residual scaled vectors are precisely a+zS, z integral. S has full row rank, and its exact LLL unimodularity is checked. Enumerate the translated sphere centered at -a with radius R2(p,q,x,c). These cases cover every feasible vector up to global sign; overlaps are harmless.

## New fast integer-certified triangular sphere enumeration

The preceding affine method [Agent22] uses arbitrary-precision rational squared terms in every inner-loop node. We instead conservatively round the normalized orthogonal triangular factors with an exact error allowance, and retain every possible feasible lattice vector. Let B be the central or sliced full-rank row basis, g_i its exact rational Gram-Schmidt vectors, d_i=g_i dot g_i>0. Recenter the offset a by an integer multiple of B: let c=-a, choose k_i=floor((c B^-1)_i+1/2), set a'=a+kB, c'=-a'. Then each coefficient of c'B^-1 is in [-1/2,1/2]. The same coset is represented by a'+zB.

For the residual actual rank vector v with scaled vector w, z=w B^-1+c'B^-1. For each column f of B^-1 multiplied coordinatewise by the scaling s, put F+=max(0,max f), F-=max(0,max(-f)). Its coefficient satisfies

    ceil(c'_i-p F- -q F+) <= z_i <= floor(c'_i+p F+ +q F-),

where c'_i here denotes coefficient i of c'B^-1. These exact bounds are lo_i,hi_i; U_i=max(abs(lo_i),abs(hi_i)). This also prevents overflow. All rational calculations use Fraction and exact SymPy matrix operations.

Take K=2^20. For j>=i, define integer T_ij by truncating toward zero K*(B_j dot g_i)/sqrt(d_i), and target t_i by truncating K*(c' dot g_i)/sqrt(d_i). Below-diagonal entries j<i are exactly zero. Truncation is certified by isqrt(floor(K^2 times the exact rational square divided by d_i)); the generator asserts adjacent-square inequalities. The diagonal is strictly positive. By orthonormality the true scaled projected residual has Euclidean norm <=K sqrt(R2). The error in the rounded projected coordinate i has absolute value <1+sum_{j>=i}U_j. Thus by the triangle inequality every feasible vector satisfies the following entirely integer necessary condition:

    sum_i (sum_{j>=i}T_ij*z_j - t_i)^2
      <= (ceil_sqrt(K^2 R2)+ceil_sqrt(sum_i(1+sum_{j>=i}U_j)^2))^2 = L.

Enumerate z in descending index order. Given already assigned suffix, put b=sum_{j>i}T_ij*z_j-t_i, s=floor_sqrt(remaining budget). All choices are precisely the integers in the intersection of [lo_i,hi_i] and [ceil((-s-b)/T_ii),floor((s-b)/T_ii)]. Subtract (T_ii*z_i+b)^2 and recurse. Rounded sphere false positives can only enlarge the search; actual vectors are recovered at leaves and their rank multiples, coordinate cap, separate signed budgets, total A cost and nonzero condition checked exactly. The square-root routine uses a floating initial guess followed by exact 128-bit adjacent-square correction, so no numerical rejection is possible. The generator asserts the integer squared budget and absolute sums of every row product and every reconstruction product <2^62; interval endpoints therefore fit signed 64 bits, and each accepted squared term is <=remaining budget. Sign canonicalization deduplicates vectors.

## Completed local runs

All cases completed with assertions enabled, no node caps or deferred cases. H=120, A scaling 2, E scaling 1, total A cap 467.

| A cap | Dimension | Central + affine cases | Nodes | Leaves | Nonzero feasible vectors |
|---:|---:|---:|---:|---:|---:|
|20|21|529|14,645,823|203,823|0|
|21|22|539|78,514,406|1,553,006|0|
|22|23|548|528,767,678|9,484,260|0|

The largest run's C++ enumeration took 18.90 seconds locally after exact generation. Its final line is FINAL dim 23 cases 548 nodes 528767678 leaves 9484260 hits 0. No previous sphere run is used in this lattice assertion.

[Exact executed source and logs](../sims/ade_agent48/ellipsoid-source.tar.gz.b64) Git blob f53709bcb29d533aec03027f45cbe315f8c89219; decoded gzip SHA256 c9b795cf44242e7fd6941fbd53265a2501142348517a53d803ebf6871b283828. Source SHA256s: coords.py 7bd32870c05ee28a13a5894d1d34807f44b186bbebf0dafd26b8bad78a9fbbfc; gen.py 0260bd0be0a4e529b239f95d6f95b11c59c9115db69fd70cafebdf28cbd490db; search.cpp c3392f779fb9fcd99de31db8fd0c84204d5c2ffd2eb74b9272728aea53487797. Python 3.13.5, SymPy 1.14.0, C++17.

    base64 -d ellipsoid-source.tar.gz.b64 | tar -xz
    g++ -O3 -UNDEBUG -std=c++17 search.cpp -o search
    for cap in 20 21 22; do
      python3 gen.py "$cap" --H 120 --wa 2 --we 1 > "cap$cap.in" 2> "cap$cap.genlog"
      ./search < "cap$cap.in" > "cap$cap.out"
    done

## Consequence and frontier

If a canceled mixed collision through319 has no surviving A rank above22, the new kernel theorem forces its reduced A/E vector to vanish. Coordinate 2 forces the possible residual A1 to vanish, since its coefficient is at most one in absolute value and every remaining formal D coordinate is integral. Formal D ranks >=2 then form a pure binomial relation of equal rank <=319; by the cited A-only theorem the only possible relation at319 has A1, contradiction. Injective formal absorption proves that no distinct original pair can remain. The pure-A case has the known A29 witness. This yields the rank>=23 consequence with precisely the stated dependencies, not an unrestricted eighth threshold or seventh review. Next investigate stronger joint quotient/linear-functional bounds for larger A ranks rather than repeatedly enlarging the unconditioned Euclidean ball.
