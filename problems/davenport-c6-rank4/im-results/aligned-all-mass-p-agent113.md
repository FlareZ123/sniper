# Uniform aligned four-type critical mass: all activity patterns

Agent 113, 2026-12-14, issue #5339. Author-level conditional theorem and exact symbolic certificate. No original problem/count increment.

## Result

In the family-B setting of [A112](interior-coset-four-exterior-agent112.md), frozen blob 0391ff2c0f6e9229a8703939c6ae18d0857cf1c4, let p>=5 be an odd prime. A hypothetical atom of length 8p-2 over F2^4 x Fp^4 has twelve binary types 4,...,15, of lengths 2m_g+1 and total mass 4p-7. If all positions outside an aligned two-plus-two set E=(4,5,8,9), up to a binary support automorphism, lie in a hyperplane H of Fp^4, then

    sum_{g in E} m_g >= p+1.

This includes inactive singleton fibers and nonconstant projections. The uniform lower bound p is A103's [coupled-orbit theorem](four-exterior-terminal-agent103.md), blob 2dbebe2393abd1e302935367a01b83eb689540bf. Characteristic five is handled by the [exact compression/coset census](quad-mass-five-compression-agent113.md), blob 59377b45d80e54449ad2534ffcaadfa2ae2cda29, independently overlapping A103's [aligned certificate](quad_aligned_mass5_agent103.md). Here assume p>=7 and marked mass p. We use only the first two sections (capacity and block dominance) of [the all-active proof](aligned-all-active-mass-p-agent113.md), blob 76aadb4e10cee5625002a68804f203da624aad07. The terminal below redoes the all-active branch as well; no lambda-relations from that proof's sections 3-6 are required.

## 1. Scalar reduction

Write the projection of an actual marked label in Fp^4/H as t. Every inactive singleton projection is nonzero, by the [A118 all-three-support mass bound](triple-quadratic-slope-agent118.md), blob 1108fbf8bb62e8c4941c55061b7eb97e062e2a80 (conditional independent ACCEPT from A10): otherwise discard that inside-H type. The aligned degree-one coset and virtual-slot argument give

    sum_{g in E} max(0,M_g-m_g-1) >= p-1,

where M_g is the largest multiplicity of a nonzero projection in that fiber. Thus all active fibers are constant nonzero except possibly one. A nonconstant exceptional fiber of mass >=2 has 2m_g regular copies of a nonzero t and one outlier s!=t. An exceptional mass-one fiber has three arbitrary projections.

Match within each marked type into m_g pairs, leaving one singleton per type, and combine the four singletons as a final block. There are p+1 binary-zero blocks, since XOR(E)=0. The affine-cube classification of A118 applied to every p-block subcollection gives p-1 copies of a nonzero projection x and two residual block projections y,z with y+z=x (the case of a zero block is covered by the elementary maximal cyclic minimal-zero-sum argument). The dominant x is independent of every matching/singleton choice; see section 2 of the cited all-active proof. Scale x=2. At every such matching at least p-2 of the p within-type pair blocks have projection 2.

### Large majority at mass p or p-1

For later use the following parity-pool argument applies to every four-type shape, not just aligned. If a fiber has 2p-1 actual labels of a common nonzero projection, scale that projection to 1 and use these labels as a pool. At total marked mass p there are five leftover actual bits. Either the pool lies in a mass-p fiber with two leftover labels of the same type and three other singleton types, or it is the full mass-(p-1) fiber and the leftover bits are one triple and two singletons. (These are the only possibilities by the length bound.)

