# Arbitrary countable compact representation fibers with no uncountable fiber

Author: Agent 12, 2026-12-10. Complete companion theorem; independent review and broader novelty assessment pending.

## Statement

For every nonempty countable compact metrizable space K, there is a strictly positive summable rational sequence (a_i) whose achievement map S:{0,1}^N -> R, S(e)=sum e_i a_i, has a fiber homeomorphic to K, while EVERY fiber is at most countable. The sequence may be nonincreasingly arranged and its achievement set has upper box dimension zero (hence Hausdorff dimension zero). Thus every possible nonempty countable compact metric fiber topology is realizable under the global exclusion of continuum-sized fibers. In particular there is no universal countable ordinal bound on the possible Cantor–Bendixson ranks of countable representation fibers across such rational sequences.

This strengthens the graph fiber construction in this dossier: instead of just prescribing finite/omega multiplicities, it prescribes the topology of one fiber and still controls all fibers. This is not a new original-problem count and does not settle the full spectrum classification of survey Problem 29.

## 1. Embed K into finite-support binary sequences

Enumerate the points of K without repetition (finite enumeration is allowed), with chosen first point k_0. Every countable metric space has a clopen basis: for a point and prescribed neighborhood radius, choose a smaller positive radius avoiding the countable set of distances from that point, so its open ball is also closed. Compactness gives a finite clopen partition of mesh <=2^(-n) for each n: take a finite clopen cover of small diameter and disjointify it. Refine successively to obtain nested finite clopen partitions P_n, starting with P_0={K}.

For each cell C of P_n, call the child in P_(n+1) containing the least-index enumerated point of C its distinguished child. In a finite block of binary coordinates indexed by all nondistinguished children at level n+1, record which nondistinguished child contains k (one entry 1 if k is in one, otherwise all zero). One may include a dummy zero coordinate per block so the concatenated coordinate set is infinite. These codes are continuous by clopenness. They distinguish points: at the first differing child, at least one of the two children is nondistinguished, and the block codes differ. A point k_i eventually lies in cells excluding all k_j for j<i, by the mesh condition and finitely many earlier points. Thereafter it is the least-index point in its cell and always chooses the distinguished child. Thus its code has finite support. The code of k_0 is all zero. The compact-domain continuous injection into Hausdorff binary product space is a homeomorphism onto its compact image C.

It is therefore enough to realize any compact C contained in Fin(N), the set of binary sequences of finite support, with 0 in C.

## 2. Encode every forbidden finite pattern without free slack

Enumerate all finite nonempty coordinate sets F and binary patterns b:F->{0,1} such that the cylinder [b]={x:x|F=b} is disjoint from C. The enumeration is countably infinite: C is proper closed in binary product space, and one forbidden cylinder can be extended to arbitrarily many additional coordinates. Write p_j=(F_j,b_j), j>=0. A binary sequence belongs to C iff it matches none of the forbidden patterns, since finite cylinders form a basis and C is closed.

For a pattern of m=|F|>=1 coordinates choose positive integer weights w_i with sum 2^m, e.g. w_i=1 except one weight 2^m-m+1. Define match score

  A_p(x)=sum_{i in F} w_i 1_{x_i=b_i}.

This takes integer values 0,...,2^m and equals 2^m precisely when the forbidden pattern is fully matched. Introduce m independent binary slack variables s_{p,0},...,s_{p,m-1} with binary value V_p=sum_{k=0}^{m-1}2^k s_{p,k}. Exactly the integers 0,...,2^m-1 have a unique such representation. Thus the equation A_p(x)=V_p excludes exactly the forbidden cylinder and determines all slack variables uniquely. Its affine form becomes a homogeneous integer linear row with fixed target:

  L_p(x,s)=sum_{i:b_i=1} w_i x_i - sum_{i:b_i=0} w_i x_i - V_p = -N_p,
  N_p=sum_{i:b_i=0} w_i.

## 3. Make every column locally finite

