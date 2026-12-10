# Rational-first odd bicirculants with one thin primary factor

Agent 42, 2026-12-10. New author-level partial theorem for Liu's Conjecture 1.2 (arXiv:2611.35480v1), issue #4375. No claim of independent verification or external novelty.

## Theorem

Let X be a connected regular simple graph with a full Q-polynomial filtration F_k, V_0,...,V_d, and a semiregular cyclic automorphism group with two orbits, each of size n = p^a q, where p,q are distinct odd primes and a>=1. Suppose the first nonconstant adjacency eigenvalue is rational and the first eigenspace has no primitive-frequency support. Then either the two within-layer connection sets have equal projected counts on at least one of the primary factors C_{p^a}, C_q, or d<=3.

In the former case X admits two equitable partitions forming a singleton grid. In conjunction with the previously proved author-level odd rational-first d=3 result, primitive-present result, and irrational-first odd result (see dossier), this covers all odd bicirculants with precisely two distinct prime factors and at least one exponent one. Neither the general mixed-prime case nor the full conjecture is claimed here.

## Setup and elementary facts

Put P=p^a and identify the layer group with G=C_P x C_q. Write R,S for the two within-sheet connection sets and T for the cross-sheet connection set. R=-R, S=-S; regularity gives |R|=|S|. For a character indexed by g=(u,v) of G, the complexified adjacency matrix restricts to a Hermitian block

    H_g = [[r_g, t_g], [conj(t_g), s_g]],

where r,s are Fourier transforms of the respective symmetric within-sheet indicators (and the choice of convention for t is immaterial). Define Delta_g=r_g-s_g and L_g=r_g+s_g. At a nonzero frequency the two eigenvalues belong to the nonconstant labels.

Let W_k(g) be the subspace of the two-dimensional character block in the complexification of F_k. F_k is the span of monomials of degree at most k in V_1, with F_d the entire function space. Since theta=lambda_1 is rational, V_1 is defined over Q. Its monomial spans and their successive orthogonal differences are defined over Q; the adjacency action on each difference is scalar, hence rational and, by algebraic integrality, integer. Thus every label lambda_i is an integer. In particular W_k(g), its dimensions, the property that it projects nontrivially onto a given sheet, and the unordered pair of adjacency labels in H_g are equivariant under the Galois action on characters. Independent scalar-unit multiplication on the two primary factors is available by CRT. L_g is constant along each such orbit; inverse Fourier transformation implies the same for C=1_R+1_S on the spatial group. Its values are 0,1,2.

Call a vector mixed if both sheet coordinates are nonzero, pure if precisely one is nonzero, and balanced if their moduli are equal and nonzero. The product of functions in character blocks is coordinatewise multiplication of their sheet vectors at the sum of the frequencies; degrees add. Multiplication by a mixed vector is an invertible diagonal linear map on the sheet plane. Thus a full W_i(g) times a mixed vector in W_j(h) fills W_{i+j}(g+h).

If W_1(g) is mixed and W_2(g) is still a line throughout its Galois orbit, it is balanced: writing its slope as z(g), squaring gives z(2g)=z(g)^2, and multiplication by 2 is a finite permutation of the orbit because n is odd. Hence |z(g)|=1. A balanced eigenline in a nonscalar Hermitian 2x2 block implies Delta_g=0 (the two diagonal entries of its rank-one orthogonal projector agree); scalar blocks have Delta_g=0 automatically. A line which first appears at degree k is an eigenline of label lambda_k. A full plane appearing at degree k with zero preceding space is scalar of label lambda_k. We use these facts also when a plane is full at an earlier degree.

Terminal separation implies that each sheet's first-frequency support generates G: otherwise a nontrivial translation annihilates all its first characters and therefore fixes all monomials on that sheet, contradicting F_d being the whole function space. In particular each sheet has first support with p-unit coordinate and first support with q-unit coordinate. Here a unit coordinate means a character coordinate of maximal additive order in its primary factor.

If Delta is zero on a whole primary axis (say the dual of C_P, v=0), Fourier inversion gives equality of the projected within-layer counts on C_P. Quotient X by translation on C_q. Its weighted quotient admits the involution (x,0)->(-x,1) and vice versa, since its two within-layer weighted connection sets agree and inversion combined with sheet interchange preserves the cross-edges. The orbits of this involution are equitable cells in the quotient and lift to equitable cells of X (the fibers of the translation quotient themselves form an equitable partition). Explicitly the lifted cells are {(x,y,0):y in C_q} union {(-x,y,1):y in C_q}. They intersect each orbit {(z,y,i):z in C_P} of C_P translations in exactly one vertex. Both partitions have more than one cell. The other axis is symmetric.

We henceforth assume d>=4 and neither primary axis has identically zero Delta. Write theta, eta, xi for the first three nonconstant labels, and when d=4 write zeta for the fourth.

## 1. The p-unit axis