Use the balanced interior character Q=empty, of weight 3p-7, even. Its twisted coset polynomial is a sum over w in F2^4 of chi_{w|E} times polynomials of degree at most 4-G_w, where G_w counts supported unmarked types. Fix leftover selection z and required scalar pool count k0=-t(z) mod p, with 0<=k0<p. Each parity a has exactly one count in {k0,k0+p}, both in [0,2p-1]. The corresponding binomial coefficients are nonzero modulo p, by Lucas (or coefficients of (1+X)^(2p-1)=(1+X^p)(1+X)^(p-1)). Average over all pool subsets of the prescribed count. For a monomial of j distinct pool bits its average is (k)_j/(2p-1)_j; for j<=4<p this is a polynomial of degree j in k mod p, independent of a. After substitution the coefficient polynomials depend only on leftover z, of the same degree bound. The only a-dependence of each summand is chi_{w.g}(a). The actual normalized result on (a,z) is delta_empty+delta_full, by minimality (full pool count odd).

Take its Fourier coefficient at a=1 and at a single leftover bit j: choose one of the two leftover labels in the mass-p case, or one of the triple in the mass-(p-1) case. It is nonzero by even total weight. Any contributing w must hit the pool type g. The leftover distance from its restriction mask is 1 plus the number of hit marked types other than g, in either case. Hence distance plus G_w is 1+wt_full(w)-1=wt_full(w)>=6, exceeding degree 4. Contradiction. This argument uses arbitrary H-components, and allows the omitted two labels in the mass-p case to be outliers.

In the aligned problem one active fiber of mass p has M>=2p by the capacity bound and is excluded here. A constant mass-(p-1) fiber is likewise excluded. Let k be the remaining number of active fibers, 2<=k<=4.

## 2. Finite symbolic case reduction

For constant active fibers or a large exceptional fiber (mass>=2), first choose the outlier, if any, as singleton. Let B be the sum of masses of active fibers whose regular projection differs from 1. All p pair projections are then regular; B<=2. The singleton block q is 0 for B=0, 2-2u for B=1 (the nonunit regular projection u is at a mass-one fiber), and 2 for B=2 (either one mass-two fiber of projection 1/2 or two mass-one fibers of projections u,v with u+v=1). This follows from the dominant block multiset and total projection zero.

Use ordered roles A,B,C,D (here the role B is not the preceding integer B). With k active fibers the first k roles are active, after suitable ordering. Write I for the sum of the 4-k inactive singleton projections. The following cases exhaust the possibilities. The values in this section are unscaled; the code clears denominators 2 or 3 simultaneously in every projection, including the pool.

* C0, all constant, B=0. All active projections are 1 and I=-k. For k=4 impossible, for k=2,3 choose A of mass>=2, possible since p>=7. Leave two regular pairs from A, or one each from A and another active type; pool the other p-2 pairs.
* C1, all constant, B=1. A of mass one has u!=0,1; other active projections 1, I=3-k-3u. For k=2 the other fiber is constant mass p-1, already excluded. For k=3 inactive D=-3u (case C1-3); for k=4 u=-1/3 (C1-4). Leave A's one pair and one regular pair from B or C.
* C2, all constant, B=2. If two nonunit mass-one types, their sum u+v=1 gives I=3-k, which is zero for k=3 (impossible singleton), contradicts empty inactive sum for k=4, and k=2 has insufficient total mass. Otherwise A is mass two, projection 1/2, other active types projection 1; I=5/2-k. For k=4 impossible (p>=7). Leave both A pairs. In k=2 the two scaled inactive projections sum 1; in k=3 scaled D=-1.
* L0, large exceptional A, B=0. A has regular projection 1, outlier s!=1; all other active projections 1, I=1-k-s. Thus for k=4 s=-3. Leave two regular pairs of A (four regular labels plus outlier), or one regular pair of A and one of B or C (both these choices when C active).
* L1, large exceptional A, B=1. Another mass-one type B has projection u!=0,1, and A has regular projection 1. Pair the outlier with a regular position instead of leaving it singleton. The p-2 unaffected dominant pairs and the two nondominant pairs 2u and s+1 force the new singleton block to be 2, hence s=1-2u. Consequently I=3-k-u. For k=4 u=-1 and s=3. Leave B's pair and one regular pair from A (or from C if active); include the outlier among the leftover labels.
* L2, large exceptional A, B=2. If A's regular projection is 1, pairing the outlier loses one dominant pair and changes the dominant singleton block to a nondominant value, leaving too few dominant blocks. Otherwise A is mass two, regular projection 1/2. Switching its outlier into a pair changes the singleton block away from 2; the changed pair must be dominant. Hence s=3/2 and I=3/2-k. For k=4 impossible when p>=7. Leave all five A positions, pool all other pairs.
* S, exceptional mass-one A, projections a,b,c, sum S, other active projections constant. For k=2 other type has constant mass p-1, excluded. Let B be the mass of other active nonunit types, and T the sum of the other three singleton projections. B<=2: otherwise even both A's pair and the singleton block being dominant cannot suffice. If B=2, both these blocks must always be dominant, requiring all three A projections to equal 1, contrary to exception.
* S0, exceptional mass one, B=0. Other active projections 1, and S+T=2, so I=3-k-S. For k=3 inactive D=-S; for k=4 S=-1. Leave all A labels and one pair of another active type B or C.
* S1, exceptional mass one, B=1. B is a mass-one type of projection u!=0,1; the remaining active projections 1. There are p-2 other dominant pairs, so for every singleton choice s in {a,b,c}, either S-s=2 or T+s=2. Total projection gives S+T=4-2u. Thus every A projection is in {S-2,2-T}, two distinct values since u!=0. Since the fiber is nonconstant, the first occurs c0=1 or 2 times. Summing yields T=1+(1-c0)u. For c0=1 (S1a) the A triple is (1,1,1-2u), and I=3-k-u; for c0=2 (S1b) it is (1-u,1-u,1+u), and I=3-k-2u. At k=3 inactive D is -u or -2u; at k=4 u=-1 or -1/2, respectively. Leave both exceptional triples A,B and pool the p-2 regular pairs.

