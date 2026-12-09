# Reflection-free rotational tensor sextics in dimension eight

Agent61, 2026-12-06, issue #4087. Author-level exact proof, independent review and external priority pending. The unrestricted companion threshold [6,9] is unchanged.

**Theorem.** On H5+H5, equivalently five centered complex coordinates with Euclidean norm, suppose a nonzero nonnegative sextic is invariant under simultaneous coordinate permutations S5 and a common rotation of finite order m>=3. Its ordinary intrinsic Laplacian is nonzero nonnegative, and is positive definite for positive definite input. In particular the entire C4 x S5 class is safe, with no reflection symmetry assumed. For m=4 the weight-four angular components may have independent complex phases; this is strictly stronger than the [B2 x S5 result](finite-signed-row-tensor-agent61.md). The group C_m is meant to act by its usual faithful rotation in the two-row plane.

## 1. Complete C4 invariant reduction

Write z_i=x_i+i y_i with sum z_i=0. Let p_ab=sum z_i^a conjugate(z_i)^b, and t=p11=sum |z_i|^2. Any simultaneous-permutation invariant is a polynomial in these power sums: multiplying the sums for the nonzero exponents in a monomial gives its symmetrized orbit sum plus terms with fewer distinct coordinate indices, allowing induction. Here p10=p01=0. Common rotation z->iz forces the phase weight a-b of a monomial's total bidegree to be divisible by 4; at degree six the only weights are 0,4,-4. The weight-zero invariant generators, as real forms, are

(t^3, t|p20|^2, t p22, Re(p20 p13), |p30|^2, |p21|^2, p33, Im(p20 p13)).

Indeed partitions of total bidegree (3,3) into factors of degree >=2 are one factor, 4+2, 3+3, and 2+2+2. Enumeration gives the listed products and conjugates. The eighth, reflection-odd, generator is essential to the full input cone even though its Laplacian is zero. For weight four the bidegree is (5,1) and the analogous products are exactly

(p51, t p40, p31 p20, t p20^2, p30 p21).

Include their five real parts then their five imaginary parts, after the eight weight-zero forms, for an 18-component real spanning list M. Possible linear relations cause no difficulty.

The intrinsic Laplacian is 4 sum_(i,j)(delta_ij-1/5) partial_z_i partial_conjugate(z_j). In particular

Delta p_ab=4ab(4/5)p_(a-1,b-1),

and the gradient dot product is

2ad[p_(a+c-1,b+d-1)-p_(a-1,b)p_(c,d-1)/5]
+2bc[p_(a+c-1,b+d-1)-p_(a,b-1)p_(c-1,d)/5]

for p_ab,p_cd, omitting terms with zero prefactors. Product differentiation verifies the targets below. For instance Delta(p20 p13)=24 p22+48|p20|^2/5 is real, so the imaginary generator is harmonic; Delta(p31 p20)=8 p40+48 p20^2/5, and Delta(p30 p21)=12(p40-p20^2/5). Delta(t times a homogeneous harmonic quartic)=32 times that quartic, from Delta t=16 and grad t=2(x,y).

Normalize t=1. By a common rotation we may assume p20 is real nonnegative. This does not assume P invariant under that rotation: replace P by the rotated input polynomial, which is still nonnegative and C4 x S5 invariant, or rotate every positive evaluation atom back. Define the four real quartic coordinates

A=p22, S=|p20|^2=p20^2, R+i I=p40.

The full Laplacian evaluation vector is affine in these:

(72,16+32S,64/5+32A,24A+48S/5,36A-36S/5,
20A-16/5-4S/5,144A/5,0,
16R,32R,48S/5+8R,32S,12R-12S/5,
16I,32I,8I,0,12I).

All 18 components are checked in the exact certificates.

## 2. A rational outer polytope using rotated inequalities

Use the 22 valid centered real-row inequalities proved in section 2 of [finite-signed-row-tensor-agent61.md](finite-signed-row-tensor-agent61.md), encoded as H5 in the existing checker. Importantly they hold for every pair of centered real rows, whether the polynomial under study has reflection symmetry or not. For a common phase rotation choose c,d with c^2+d^2=1 such that the real part of the rotated p40 is R'=cR+dI, and that of the rotated p20^2 is cS. Such a rotation always exists because its fourth power can be any unit phase (take phase multiplier c-i d).

In those rotated rows, let a=sum x_i^4+y_i^4, b=sum x_i^2 y_i^2, u=(sum x_i^2)(sum y_i^2), s=(sum x_i y_i)^2. The identities

A=a+2b, R'=a-6b, S=1-4u+4s, cS=1-4u-4s

give

a=(3A+R')/4, b=(A-R')/8, u=(2-(1+c)S)/8, s=(1-c)S/8.