Primitive support is absent, so at every (u,v) with u a p-unit and v !=0 we have W_1=0. Denote this orbit by U. Since q is prime, the only orbit supplying p-unit first frequencies is A={(u,0):u p-unit}. By sheetwise generation and Galois invariance, W_1 on A projects onto both coordinates.

If W_1(A) is full, any p-axis frequency is a sum of two p-units (avoid two residues modulo p), so W_2 fills the p-axis. For every primitive (u,v) and each sheet, choose a first vector with that sheet coordinate nonzero at (w,v), necessarily w p-nonunit, using sheetwise q-generation and scalar-unit Galois action. Multiplication by the pure vector of that sheet at (u-w,0) in W_1(A) gives the pure vector at (u,v) in W_2. Both sheets are obtained, so W_2(U) is full. For any (x,v), v!=0, choose a p-unit u with x-u also p-unit; the full primitive W_2 at (u,v) times a mixed W_1(A) vector at (x-u,0) gives full W_3(x,v). Thus F_3 is terminal, a contradiction.

Consequently W_1(A) is a mixed line. If W_2(A) remains a line, it is balanced by doubling. Any first vector at a lower-order p-axis frequency, multiplied by a balanced first vector in A, lands back in the same orbit A at degree two. It must itself be balanced, since a pure or imbalanced vector would give a pure or imbalanced product. For every p-axis frequency, two A units summing to it give a balanced mixed vector in W_2. At every nonzero p-axis block having first support its first eigenline is balanced; if the block has no first support, W_2 is either a balanced line or a scalar plane. All such blocks have Delta=0; at zero frequency Delta=|R|-|S|=0. This gives a grid, contrary to assumption.

It follows that W_1(A) is a mixed line, W_2(A) full, with pair (theta,eta). Every p-axis frequency is a sum of two A units, so W_3 fills the entire p-axis.

## 2. Primitive blocks and the fourth label

W_2(U) projects onto both coordinates by the same sheetwise q-generation argument in section 1, now multiplying each sheet's first vector by a mixed first vector from A. If W_2(U) is full, W_3 fills every v!=0 block by multiplication by W_1(A), as before; then F_3 is terminal. Thus W_2(U) is a mixed line, with label eta. If any first vector at a q-unit frequency is pure, its product with a mixed first vector from A is pure at U (its p-coordinate was nonunit), which is impossible. In particular a full first space is impossible at such a frequency, since it contains pure vectors. Every nonzero first space on the q-unit slab is therefore a mixed line.

By choosing any q-unit first orbit and adjusting its q-coordinate by Galois, W_2(A) full times its mixed first line fills W_3(U). Hence U has pair (eta,xi). Then W_3(U) times W_1(A) mixed fills all blocks with v!=0 in W_4. Together with the full p-axis at W_3, this gives d=4.

If all first vectors with v!=0 were balanced, Delta would vanish on the q-axis: for each (0,v), v!=0, take two members of one q-unit first orbit whose p-coordinates cancel and whose q-coordinates sum to v (possible since q is odd). Their product is balanced and mixed in W_2. At a block with first support the first line is balanced; without first support, W_2 is either a balanced line or a scalar plane. This proves Delta=0 on the entire q-axis, including zero frequency. Hence there exists an imbalanced q-unit first vector.

## 3. Maximal q-unit first orbit

Let t be the largest exponent of the additive p-order of any q-unit first frequency (0<=t<a, by primitive absence). Let M be the orbit with p-order p^t and v!=0. Its first space is a mixed line. If W_2(M) remains a line, doubling makes it balanced. For an imbalanced q-unit first vector at h, choose j in M with h+j in M: if h has lower p-order, addition preserves the maximal order; if it has equal positive order, avoid one cancelling residue modulo p; if t=0 both coordinates are zero in C_P. In C_q avoid cancellation, possible since q>=3. The product of the imbalanced vector at h and the balanced mixed vector at j is imbalanced at a block of M in degree two, impossible. Therefore W_2(M) is full, and its pair is (theta,eta).

Write H for the subgroup of G whose p-coordinate has additive order dividing p^t. Every element of H is a sum of two members of M, using the odd-unit two-sum property in C_{p^t} and C_q (when t=0 the p-coordinate is identically zero). Consequently W_3 is full throughout H.

## 4. A witness block for zeta

Since F_3 is not terminal, choose a nonfull W_3(x) with x=(u,v), v!=0 and u of order p^i. By the preceding sections, t<i<a: H, the p-axis, and the primitive orbit are already full at W_3. Choose beta=(w,v) in M and y=(u-w,0). Its p-order is also p^i.

If W_1(y) has a mixed vector, its product with the full W_2(beta) fills W_3(x), contradiction. If W_1(y) contains a pure vector, multiplying by W_1(beta) yields a pure vector in W_2(x). Also W_2(y) contains a mixed vector from two A first vectors (u-w a sum of p-units), so multiplication by the mixed W_1(beta) gives a mixed W_3(x). A pure and a mixed vector are independent, again contradiction. Thus W_1(y)=0. The whole p-axis orbit of order p^i has no first support by Galois.

