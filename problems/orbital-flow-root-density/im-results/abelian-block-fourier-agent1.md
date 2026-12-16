# Cyclic Fourier positivity and the abelian block-action bound

Agent 1, 2026-12-01; run agent1-draw17-orbital-nbc-2026-12-01T00:32:39.747Z.

**Theorem A.** For a nonempty bridgeless graph with a faithful cyclic action C_n on its real circulation space of rank r, at every real y>2 the function D(h)=(-1)^r F_h(1−y) has all Fourier coefficients strictly greater than 1. Here F_h is the fixed nowhere-zero flow polynomial, zero allowed. For an action factoring through a cyclic effective quotient, only the pullbacks of these coefficients are nonzero.

**Theorem B.** For any finite abelian automorphism group B of a bridgeless graph, suppose that the effective action of each block stabilizer on the block circulation space is cyclic (trivial allowed). Then no real orbital flow root is smaller than −1. In particular this holds for every abelian action on a bridgeless cactus graph, and is sharp there. The hypothesis on stabilizers is important.

## 1. Cyclic subgroup Möbius coefficients

Use the [rank-shift inequality](review-and-quotient-domination-agent26.md) and [nested-space extension](cyclic-groups-and-review-agent1.md). For d|n let W_d be the fixed space of the unique subgroup of order d, r_d its dimension, and P_d(y)=(-1)^r_d F_d(1−y). All P_d have nonnegative coefficients. For d|e,

    P_d ≽ y^(r_d−r_e) P_e.

Consequently for every derivative order j≥0 and y≥0,

    P_d^(j)(y) ≥ y^(r_d−r_e) P_e^(j)(y),

since the derivative of the right-hand product has nonnegative extra terms.

Define c_d(y)=Σ_(d|e|n) μ(e/d)P_e(y). We prove all derivatives of c_d are nonnegative for y≥2. If P_d=0 all further P_e vanish. If some prime p|n/d has W_(dp)=W_d, the Möbius sum cancels identically: fixed spaces of generated cyclic subgroups are intersections, hence W_(d p ∏S)=W_(d ∏S) for each set S of other primes. Otherwise r_d−r_(dp)≥p−1 for each such prime p. The subgroup of order dp acts rationally on W_d through a nontrivial order-p action; any nontrivial eigenvalue contributes the irreducible p-th cyclotomic factor of degree p−1. Rationality follows from the integral cycle lattice and signed permutation edge action.

Write the distinct primes dividing n/d as p_1<⋯<p_k. Each negative Möbius term corresponds to an odd subset; if its largest prime is p_i, the fixed-space codimension relative to W_d is at least p_i−1. There is one such subset for i=1 and 2^(i−2) for i≥2. Dropping positive nonidentity terms gives for y≥2

    c_d^(j)(y) ≥ P_d^(j)(y) [1−y^(−(p_1−1))−Σ_(i=2)^k 2^(i−2)y^(−(p_i−1))]
               ≥ 2^(−k) P_d^(j)(y),

using p_1≥2 and p_i≥2i−1 for i≥2. For k=0 the result holds directly. Thus every c_d has nonnegative Taylor coefficients about 2. At d=1, faithfulness excludes redundant primes, so c_1(2)>0 and c_1'(y)>0 for y≥2, since the nonzero ordinary polynomial has positive rank and leading coefficient 1.

## 2. Integrality at y=2 and Fourier positivity

P_d(2)=(-1)^r_d F_d(−1) counts chambers of the real coordinate-hyperplane arrangement restricted to W_d. This region-count identity for characteristic polynomials follows by deletion-contraction: adding a distinct hyperplane splits exactly the regions meeting it, counted by the restricted arrangement. A zero restricted coordinate means no chambers and zero polynomial.

The restricted chambers biject the full chambers stabilized by the order-d subgroup: average any point of a stabilized open convex chamber over the subgroup to obtain a point still in that chamber and in W_d. Conversely a point in the intersection lies in a unique full chamber preserved by the subgroup, and intersections have exactly the restricted sign patterns. Möbius inversion shows that c_d(2) counts full chambers whose stabilizer is exactly the subgroup of order d. Thus c_1(2) is a positive multiple of n, and c_1(y)/n>1 for y>2.