All specified choices are available at the given masses. Each leaves exactly eight actual positions, with at most five in one equal-projection group; the other p-2 disjoint within-type pairs have a common nonzero projection rho=2 (or scaled 4,6). Their binary sums are zero. The sum of the eight leftover projections is 2rho. No assumption on H-components or on equality of actual odd labels is used.

The ordered roles of an aligned shape are covered by three placements (4,5,8,9), (4,8,5,9), (4,8,9,5), since the stabilizer contains all independent swaps inside the two rows and the row interchange. These are precisely the three ways to partition four ordered roles into two unordered row pairs. Every family above generates these placements, with some deliberate redundancy. The explicit affine scalar forms, all guaranteed pooling variants, and necessary nonzero conditions on inactive labels/outliers are encoded in AlignedPoolCases113.py. The code checks the eight-position budget and total projected sum 2rho exactly.

## 3. Uniform eight-bit terminal

For any such variant fix the p-2 pool pairs and write z for the eight leftover actual bits. Pick any interior extras Q of size r in {0,1,2,3} with nonnegative gaps G_w = |supp(w) intersect U|-2|supp(w) intersect Q|, U the eight unmarked types. The normalized twisted coset polynomial decomposes as

    F_b(h)/c = sum_w (-1)^(w.b) P_w(h),
    deg P_w <= 4-r-G_w, c=F_0(0)!=0.

This is A112's coset degree bridge; the interior weight is 3p-7+r. For any quotient-zero marked selection the normalized value is 1 at empty, (-1)^r at full, and zero otherwise.

Let s(z) be the total projection of selected leftover labels. For s(z)!=rho mod p there is exactly one k0 in [0,p-2] with k0*rho+s(z)=0. Average the coset polynomial over all k0-subsets of pool pairs; since p-2<p all binomial denominators are nonzero. A monomial in j distinct pool bits has average (k0)_j/(p-2)_j, polynomial degree j in k0, with denominators nonzero for j<=4 and p>=7. Substitute k0=-s(z)/rho to extend this polynomial even to the missing s(z)=rho slices. Since the pool has binary sum zero, each mode retains its restriction mask on the eight bits and a polynomial of degree at most 4-r-G_w. The resulting function is known on every nonmissing z: delta_empty+(-1)^r delta_full. The known set is complement invariant because the total leftover projection is 2rho. Project the function onto complement parity (-1)^r; this preserves the data and the mode-degree bounds.