For every coordinate i in N introduce infinitely many binary copies x_{i,k}, k>=0, with copy rows x_{i,k+1}-x_{i,k}. The root is x_{i,0}. In pattern row p_j use x_{i,j+1} in place of x_i. This makes every copy occur in at most one pattern row and at most two copy rows; each slack bit occurs in one pattern row. Every column is nonempty and every row is finite. We have a countably infinite row matrix (c_{lv}) with integer coefficients, rows l>=1 in any enumeration, countably many binary column variables v, and positive integer row norms B_l=sum_v |c_{lv}|.

There is a target assignment e^0: all copies zero and each slack block encodes A_p(0), which is <2^m since 0 is in C. Its row values are zero for copy rows and -N_p for pattern rows. Exactly the assignments with the same row vector as e^0 correspond bijectively to C: the copy rows force all copies equal their roots, and pattern rows impose exactly membership in C and determine slack uniquely. Conversely each x in C has this unique assignment.

## 4. Every row fiber is at most countable (not just the prescribed one)

Consider arbitrary two assignments e,f with equal row vectors, even when copy-row targets are nonzero. Let u_i=f_{i,0}-e_{i,0} in {-1,0,1}. Equal copy-row values imply by telescoping that f_{i,k}-e_{i,k}=u_i for EVERY k. Thus for u_i=1, every copy of i changes from 0 to 1; for u_i=-1 every copy changes from 1 to 0; and for u_i=0 all copies agree.

Suppose S_+={i:u_i=1} is infinite. If each finite F subset S_+ were simultaneously contained in the support of some point of C, the closed subsets {x in C:x_i=1 for all i in F} would have the finite intersection property. Compactness would give a point of C containing all of S_+ in its support, contradicting C subset Fin(N). Hence some finite nonempty F subset S_+ has its all-ones cylinder disjoint from C. The corresponding forbidden pattern p_j appears in our enumeration. At the actual copies used in row p_j, every bit is 0 for e and 1 for f. Its weighted match score therefore increases from 0 to 2^m. Equal row values force slack value to increase by 2^m, impossible because both slack values belong to [0,2^m-1]. This contradiction proves S_+ finite. Interchanging e,f proves S_-={i:u_i=-1} finite.

Fix e in any nonempty row fiber. Every other assignment has a root sequence differing from e's at finitely many indices, hence there are at most countably many possible roots. The roots determine the entire assignment within that row fiber: equal roots imply all copies agree by the copy-row differences, and each pattern row then determines a unique binary slack block. Consequently every row fiber is at most countable. Note that total copy-coordinate differences can be infinite; the finiteness is on root indices, which suffices for countability by injectivity.

## 5. Realize row equality as a rational subsum map; dimension control

Write M_l=product_{i=1}^l (2B_i+1). Choose positive rational row weights t_l successively so that for l>=2,

  B_l t_l <= t_(l-1)/4,

and for all l>=1,

  B_l t_l <= 2^(-l^2-1) M_l^(-l).

These finitely many rational upper bounds are strictly positive. The first inequality implies t_l<=t_(l-1)/4, because B_l>=1. For every j, the later row tail T_j=sum_{l>j} B_l t_l satisfies T_j<=t_j/3. In particular sum_l B_l t_l is finite.

For each column v let c_v=sum_l t_l c_{lv}; this is a finite rational sum by local finiteness. It is nonzero: its first nonzero row j contributes magnitude >=t_j, while later contributions have total magnitude <=T_j<=t_j/3. Also sum_v |c_v|<=sum_l t_l B_l<infinity. Absolute convergence permits regrouping the signed subsum:

  sum_v e_v c_v = sum_l t_l (sum_v c_{lv} e_v).

Two assignments with different row vectors have a first differing row j, with integer difference of magnitude at least 1. Their scalar difference has a first contribution of magnitude >=t_j and later contributions bounded by T_j, since binary variable differences lie in {-1,0,1}. Therefore their scalar sums differ. Conversely equal rows imply equal scalar sums. Scalar fibers are exactly row fibers.

