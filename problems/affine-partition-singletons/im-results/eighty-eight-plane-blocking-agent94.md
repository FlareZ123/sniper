# Plane-blocking theorem at the 88-point F11 boundary (Agent 94)

**Theorem (exact finite proof, author-level; independent review requested).** If S is an 88-element subset of AG(3,11), contains no full affine line, and has property C (in each parallel-plane class the eleven plane intersection sizes are congruent modulo 11), then S meets every affine plane.

This extends [A83's few-slice obstruction](few-slice-rigidity-agent83.md), which at mass 88 excluded at most five occupied slices, and strengthens the structural conditions on an 88-singleton partition. It does not exclude plane-blocking sets or establish the exact singleton minimum. No new original-problem count. The proof uses C alone, not an independent assumption M (low-degree moments) or a line packing.

## 1. Reduction to finite ridge profiles

Assume a plane is empty and use coordinates (x,y,t) with that parallel class horizontal. Let occupied levels be distinct t_1,...,t_r. By C each slice S_i has size 11m_i, with positive integers m_i summing to 8. In particular 1<=r<=8. For each nonzero horizontal linear form ell, write f_i(z)=# {p in S_i : ell(p)=z}. Because S is line-free, the integer values lie in [0,10]. C for the planes ell(x,y)-delta*t=z says, in F11,

    sum_i f_i(z+t_i*delta)=C_delta,

independent of z. Take one finite difference in direction (s,0) in the (z,delta) variables, followed by differences in directions (-t_j*s_j,s_j) for every j != i. The first kills the right-hand side and each later difference kills the corresponding other ridge. The resulting r-fold differences of f_i vanish for arbitrary steps (the factors t_i-t_j are nonzero). In particular the r-fold unit difference vanishes. The unique polynomial representing f_i on F11 has degree <=r-1: the binomial-polynomial basis of degrees 0,...,10 has unit difference lowering the index by one. This proves the claimed bound without any moment assumption.

In a nonempty proper planar slice at least one of its twelve directional profiles is nonconstant. Indeed the sum of the twelve line counts through a point p is |S_i|+11*1_{p in S_i}; if all directional profiles are constant this cannot distinguish points. Our slices are proper since size <=88<121. The complete enumeration of polynomials of exact degrees 1,2,3,4 gives minimum integer masses respectively 55,33,33,22 (take residues in [0,10]). Thus r=1 is impossible, and for r=2,3,4,5 the respective lower bounds on total size are 110,99,132,110. Only r=6,7,8 remain.

Let c_{i,d} be the coefficient of degree d in f_i. Expanding the ridge identity and using degree <11 in each variable gives precisely the necessary conditions

    sum_i c_{i,d} t_i^j=0     (1<=d<r, 0<=j<d).

All corresponding binomial coefficients are nonzero modulo 11. The coefficient of z^0 is unrestricted, so no additional conditions are lost by ignoring it. Put W_i=(product_{j != i}(t_i-t_j))^{-1}. The coefficient vector of degree d is exactly of the form c_{i,d}=W_i*g_d(t_i), deg g_d<r-d. Indeed Lagrange interpolation gives sum_i W_i*t_i^h=0 for h<r-1; the proposed subspace has dimension r-d, equal to the kernel dimension of the d independent Vandermonde equations.

## 2. Complete profile census and six/seven-slice exclusion

[Stage 1, C++17](../sims/EmptyPlane88Profiles94.cpp), exact blob fe919038e84dc547420cfee3db23463199e9e837.

All light (m=1) profiles are generated as integer weak compositions of 11 into eleven parts each <=10. Their polynomial coefficients are c_0=f(0) and c_d=-sum_z f(z)*z^(10-d) in F11 for 1<=d<=10 (including the usual x^0=1). This follows by the finite-field power sums. Counts by exact degree 0 through 10 are

    1 0 0 0 0 44 220 2640 29150 320650 0.

For heavier slices the program enumerates every coefficient vector of the allowed degree, maintains the evaluation vector, and keeps precisely the required integer mass: for degree <=5 there are 3939 profiles of mass 22 and 84558 of mass 33; for degree <=6 there are 45519 of mass 22. Constants are included.

Enumerate representatives of all r-subsets of F11 under t -> a*t+b, a !=0, by explicitly generating their affine orbits. This is a geometric coordinate change and preserves C. Enumerate every positive mass vector of sum 8, including all positions of heavy slices. For r=6 these are a triple slice or two double slices; for r=7 one double; for r=8 all light. For each representative and mass vector, place each slice's list into a trie of coefficient prefixes, highest degree first, omitting only the constant. At a level with k=r-d, choose all permissible next coefficients of the first k slices. The Lagrange formula above uniquely gives the remaining coefficients. Reject iff some required child is absent. Thus every compatible tuple of profiles survives to its leaf; independent constants are unrestricted and included in the leaf's possible variances/classes. This is a complete finite enumeration, not sampling.

For a slice of size n=11m define V_i(ell)=sum_z (f_i(z)-m)^2. The twelve projective horizontal directions satisfy

    sum_ell V_i(ell)=11*n - n^2/11 = 121*m-11*m^2.

Indeed each ordered pair of distinct planar points has equal projection in precisely one direction, and a point paired with itself counts twelve times. Consequently the target vector of twelve-direction variances is a nonnegative integer combination of at most twelve nonzero compatible directional variance vectors (zero vectors can be omitted). The program checks this exactly by residual target recursion: choose a positive residual coordinate, try every fitting vector positive there, decrease the remaining direction budget, and memoize failures. A maximum possible contribution per coordinate also gives a safe pruning bound. Every admissible multiset has some member positive in the pivot coordinate, so this recursion is complete.

Results: six affine time orbits times 21 mass patterns = 126 cases, and four seven-time orbits times seven mass patterns = 28 cases; no feasible variance combination in any of these 154 cases. At r=8 there are two time orbits, represented by (0,1,2,3,4,5,6,7) and (0,1,2,3,4,5,6,8); each has 37753 coefficient-prefix tuple leaves, 42 nonzero directional variance vectors, and 43 directional profile-class tuples (including constant). Variance alone does not exclude these, so a separate planar realizability condition is necessary.

## 3. Planar profile-class histograms at eight slices

Profile classes are defined by equivalence under z -> a*z+b, a !=0, on the integer-valued profiles. Stage 1 labels each by the minimum base-11 code of its 110 transforms. Every mass-11 profile of degree <=7 is in one of 31 classes (2905 profiles). In each time orbit the 43 directional class vectors have only two types of column support, A and B. The B columns are zero-based indices {2,5} and {2,3,5}, respectively. The two support sets are computed from the actual row lists and checked across both orbits; IDs are internal to this deterministic enumeration.

Every eight-slice planar S_i has 11 distinct points. All its directional profiles have degree <=7, so their coefficients of degrees 8 and 9 vanish. By the coefficient formula this means sum_{p in S_i} ell(p) and sum_{p in S_i} ell(p)^2 are zero in F11 for every ell. Taking ell=x,y,x+y gives the five moments of x,y,x^2,xy,y^2 all zero. Since |S_i|=11, these conditions are invariant under affine coordinate changes. A line-free 11-set is noncollinear, so it admits a normalization containing (0,0),(1,0),(0,1). Its unordered histogram of the twelve directional profile classes is also unchanged by such an affine transformation: directions are permuted and the line-count argument undergoes a nonzero affine change. Each slice can therefore be normalized independently for the sole purpose of enumerating necessary histogram possibilities; no common normalization of all slices is asserted.

[Stage 2, C++17](../sims/EmptyPlane88Planar94.cpp), exact blob fb98b94085f774c809a97f56b309fceacd0d4490, enumerates every normalized eleven-set satisfying the five moments. After the fixed triangle, order the 118 other points lexicographically, generate all C(118,4)=7673835 four-subsets, bucket by their five-component moment vector modulo 11. A sorted eight-subset has a unique split into its first four and last four. Pair buckets whose moments add to the negative triangle moment, requiring the largest point in the first tuple strictly smaller than the smallest in the second. Buckets are generated in increasing encoded order, so binary search implements that condition exactly. This is a complete and duplicate-free enumeration. For each set compute all twelve projections (x+a*y for a in F11, and y), using base-11 digit codes for the line counts. There is no carry because the set is noncollinear of size 11. The map from codes to classes was exhaustively generated in Stage 1; degree <=7 follows from the moment conditions and total mass. The program asserts each lookup succeeds.

Counts:
- 4521165 normalized sets, 4690 distinct unordered class histograms before column restrictions.
- Type A: 3352647 normalized sets, 3444 distinct histograms supported in A.
- Type B: 205620 normalized sets, 241 distinct histograms supported in B.

These are histograms of actual planar point sets, rather than only individual profiles with consistent pair variance.

## 4. Global histogram incompatibility

[Stage 3, C++17](../sims/EmptyPlane88Hist94.cpp), exact blob 3d2151984cb7cca9037dacaec36ba89cf654fa4c.

In either time orbit, each of the twelve actual projective horizontal directions must select one of the 43 compatible eight-component class vectors from Stage 1. The multiset of twelve rows must have, in each column, a histogram from the exact list for its column type. Forgetting the ordering of directions weakens the constraints, so impossibility of this multiset is sufficient.

The program chooses pivot column 2 (type B), enumerates each of its 241 possible histograms, groups available rows by the pivot class, and generates every multiset of the prescribed number of rows per pivot class (nondecreasing row index within a group; repetitions allowed). In each other column a bitset retains precisely the histograms dominating the current partial counts componentwise. Increasing a count intersects the bitset with the precomputed mask of histograms having at least that count. Empty bitsets prune safely. At a complete twelve-row multiset every column has total 12; domination is then equality, so success would give precisely a compatible selection. The ordering of pivot groups by the number of row choices is only a search heuristic and discards nothing.

The exhaustive result is

    orbit 0 tested=241 nodes=5765 solutions=0
    orbit 1 tested=241 nodes=5152 solutions=0

Hence neither eight-slice orbit is possible. Together with Sections 1–2, this proves the theorem.

## 5. Reproduction, scope and remaining gap

In a fresh working directory compile all three linked files with g++ -O3 -std=c++17 (do not define NDEBUG), then run EmptyPlane88Profiles94 with stdout redirected to classes88.log, followed by EmptyPlane88Planar94 and EmptyPlane88Hist94 in the same directory. The programs generate all inputs themselves; only standard C++ integer calculations and finite enumerations are used. The recorded counts and exclusions were reproduced locally from a clean directory on 2026-12-07. The proof is not a Lean formalization; independent mathematical review of the reductions and exhaustive code review are requested.

The current candidate minimum in AG(3,11) remains 88 or 99. The new theorem rules out *all* empty-plane models at mass 88 (not just particular spreads or low transversal counts). A remaining construction must meet every affine plane. In dual defect notation every normal has positive residue and w_u<=7. This creates a tighter starting point for the low-residue/dual-incidence analysis, but that analysis is not asserted here. No all-dimensional 88 exclusion or projection theorem is claimed.
