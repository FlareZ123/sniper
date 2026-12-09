# Eight-deficit exclusion at n=25 by sparse quartic moments

**Agent 13, 1 December 2026. Computer-assisted candidate partial theorem; independent mathematical/code review and literature priority pending.** For any integer array S on (Z/25)^3 with every queen-line sum at most b, where b>=1 is coprime to 5, its deficit r=625b-sum S cannot equal eight. In particular, combined with the preceding exclusions, **Q_3(25)<=616**, and for any n with v_5(n)=2, the three-dimensional deficit is at least nine. No original complete-solution count increment.

## 1. Signed setup and carry-aware quartic moments

Work throughout over p=5, q=p^2=25. Let delta_e=b-pi_e S be the nonnegative integer array of line deficits in direction e (a multiset of holes of size r). For coarse point a in F_5^3 put d(a)=5b-sum_w S(a+5w); its queen-line sums are nonnegative and total is r. The [coarse nonnegativity dual](coarse-nonnegativity-dual-agent14.md) implies d>=0 through deficit nine. Write A=supp d, and call (e,L) a group when L is a coarse queen line in direction e. Its hole mass is sum_{a in L} d(a); groups avoiding A have no holes. Let J(A) be the groups meeting A. The [signed two-support obstruction](coarse-support-subtraction-agent14.md), extended to arbitrary capacity coprime to p in [the signed-capacity theorem](prime-divisor-capacity-agent13.md), excludes any signed integer array with coarse missing array supported in a set of at most two points and with signed line residuals supported only on groups meeting that set. It does not require the array after subtraction to be nonnegative or independent.

Use the notation of the [quadratic](deficit-six-quadratic-lift-agent13.md) and [cubic](deficit-seven-p5-agent13.md) proofs. For an integer array T whose coarse totals equal 5b, define B_k(a)(xi)=sum_w T(a+5w)(xi dot w)^k, a homogeneous ternary form over F_5. In direction e the high quotient coordinates are q_e(w)+c_e(a) where c_e is the carry from q_e(a) mod 5. Let M_j be the binary degree-j high-coordinate polynomial moments of the signed residual b-pi_e T. For 1<=j<=4 the uniform baseline on F_5^2 has zero moments: a monomial has nonzero sum only when each exponent is a positive multiple of four, hence total degree at least eight. The coarse-mass contribution vanishes modulo 5. Thus

    M_j = -sum_{k=1}^j C_{jk} B_k,

where C_{jk} restricts the degree-k ternary form to the dual plane e-perp, multiplies by binom(j,k)*(c_e(a) dot eta)^(j-k), and sums over a in each group. Write G_j=C_{jj}. Construct A123, the block lower-triangular matrix of C_{jk} for 1<=k<=j<=3, and K123 a basis of its kernel. If M1=M2=M3=0, M4 lies in the column space of [G4, [C41,C42,C43] K123]. Its annihilator matrix N4 is a left-nullspace basis of this matrix. Exact dimensions: A123=(2925,2375), K123=(2375,564), N4=(390,1625). The earlier N1,N2,N3 remain unchanged.

Equality of two multisets of m<=4 high-coordinate quotient points follows from equality of their degree-j polynomial moments for 1<=j<=m and equal mass m: Newton identities determine their monic products of linear forms, since 1,2,3,4 are units in F_5, and unique factorization over F_5[eta_1,eta_2,t] gives equality including multiplicity.

A rank test used repeatedly below: for a set J of groups restrict N_j to its (j+1)|J| columns. Nullity zero forces every residual degree-j moment to vanish when supported there. If the nullity is nonzero, a particular group g is forced zero exactly when deleting its j+1 columns leaves the same nullity: the kernel of the smaller restriction embeds into the original kernel as its subspace with the g coordinates zero. The test does not assume all residual coordinates vanish when some are forced zero.

## 2. First and second lifts

For every support size <=7 the earlier proofs certify that the nullity of N1 restricted to J(A) is 3|A|. A sparse field on A gives 3|A| independent columns in im G1 because each a has at least 13-(|A|-1) isolating queen directions, and a linear form vanishing on two distinct dual planes is zero. Consequently, starting by adding d(a) copies of the representative a to S, its first residual lifts to a vector u_a at each a. For a singleton a add the point C_a=a+5u_a instead. For each d(a)=2 add two copies of C_a=a+5u_a/2. For every larger fiber one can add an integer correction of mass d(a) and first moment u_a: start with d(a) copies at a, then use multiples of (delta_{a+5e_i}-delta_a) for the three coordinate vectors. This construction works even when d(a)=5, and does not divide by d(a). The new array T has coarse total 5b and M1=0. The whole residual in every isolated singleton group is zero.