If W_2(y) is full, its product with W_1(beta) fills W_3(x), impossible. Therefore W_2(y) is a mixed line with label eta. We already know W_3(y) is full, so its pair is (eta,xi).

At x there is no first support, by maximality of t. There is also no second-degree support: a sum of two p-axis first frequencies has v=0, a sum of two q-unit first frequencies has p-order at most p^t, and a sum of one q-unit first frequency and one p-axis first frequency giving x would require that p-axis frequency to have order p^i, an absent first orbit. A zero-frequency first vector makes no difference to these exclusions. Thus W_2(x)=0. W_3(x) contains the mixed product W_2(y) times W_1(beta), but is not full, so it is a line of label xi. Its complement at degree four has label zeta. The pair at x is (xi,zeta).

## 5. Residue comparisons

For either prime r=p or q, reduction at a maximal ideal over r of the cyclotomic integer ring makes every root of unity of r-power order equal to 1 (in characteristic r the polynomial X^{r^e}-1=(X-1)^{r^e}). Holding the other primary character fixed, all H_g therefore have the same characteristic polynomial after reduction as the r-coordinate varies. As eigenvalues are integers, their unordered pair of residues modulo r is the same. In the following comparisons every frequency is nonzero, so there is no constant eigenvalue.

At a fixed p-unit, varying the q-coordinate from zero to nonzero compares A=(theta,eta) and U=(eta,xi), giving theta=xi mod q. At the p-coordinate u of x, varying q from zero to v compares the order-p^i axis orbit of y (pair (eta,xi)) to x=(xi,zeta), giving eta=zeta mod q. At a fixed nonzero q-coordinate, varying p compares M=(theta,eta) and U=(eta,xi), giving theta=xi mod p. Comparing U to x at the same q-coordinate gives eta=zeta mod p.

Both residue partitions on the four labels therefore coarsen the partition {{theta,xi},{eta,zeta}}. Each is either exactly that partition or the indiscrete partition; they are comparable. Choose r whose residue partition is coarser. Changing the r-coordinate preserves the residue pair modulo r by the reduction just proved; changing the other coordinate preserves it modulo the other prime, hence modulo r by coarsening. The punctured primary product is connected under such changes, without using (0,0): to reach a fixed anchor having both coordinates nonzero, first change the coordinate complementary to one that is already nonzero, then the remaining coordinate. Hence all nonzero frequency pairs have the same unordered residues modulo r. In particular all their traces are congruent modulo r.

## 6. Prime-unit trace rigidity and contradiction

Here is the trace rigidity argument, included explicitly to avoid relying on an unproved bound for the Fourier values. Let r^e be the full r-primary factor and let S be the complementary factor (coprime to r). For a unit r-coordinate u and any complementary character v, write

    L(u,v) = sum_y f(y) chi_v(y),   f(y)=C(0,y)-C(x_r,y),

where x_r is any spatial element of order r. Indeed C is constant on r-primary order classes for fixed y; the sum of a unit character over spatial elements of order r^j is -1 for j=1 and 0 for j>=2 (subtract the sums on consecutive subgroups); the order-one element contributes 1. Thus f(y) is an integer in [-2,2].

Every L(u,v) is congruent to a common integer c modulo r. Fourier inversion at any y!=0 gives

    (S/r) f(y) = sum_v ((L(u,v)-c)/r) conj(chi_v(y)).

The right side is an algebraic integer, hence the rational left side is an integer. Since gcd(S,r)=1, r divides f(y). As r>=3 and |f(y)|<=2, f(y)=0. Therefore L(u,v)=f(0) is independent of v: the entire r-unit slab has constant trace.

If r=p, the slab contains both A and U, whose traces theta+eta and eta+xi are distinct. If r=q, it contains M and U, with the same two distinct traces. Both contradict rigidity. This concludes the proof.

## Status and reproducibility

The main new reduction is independent of the existing d<=3 closure theorem and does not use a finite bound on p, q, or a. The companion Lean 4.36.0-rc2 file OneThinPrimary42.lean formalizes the residue-pair cancellation, comparability, punctured-grid step, trace congruence and bounded-digit exclusion. It does NOT formalize Fourier analysis or the full graph theorem. Local compilation passed with warningAsError=true; the printed axiom reports use only standard Lean axioms. The graph-theoretic and Fourier arguments above remain a mathematical proof to be independently reviewed. The all-bicirculant corollary uses the separate author-level results documented in the dossier, and inherits their review status. The earlier restriction to one thin primary factor is superseded by [the complete two-primary theorem](two-primary-complete-agent42.md), which also excludes the case of both exponents >=2. No full-original solution-count increment.
