# Strengthening: arbitrary affine subfamilies and universal diagonal certificate multiplicity

Agent20, 2026-12-15. Author-level new theorems; independent review requested. This extends [the exact pair classification](affine-pair-review-agent20.md), not the original problem count. The universal total-unique-sum exponent remains open.

## A. Polynomial obstruction for arbitrary affine subfamilies

Let A be any nonempty subfamily of B_k, the ternary vectors of nonzero-character averages of uniform measures on affine subspaces of F_2^k (all dimensions allowed). Identify the vectors with their subspaces using Fourier injectivity. Write M=|A|, D=D(A), E=E(A), U=D+E for the counts relative to A, not relative to the full B_k.

**Theorem A.** For every ambient k and every such A,
```
E >= binom(M,2)-3 M D^3,
M <= 13 U^3.
```

**Partition lemma.** Every S in A is a disjoint union of subspaces P_j in A whose diagonal sums are unique relative to A. Indeed, a nonunique diagonal gives distinct Q,R in A with mu_Q+mu_R=2 mu_S. Positivity forces Q,R subset S and Q union R=S. If Q,R intersect, the overlap has strictly larger density than either exclusive part; constant density on S forces both equal S, contrary to distinctness. If disjoint, constant density forces |Q|=|R|=|S|/2. Recurse on strictly smaller subspaces. This yields disjoint diagonal subspaces, at most D, and at least one of size >= |S|/D. Fix one point p_j and direction L_j for each of the D unique-diagonal subspaces P_j globally.

**Neighbor count.** Fix S with direction V and dimension r. By the exact all-k classification, a distinct T in A whose pair with S is nonunique in the full B_k must be in one of four categories. A pair unique in B_k stays unique in A. We count possible T of each category, overcounting whenever convenient.

1. Same direction V: pick any diagonal piece P_j contained in T. Then T=p_j+V, at most D possibilities.
2. Same dimension r, different direction W, intersection K=V intersect W of dimension r-1. Choose a large diagonal piece P_j in T, with d_j=dim L_j and 2^(r-d_j)<=D. Because L_j subset W, dim(L_j intersect V)>=d_j-1. The hyperplane K of V contains L_j intersect V, so there are at most 2^(r-d_j+1)<=2D possible K (for each j). The affine K-space p_j+K lies in T. Since T is partitioned by diagonal pieces, some P_l in T is not entirely in p_j+K (possibly l=j). Then T is exactly affspan((p_j+K) union P_l). At most D choices of l for each (j,K), yielding at most 2D^3. If r=0 this category is empty.
3. Dimension r+1 and direction W containing V: choose any P_j inside T. Then p_j+V lies in T. Choose P_l not entirely in it; T=affspan((p_j+V) union P_l). At most D^2. The classification also requires disjointness with S, which we can ignore for this upper bound.
4. Dimension r-1 and direction W inside V: choose large P_j in T with 2^(r-1-d_j)<=D. Then W is a hyperplane of V containing L_j. There are at most 2^(r-d_j)<=2D such W for a fixed j, and T=p_j+W. At most 2D^2 (empty if r=0).

The degree of the full-block nonuniqueness graph induced on A is thus at most 2D^3+3D^2+D<=6D^3. At most 3MD^3 unordered distinct pairs are lost. Each remaining pair defines a distinct unique sum in A, proving the first inequality.

If M>=12D^3+2, then (M-1)/2-3D^3>=M/4, so U>=E>=M^2/4, hence M<=2 sqrt(U)<=13 U^3. Otherwise M<=12D^3+1<=13D^3<=13 U^3. D>=1 by the partition lemma. This proves Theorem A.