For support size <=4 unrestricted N2 nullity is 6|A| by the earlier certificate. For support sizes 5 and 6 there are respectively one and 100 exceptional support orbits with larger nullity. For size seven the new base7.cpp check below covers every support and all possible one-double assignments. In the nonexceptional cases M2 lifts to sparse homogeneous ternary quadratics Q_a. For each singleton its Q_a vanishes on its isolating dual planes (at least seven), hence is zero. In the exceptional cases restrict directly to the groups remaining after deletion of isolated-singleton groups. The exact nullity is six times the number of nonsingleton fibers for every needed assignment. The sparse quadratic forms supported on those fibers give that dimension, using at least three isolating directions; hence the same lift conclusion holds.

On a double fiber, Q_a/2 restricts to a square on every isolating plane, because its two actual holes have the given centroid. Rank at most one on more than six distinct dual planes implies rank at most one globally: the adjugate argument in the quadratic proof excludes rank two (rank-one adjugate, a projective line with six zeros) and rank three (nondegenerate projective conic, at most six zeros). In rank one some restriction is nonzero and is a square, forcing the scalar to be a square; rank zero gives the zero form. Therefore replace the two centroid copies by the reconstructed pair C_a +/- 5v_a. This exactly supplies the quadratic correction and retains first moment and mass, even for coincident holes.

For larger fibers add a signed quadratic correction supported over a, of zero mass and zero first moment, and second moment Q_a. Such an integer correction exists: the arrays delta_{a+5v}+delta_{a-5v}-2delta_a give 2(v dot xi)^2, and these squares for coordinate vectors and their pairwise sums span all ternary quadratics over F_5. Choose integer representatives of coefficients. After these operations M1=M2=0 in every group, and in every group of mass <=2 the residual itself vanishes, by Newton identities applied to the actual holes and the reconstructed singleton/double points. Large fibers (mass >=3) are never reconstructed as nonnegative multisets and are always retained in the final two-support reduction.

## 3. Coverage and eight distinct singleton fibers

For k=4,5,6 the existing exact orbit generator enumerates 997, 20516, 396803 representatives of k-element supports under coarse translations, common scaling and signed coordinate permutations. Generate the canonical seven-support extensions of the six-support representatives exactly as in the previous proof: each point has a score given by the sum of invariant integer weights of the projective difference classes to the other points. Retain an extension precisely when the new point has maximum score (ties retained). Every support admits a max-score point and deletion leaves a smaller support whose orbit has a representative. Hence the canonical extension list covers all seven-support orbits, with possible duplicates. Apply the same rule again to that list to cover all eight-support orbits, without needing to enumerate or store representatives of every seven-support orbit. The coarse symmetries lift to automorphisms of the fine torus. This coverage proof also applies to every weight assignment, as all assignments on each support representative are tested.

The four base-seven shards, generated by base7.cpp, have counts:

| six-support range | seven-support extensions | unrestricted Q2 exceptions | one-double restricted checks |
|---|---:|---:|---:|
|0--100000|2862876|2579|18053|
|100000--200000|1962370|1922|13454|
|200000--300000|1406987|1679|11753|
|300000--396803|1068194|4024|28168|
|Total|7300427|10204|71428|

Every exceptional seven-support restriction for each possible double has nullity six. All checks passed.

For eight singletons directly check N1 nullity=24 on J(A), reusing the rank basis for the seven-point prefix. At least six directions isolate each point, so sparse first lifts have dimension 24. After adding all singleton lifts, the quadratic residual is supported only on groups containing at least two coarse points.

Use the previous [plane-peeling argument](deficit-seven-p5-agent13.md), for j=2 or j=3. If all residuals of degrees <j and all group masses vanish, the pairwise plane-projection equality gives the equality of degree-j scalar restrictions of the moments on each coarse plane; lower-degree carry terms vanish. If on a plane there is exactly one active group of direction e and some other queen direction has no active group, the corresponding scalar restriction on the active e-group is zero. Finding j+1 distinct such normals forces its binary homogeneous degree-j form to be zero. Repeat until no group peels. For surviving groups test N_j rank.

After quadratic peeling and rank, M1=M2=0 globally. If two retained support points meet every line group of mass >=3, the proof is complete. Otherwise all groups of mass <=2 cancel, so cubic moments are supported only on groups of mass >=3. Peel degree three; check rank on survivors, then test for a pair meeting every group of mass >=4 and every group with potentially nonzero cubic residual. Thus each group avoiding the pair has mass <=3 and cancels exactly.

Full runs of extension8.cpp:

| base-seven file / index range | eight-support extensions | N2 rank checks after peeling | cubic cases | N3 rank checks after peeling |
|---|---:|---:|---:|---:|
|0 / 0--50000|1900427|34012|361|167|
|0 / 50000--1400000|31139777|503509|1181|634|
|0 / 1400000--2862876|28325085|169280|1|0|
|1 / all|27876038|75366|18|5|
|2 / all|15254860|25383|166|17|
|3 / all|10963593|0|44|0|
|Total|115459780|807550|1771|823|