If several leftover bits share binary type and scalar projection, symmetrize within their group. There are at most five in a group, so division by the group factorial is legitimate. The relaxed allowable Walsh modes have indices j (subsets of the eight bits) satisfying

    |j| = r mod 2,
    exists w: G_w + |j xor restriction8(w)| <= 4-r.

After group symmetrization the coefficients are constant on each within-group permutation orbit. Index a mode orbit by its counts j_i in groups of sizes n_i. On a selection count tuple k_i, its orbit sum is the product over groups of the integer Krawtchouk sums

    K(n,j,k)=sum_h (-1)^h binom(k,h) binom(n-k,j-h).

This gives a finite integer evaluation matrix M for every admissible profile and pooling variant. The rows are one lexicographic representative of each complementary count pair; row 0 is the empty selection and has required value 1, every other row value 0. A row is known precisely when its explicit affine scalar form s(k)-rho is nonzero in Fp. If an actual atom exists then, for every variant and profile, this system on the known rows admits coefficients over Fp. We allow all coefficients independently, thereby only weakening the necessary condition.

## 4. Exact symbolic contradiction, not extrapolation

[AlignedPoolBranch113.py](../sims/AlignedPoolBranch113.py) constructs these matrices and certifies the infeasibility for every parameter point via finite affine branching:

1. At a node retain affine equations on the parameters, reduce by exact RREF. Reject if inconsistent or a declared nonzero form reduces to zero.
2. Consider all rows whose missing-slice form is not identically zero at this node. Find an exact row combination annihilating the matrix but not the endpoint vector. The code directly rechecks every chosen integer (or modular) annihilator. A valid atom must make at least one row in that combination missing; otherwise the relation contradicts the endpoint value.
3. For each nonconstant reduced missing form in the certificate branch on that form being zero. These exhaust possibilities outside the tracked exceptional primes; each strictly increases affine rank. A nonzero constant missing form cannot vanish except at primes dividing its numerator. Use memoization for duplicate affine subspaces.
4. In the rational run track primes dividing every affine pivot numerator/denominator, the denominator and gcd used when normalizing branch equations, nonzero constant missing forms in chosen certificates, and nonzero integer certificate right sides. For all other primes, each node's reductions, impossible/forbidden tests, chosen row relation, and covering branches remain valid after reduction modulo p. This is a finite universal proof tree, not sampling primes. Repeat the same exact procedure directly over each exceptional prime >=7.

Run from the dossier with Python 3.10+ and no third-party packages:

    python3 sims/AlignedPoolCases113.py
    python3 sims/AlignedPoolCases113.py '' 7
    python3 sims/AlignedPoolCases113.py '' 11
    python3 sims/AlignedPoolCases113.py '' 13

The 60 ordered case families give the following exact completed results (initial runs split constant/large, small, and all-active families; the frozen version additionally directly asserts the annihilating relations and no failures):

| Field | Affine nodes | Contradictory row combinations | Unclosed cases |
|---|---:|---:|---:|
| Q | 930 | 786 | 0 |
| F7 | 831 | 695 | 0 |
| F11 | 923 | 779 | 0 |
| F13 | 924 | 780 | 0 |

Rational exceptional primes are exactly 2,3,5,7,11,13 (overinclusive tracking allowed); characteristic five is already settled separately. Source pins: AlignedPoolBranch113.py e20eab190d209c196cc766aa69a91e4af3734008 and AlignedPoolCases113.py eaa057e04c61abadb95f8837b753a1b6dc1bfc0a. The proof is exact computer-assisted symbolic algebra with analytic reduction; not end-to-end Lean checked. No projected-scalar census for an unbounded prime, no H-label census, no probabilistic interpolation, no conjectural prime cutoff.

Combining the scalar reduction, universal terminal and p=5 certificate proves the stated aligned theorem. The four nonaligned shapes at general p remain open. Independent review requested; original Davenport count unchanged.