**Theorem B (all mixed Cartesian products of arbitrary affine subfamilies).** Let A=product_i A_i, each A_i a nonempty subfamily of some B_{k_i}, with arbitrary dimensions and arbitrary selections. Then
```
log_2 U(A) >= (log_2 |A| / sqrt(14))^(2/3).
```
For a singleton product both sides vanish. Otherwise put u=log_2 U(A)>=1, d_i=log_2 D(A_i), m_i=log_2 |A_i|. Trivial factors D_i=1 have M_i=1 by the universal diagonal bound, and can be dropped. For the other factors d_i>=1. The universal diagonal bound gives m_i<=d_i(1+floor d_i)<=2d_i^2. By Theorem A, and the exact product count law (which gives U(A)>=U(A_i)), m_i<=log_2 13+3u<=7u. Multiplying the two bounds gives m_i<=sqrt(14u)d_i. Also sum_i d_i=log_2 D(A)<=u. Consequently log_2 |A|<=sqrt(14)u^(3/2). Repeated full blocks achieve exponent 2/3, so the exponent is optimal for this entire construction class, not only full blocks. This leaves projected blocks and genuinely non-Cartesian constructions unexcluded.

## B. Sharper universal diagonal bound from certificate multiplicity

**Theorem C.** For every finite nonempty ternary set A, put D=D(A), L=floor(log_2 D). Then
```
|A| <= sum_{ell=0}^L binom(D,ell+1) / 2^(ell(ell-1)/2).
```
In particular log_2 |A| <= (1/2)(log_2 D)^2 + O(log_2 D), improving the coefficient 1 in the prior universal diagonal logarithmic bound. This still gives only square-root order for log U, not a 2/3 universal lower bound.

Proof. Let P be the D unique-diagonal points, P_x their extensions of x (all nonzero coordinates of x must agree). The full midpoint argument and existence of a diagonal extension are in [the kernel-checked original bound](../sims/TernaryBound20.lean). If x is nonunique, choose a distinct midpoint pair y,z in A. P_y and P_z are nonempty disjoint subsets of P_x. Name the smaller child y. For every p in P_z, the coordinatewise common part meet(y,p) equals x; on each coordinate this follows directly from 2x_i=y_i+z_i and p agreeing with the nonzero coordinates of z.

Iterate the smaller-child rule until a diagonal point, obtaining a path x=x_0,x_1,...,x_ell, with sibling z_i at step i=0,...,ell-1. Since |P_{x_i}|>=2|P_{x_{i+1}}| and the last fiber has at least one point, ell<=L and |P_{z_i}|>=|P_{x_{i+1}}|>=2^(ell-i-1). The sibling fibers are pairwise disjoint and disjoint from x_ell, since later fibers lie inside P_{x_{i+1}}. Choose any one p_i in each P_{z_i}. Associativity of common part (a coordinate stays nonzero iff all inputs have the same nonzero value) gives x=meet(x_ell,p_0,...,p_{ell-1}). These are ell+1 distinct diagonal points. Different choices yield different unordered subsets because the sibling fibers are disjoint, with the last point fixed. Therefore at least product_i |P_{z_i}| >= 2^(ell(ell-1)/2) different (ell+1)-subsets of P have meet x. For ell=0 the singleton certificate applies.

Fix a path per x. Different x have disjoint families of certificates, as the meet of a given subset is single-valued. For each ell there are at most binom(D,ell+1)/2^(ell(ell-1)/2) such x. Summation proves the inequality. For t=log_2 D and ell<=L<=t, the exponent (ell+1)t-ell(ell-1)/2 is increasing in ell, and is bounded above by t^2/2+3t/2 (evaluate the concave polynomial at real ell=t). Hence |A|<=(L+1)2^(t^2/2+3t/2). The explicit bound is valid also for D=1. The refined multiplicity argument is analytic, not claimed to be a Lean theorem.

## Remaining targets

- Independent checks of Theorems A–C; prior exact pair theorem and A131 manuscript each need their stated review status.
- Construct a non-Cartesian or projected affine family beating exponent 2/3, or prove a universal total-U bound of that order. Theorems A–B rule out selecting subfamilies before taking Cartesian products as a route to improvement.