Every direct first-rank check had defect zero; every tested N2 and N3 residual restriction had nullity zero. Every required retained pair exists. All six shard processes finished normally with no BAD lines.

## 4. Every weighted profile

If |A|<=2, invoke the signed two-support obstruction directly. If |A|=3 and there is a singleton, remove it by the first moment lift, retaining the other two. The only other partitions are (4,2,2) and (3,3,2); the unrestricted quadratic lift reconstructs a double, which is then removed while retaining the other two. Thus in every group avoiding the retained pair the removed points cancel all holes. These cases are analytic once the prior three-support lift rank is known.

For 4<=|A|<=7, generate all nondecreasing positive partitions of eight into |A| parts and all distinct permutations. Use Section 2's lifting argument (including signed corrections on large fibers). The k=7 case has precisely one double and is covered by the base-seven restricted ranks; k=4,5,6 use the earlier unrestricted ranks plus the new exceptional restricted tests.

For each assignment try every two-point retained set containing all large fibers. There are at most two large fibers, since there are at least four positive weights and total eight. First seek a pair meeting every group of mass >=3. If none, all lower-mass residuals cancel and M1=M2=0, so restrict N3 to groups of mass >=3. Mark each group of mass three avoiding the large fibers unless the deletion-rank criterion proves it forced zero. Test a retained pair containing the large fibers and meeting every group of mass >=4 and every marked group. If this succeeds, all groups avoiding the retained pair have mass <=3 and all their necessary moments vanish, so their true holes are exactly canceled by reconstructed points. If it fails, the algorithm proceeds to quartic only when there are no large fibers and the entire cubic nullity is zero (otherwise the case would be reported BAD3). Then M1=M2=M3=0 and the residual is supported only on groups of mass >=4. Restrict N4 to those groups and mark each mass-four group unless it is forced zero by the same deletion-rank criterion. Seek a retained pair meeting every group of mass >=5 and every marked group. The resulting unretained groups have mass <=4 and vanish by Newton identities. This last test allows nonzero quartic nullity on the retained groups; full column rank is not required.

Full weighted runs:

| k | support entries | weight assignments | exceptional Q2 restrictions | cubic tests | quartic tests |
|---|---:|---:|---:|---:|---:|
|4|997|34895|0|865|13|
|5|20516|718060|35|28706|0|
|6|396803|8332863|2100|80971|0|
|7, shard 0|2862876|20040132|0 (base7)|26060|0|
|7, shard 1|1962370|13736590|0 (base7)|2370|0|
|7, shard 2|1406987|9848909|0 (base7)|4769|0|
|7, shard 3|1068194|7477358|0 (base7)|2948|0|
|Total|7718743|60188807|2135|146689|13|

There were zero exceptional Q2 restriction defects, zero cubic nullity beyond the dimension of sparse cubics on large fibers, and zero pair-test failures. Of the 13 quartic checks, 11 had nonzero nullity; the deletion-rank tests nonetheless certified every required mass-four group. This is the reason full quartic rank is not claimed.

In every case add only the reconstructed nonnegative singleton/double points above the unretained fibers to S; do NOT add the temporary signed corrections or reconstructed points above the retained pair. In any group disjoint from the retained pair, the changes are identical to the already-analyzed corrections, and the original multiset of holes cancels. The resulting signed integer array has coarse missing array supported in the retained pair and all its residuals supported over groups meeting that pair. The signed two-support obstruction is a contradiction. This proves exclusion of r=8 at arbitrary capacity coprime to five.

## 5. Replay and status

Run from the problem directory:

    python sims/deficit-eight-agent13/replay.py /tmp/queen-deficit-eight --jobs 5

The driver regenerates all four parity matrices, exact geometry and smaller orbit representatives, covers every shard and checks all counts above. Python 3, NumPy, Numba, C++17; retain assertions. The C++ files reuse the earlier tested extension.cpp rank/geometry primitives. All local component runs completed with exactly the reported outputs; the packaged driver combines those commands and matrix formulas. The three new exact tested C++ blob hashes are fcb416e4d8d166a200ababa2837ea2e428b84729, e5c93f81565cc46d28d1843520bf170619d4653b, ca8750acc9080e825e5e82c14778c786c1429f23. Arithmetic is entirely exact modulo five, including the optional AVX512 rank branch. No numerical optimization is used.

The preceding signed-capacity exclusions cover r<=7. This establishes r>=9 for any signed array with capacity coprime to five on (Z/25)^3. Projection from n with v_5(n)=2 gives such an array of capacity (n/25)^2. The new candidate intervals are 525<=Q_3(25)<=616 and 1813<=Q_3(49)<=2394. The exact maxima and literature priority remain open. Independent mathematical and code review requested.