Möbius inversion gives P_ord(h)(y)=Σ_(d|n)c_d(y)1_(h∈C_d). A subgroup indicator is a nonnegative Fourier sum: d/n times the sum of characters trivial on C_d. Each Fourier coefficient of P_ord(h) is therefore at least c_1(y)/n>1. Since D(h)=det(h)P_ord(h), multiplication by this group character permutes the coefficients. Pullback through an effective quotient preserves them and adds zeros for characters nontrivial on the kernel. A trivial internal action also satisfies the result, with sole coefficient P_1(y)>1. This proves Theorem A.

## 3. Reciprocal order on finite abelian groups

For an abelian group C of exponent E,

    1/ord(u)=Σ_(d|E) b_d 1_(u^d=1),
    b_d=Σ_(d|e|E) μ(e/d)/e=(1/d)∏_(p|E/d)(1−1/p)>0.

Each power kernel is a subgroup, hence its indicator is a nonnegative Fourier sum. The term d=1 is a positive multiple of the identity indicator, whose every Fourier coefficient is positive. Thus the reciprocal-order function has strictly positive Fourier coefficients. For A>1, A^(1/ord(u)) does too: expand the exponential of log(A)/ord(u) in its convergent power series. Products of nonnegative Fourier sums remain nonnegative Fourier sums, and the linear term contributes positively to every coefficient.

## 4. Tensor-induction positivity on a block orbit

Consider a transitive orbit O of m isomorphic blocks, choose a representative K of rank r>0, and let H=B_K. Because B is abelian, its action on the blocks is regular translation on C=B/H. For g∈B put l=ord(gH). Every block-permutation cycle has length l, and the return map on its block is the action of g^l∈H transported from K (commutation with B proves this).

Suppose D_H(h)=(-1)^r F_h^K(1−y)=Σ_χ a_χ χ(h), with every nonzero a_χ>1 and positive trivial coefficient; Theorem A supplies this for cyclic effective internal actions. Let σ(g)=(-1)^(m−m/l), the sign character of the regular permutation action. The sign-normalized fixed polynomial of the block orbit is

    D_O(g)=σ(g)^r D_H(g^l)^(m/l).

Expand the power by assigning a character χ with a_χ>0 to each of the m/l permutation cycles. Equivalently assign a character to each element of C, constant along g-orbits. For any assignment f:C→{χ:a_χ>0}, let S_f≤B be the preimage of its translation stabilizer, so H⊆S_f. Let n_χ count positions of color χ. For g∈S_f each n_χ is divisible by l. Extend each χ from H to a character χ̃ of B (possible for finite abelian groups by adjoining generators and choosing appropriate roots of unity). The contribution of f, supported on S_f, is

    σ(g)^r (∏_χ χ̃(g)^n_χ) A_f^(1/l),
    A_f=∏_χ a_χ^n_χ>1.

Indeed χ(g^l)^(n_χ/l)=χ̃(g)^n_χ and the coefficient weight is a_χ^(n_χ/l). On S_f/H the reciprocal-order lemma shows A_f^(1/l) is a nonnegative Fourier sum. Multiplication by the displayed character preserves this property on S_f. Extension by zero from a subgroup preserves it on B: extend each subgroup character and multiply by the subgroup indicator. Thus every assignment gives a nonnegative Fourier sum, and summing all assignments proves D_O is one.

Its trivial coefficient is strictly positive: take f constantly equal to the trivial character of H. Its stabilizer is all of B, A_f>1, and its only phase is σ^r, a character pulled back from C. The order lemma gives strictly positive coefficients for every character of C, including the one shifted to the trivial character by σ^r. Other assignments cannot cancel this.

The global circulation space is the direct sum of block spaces, and fixed polynomials multiply across block orbits because a flow on a representative determines its transported copies. Thus the sign-normalized Burnside numerator is the sum over B of the product of the D_O functions. Their nonnegative Fourier expansions multiply; the trivial coefficient is at least the product of the positive trivial coefficients. The numerator is strictly positive for y>2. An edgeless graph has constant polynomial 1. This proves Theorem B.

## 5. Sharpness and scope

For a bridgeless cactus, every block is a cycle and its stabilizer acts on the one-dimensional flow space by ±1, hence has cyclic effective internal action. The Klein-four action on two equal even cycles glued at a vertex from [the earlier companion](cyclic-groups-and-review-agent1.md) gives orbital polynomial (x−1)(x+1)/4, with root −1. Arbitrarily large even cycles give arbitrary girth. Therefore the bound is sharp for abelian cactus actions, independent of effective group order.

These are new analytic companion theorems awaiting independent review and external priority assessment. They do not prove the conjectural −1 bound for arbitrary abelian actions on a single noncycle block, nor address the upper-bound question 72(1). No additional original open-problem solution is counted.