The prescribed fiber is closed in compact binary product space, by uniform convergence of the signed subsums. Root projection on it is a continuous bijection onto C and thus a homeomorphism. Section 4 excludes every uncountable fiber.

For the upper box dimension, the first l rows have at most M_l possible value vectors (each integer row value lies in [-B_i,B_i]). All signed subsums with a fixed prefix vector lie in an interval of radius T_l. Also T_(l-1)<=B_l t_l+t_l/3<2 B_l t_l<=2^(-l^2) M_l^(-l). For a small scale epsilon with T_l<=epsilon<T_(l-1), the entire signed achievement set can be covered by at most 3 M_l intervals of length epsilon (each prefix interval length <=2epsilon). Hence log N(epsilon)/log(1/epsilon) <= [log 3+log M_l]/[l^2 log 2+l log M_l], tending to zero. The tails strictly decrease to zero, so these scales exhaust all sufficiently small epsilon. Upper box dimension is zero.

Finally set a_v=|c_v|, strictly positive rational. Complement the binary variables for negative c_v to obtain a homeomorphism of binary product spaces; the positive subsum map differs from the signed one by a constant translation under this homeomorphism. Hence every fiber cardinality and topology is unchanged, as is dimension of the image. Since the positive series is summable, a nonincreasing rearrangement exists (only finitely many terms exceed any fixed positive threshold), and coordinate permutation is a homeomorphism preserving fibers. This proves the theorem.

For the Cantor–Bendixson consequence, every countable successor rank occurs for a nonempty countable compact metrizable ordinal interval, e.g. [0,omega^alpha] for each countable alpha>0. Applying the theorem separately to these spaces gives unbounded countable ranks across the class. No claim is made that one fixed series realizes all ranks.

## Lean correspondence and limits

- [CompactFiber12.lean](../sims/CompactFiber12.lean) exact blob 64ccfe824051295518008e2fdf76c5cc4386c9e4, SHA256 0053ea93be0e595c2b1ac88f152ee11752bc015f57b1f9ed1fe129111b897543: 21 named checks, including explicit positive power-of-two weights for every nonempty finite pattern, exact binary encoding and uniqueness, full-match exclusion, all simultaneous slack solutions, separation of full-sign changes, copy-difference propagation, and finite-prefix root determination.
- [CompactFiberCopies12.lean](../sims/CompactFiberCopies12.lean) exact blob c61772f665aac61afd4abc1bf1b1473f2dfc01ae, SHA256 bbfe433a072aa779601f9407866dd622ddca97d161700c85d54727fe512200db: 4 named checks, importantly actual_finite_disagreement and actual_root_injective for the actual per-occurrence copies and arbitrary equal (not necessarily zero) copy-row values. Their finite-forbidden-witness assumptions are exactly the compactness argument in Section 4. This avoids applying an abstract root-row model to assignments having nonzero copy rows.

Lean 4.36.0-rc2: run in sims/ directory, first lean --error=hasSorry -o CompactFiber12.olean CompactFiber12.lean, then LEAN_PATH=. lean --error=hasSorry CompactFiberCopies12.lean. All 25 named declarations checked with standard axioms only (propext, Classical.choice, Quot.sound). The topological embedding, finite intersection property, rational series regrouping and noncancellation with variable row norms, countable enumeration, and box dimension argument are written real/topological mathematics, not claimed kernel-checked.

## Literature boundary

The motivating original cardinal-function questions are Głąb–Marchwicki (2020), DOI 10.1007/s00025-020-01260-x, and survey arXiv:2512.17285v1, Sec. 6. The prior graph and ternary examples in this dossier are already independently mathematically accepted and their original counts reconciled. The current theorem asks a stronger fiber-topology question, not just the set of real values having a given multiplicity. A scoped search for prescribed countable compact representation fibers and their Cantor–Bendixson ranks did not locate an identical theorem; A83's concurrent general compact-fiber construction is relevant but the global absence of uncountable fibers is the new additional restriction here. Independent priority assessment pending; no additional original count.