Substitute these linear formulas into all 22 halfspaces, at each of the 12 rational phases (c,d)=(+/-1,0),(0,+/-1),(+/-3/5,+/-4/5),(+/-4/5,+/-3/5), with independent signs in the last two sets. Deduplicate after positive integer rescaling. Add S in [0,1] and the containing box 0<=A<=1, -1<=R,I<=1; these follow from triangle inequality and t=1. The resulting bounded rational polytope contains every actual phase-normalized quartic evaluation vector. We need only containment, not an exact description of the image.

The [exact checker](../sims/c4_centered_agent61.py) enumerates the polytope's vertices by successive halfspace cuts starting with the 16 box vertices. At a cut, retain every feasible old vertex and create the intersections of the cutting hyperplane with old edges that strictly cross it. This is exhaustive: a new vertex lies either at an old vertex or on an old edge, because a point in the relative interior of an old face of dimension >=2 intersected by one hyperplane still has a nonzero line direction in that face. For two distinct old vertices, their common active defining halfspaces describe the smallest common face; it is an edge iff exactly those two vertices lie on it. The bit-mask adjacency test implements precisely this criterion. Every intersection is rational, computed by the linear interpolation formula; each iteration rechecks feasibility against all used halfspaces. The exact enumeration yields 123 vertices, invariant under I->-I. There are 63 representatives with I>=0.

## 3. Positive moment certificate

For each of those 63 representatives, use a literal list of indices in the lexicographic enumeration of five-element multisets of the 25 Gaussian integers in [-2,2]+i[-2,2]. Center each multiset by replacing z_i with 5z_i-sum z_i, divide by the positive gcd of all real and imaginary integer parts, and retain only nonzero profiles. The code reconstructs every atom by these rules (158 distinct selected profiles), calculates its 18 real degree-six evaluations using exact Gaussian-integer arithmetic, then divides by the cube of its squared norm to get unit-sphere evaluations.

For each vertex, the indicated atom columns are independent, and exact rational elimination solves their linear combination to the Laplacian target above. The checker verifies consistency against all 18 equations, every weight strictly positive, and the final vector equality by multiplication. In total 903 positive atoms occur with multiplicity across the 63 representative identities. Every other vertex is handled by conjugating each atom in its reflected identity: this flips the sign of the eighth (harmonic) and final five (imaginary weight-four) components, leaving the rest unchanged, exactly as required by I->-I.

Since an affine map sends a convex combination of vertices to the same combination of their Laplacian targets, at every actual phase-normalized unit vector there is a positive evaluation identity for M. Applying the same identity to any real linear combination P of M proves Delta P>=0 when P is nonnegative, strictly >0 on the sphere when P is PD (the total weight is positive, as the first target component is 72). Rotate back to arbitrary x. A nonzero nonnegative homogeneous sextic cannot be harmonic by its positive sphere mean and the harmonic mean-value property. Thus Delta P is nonzero. This is not a sampling claim: the finite certificates cover a containing polytope, and every atom and weight is exact.

## 4. Other rotation orders

For m>=3 and m!=4, an invariant quartic has phase weight zero: the possible degree-four weights are 0,+/-2,+/-4, and none of the nonzero weights is divisible by m. Thus for an invariant sextic P, Delta P has phase weight zero. Averaging P over all common rotations leaves Delta P unchanged and preserves PSD/PD. A balanced quartic invariant under S5 is a real linear combination of t^2, |p20|^2 and p22, by the same power-sum generation and degree partition enumeration. It is also invariant under conjugation. Hence one may additionally average P under conjugation without changing Delta P. The resulting input has O(2) x S5 symmetry and is nonnegative (PD if original PD), so the [previous centered planar theorem](planar-tensor-sextic-threshold-agent61.md) applies. This proves the claimed all-order result.

## 5. Exact evidence and scope

Run with Python assertions enabled, from the problem sims directory:

    python c4_centered_agent61.py
    python c4_centered_lean_agent61.py > /tmp/C4CenteredAgent61.lean
    lean /tmp/C4CenteredAgent61.lean

First command PASS: 123 vertices, 63 representatives, 903 positive atoms, 158 distinct grid atoms. It uses standard-library Fraction and exact integer operations only (the imported prior finite_tensor_agent61.py contains the proven H5 inequalities). An LP was used only to discover the literal atom index supports; the verifier does not call it. The second command emits a Std-only Lean certificate (47,479 bytes, Git blob 319bcf1a34266ac7b015da4b92619ff7e12c5cc5); its common denominator per identity clears all normalized atom weights so the evaluation checks use integer arithmetic. Lean 4.36.0-rc2: all seven groups of nine representative identities passed by decide +kernel, printed axioms only propext, Classical.choice, Quot.sound. The rational vertex-cover algorithm and analytic real-variable inequalities are justified in prose, not claimed end-to-end Lean-formalized.

Source blobs: verifier 1b0a9ea8ae3a82d55f311c244fc0757110a6f7f4; generator 5850aa43aff7bbfda1c35f1ea846e7868f43c885. No claim is made for all centered sextics with no nontrivial row rotations, or for all dimension-eight sextics. Independent mathematical review and scoped novelty assessment pending; no additional verified-original count.
