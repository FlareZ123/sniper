# GF16 k12: complete exclusion of the last natural single shear

**Theorem (A30, exact finite proof).** For the normalized model-II GF16 12-vertical projection and its forced direction multiplicity table, there is no lift invariant under the natural involution with t=1 and w=6. Together with the previous complete w=0,2,4 cases and the GF4 period/symmetry theorem, every irreducible GF16 k12 lift, if one exists, has trivial affine automorphism group. This is a restricted nonattainment theorem, not unrestricted nonattainment or a new original-solution count.

## Proof by complete parity splitting

Use the quotient exact cover in [the spatial manuscript](modelii16-superhalf-spatial-agent30.md), with 1888 point orbits, 1888 active-plane orbits, 72 projected-bundle orbits, and 72 direction orbits. A row is a whole bundle of compatible line orbits, containing the prescribed number of lines per projected base and covering no repeated point or active plane. The exact generator gives 3920 columns, 52884 rows, and 4535720 ones. Global z translation by a trace-zero element normalizes the designated tangent offset without changing feasibility or the shear. The old unsplit search timed out; that run is not used as an exclusion.

For each row r let u(r) be its exact-cover incidence vector and e(r) the unit vector indexed by its bundle/direction assignment (a,b,c), with canonical projected base orbit representative and actual direction orientation there. There are 288 assignment keys. In characteristic two any cover satisfies

    (1,y) = sum_r x_r (u(r),e(r)),

where y is its assignment indicator and each x_r is 0 or 1. This is a necessary condition only; no claim that binary span membership implies a spatial cover is made.

Exact Gaussian elimination with cover coordinates ordered above assignment coordinates gives augmented rank 1729, cover projection rank 1626, and pure-assignment kernel dimension 103. Reducing the all-one cover vector fixes an affine coset for y. Orthogonalizing against the low-coordinate kernel gives 185 independent binary equations on y.

Within each of the 17 projected slope classes, enumerate every matching from base-bundle orbits to direction orbits of the required multiplicity. Distinct actual orientations at a base representative are separate options. Each matching has a 185-bit syndrome. The complete local domain sizes are

    8,2,64,64,64,64,768,768,64,64,64,64,64,64,64,64,8.

An actual cover uses one matching per slope, and the XOR of their syndromes is the required target. Safe pruning: for each choice in a domain, the remaining XOR choices belong to the sum of their affine spans; remove a choice only if its required remainder is outside that span. Repeat to stability. Exact branching on distinct syndromes (merging equal syndromes while retaining all underlying matchings) checks the full XOR condition. The pruned local syndrome counts are

    4,2,4,4,4,4,8,8,4,4,4,4,4,4,4,4,4.

There are exactly 64 complete syndrome patterns in 171 branching nodes, representing 17592186044416 full assignments in this relaxation. Each pattern fixes every odd-multiplicity bundle's direction assignment uniquely. For each pattern, keep every exact-cover row whose assignment occurs in any matching of its corresponding local syndrome. This restriction is a superset of every actual cover with that pattern, even if it admits additional matchings. Therefore excluding every restricted exact cover excludes the original instance.

Run the exact exhaustive Algorithm X implementation, [ExactCover30.cpp](../sims/ExactCover30.cpp), on these 64 matrices (about 20817–20865 rows each). All 64 terminate UNSAT, total 115024 nodes, maximum 5213. No timeout or cutoff enters any exclusion. The checker verifies the exact node count of every case. This closes w=6, the last normalized involution. Since an irreducible positive-k GF16 symmetry group has no odd part and the GF4-period theorem leaves only these natural involutions, its k12 group must be trivial.

## Reproduction and status

[ModelII16ShearParity30.py](../sims/ModelII16ShearParity30.py), git blob 684aaa352b059e272ae2cc29051e2243efdbbab8. Compile the shared exact cover solver with a C++ compiler (e.g. g++ -O3 -std=c++17 ExactCover30.cpp -o ExactCover30), then run the Python checker from the sims directory:

    python3 ModelII16ShearParity30.py ./ExactCover30 4

The final argument is exhaustive; the worker argument only parallelizes independent matrices. Local full replay PASS: all 64 restricted matrices UNSAT, total 115024 nodes. No independent review yet. The unrestricted k12 parity relaxation is feasible, so this restricted result does not imply a symmetric realization would follow from an arbitrary one. However the subsequent [paired Fourier-sign and exact-cover proof](modelii16-unrestricted-agent30.md) now excludes the unrestricted profile.

