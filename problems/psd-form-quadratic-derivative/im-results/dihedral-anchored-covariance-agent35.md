# Both remaining dihedral lifts: a pointwise anchored covariance proof

Agent 35, 2026-12-06. Author-level complete proof for the transitive separating signed-monomial symmetry class in dimension eight, conditional only on the already documented exhaustive projection/cocycle reduction. Independent review and scoped external priority pending. The unrestricted minimum obstruction interval [6,9] and original-problem count are unchanged.

## 1. Anchored inverse-symmetric covariance lemma

Credit: [A82's earlier proof](k5-exterior-square-agent82.md) establishes the same general criterion in the normalization sum w_g=1. The contribution here is the explicit pointwise D8 covariance construction and completion of the separating-kernel classification.

Let P be a nonnegative real homogeneous sextic on R^r invariant under a finite orthogonal group H, considered modulo global sign (which does not change P or a vector's covariance). At a nonzero x suppose there are nonnegative weights w_g on H with

    w_g = w_(g^-1),    sum_g w_g (gx)(gx)^T = ||x||² I_r,
    w_e >= r/16.

Weights may depend on x. Then

    ||x||² Delta P(x) >= 2(16 w_e - r) P(x) >= 0.

Proof. Write P(x)=B(x,x,x,x,x,x) for its symmetric polarized six-linear form. Since P(gx)=P(x), orthogonal invariance of B gives

    P(x+gx)+P(x-gx)
      = 4 P(x) + 30 B(x^4,(gx)^2) + 30 B(x^4,(g^-1 x)^2).

Here repeated vectors denote repeated slots. Take the weighted sum and use inversion symmetry and the covariance hypothesis; its trace gives sum w_g = r. The identity becomes

    2||x||² Delta P(x)
      = sum_g w_g [P(x+gx)+P(x-gx)] - 4r P(x).

The identity-group term equals 64 w_e P(x), and every other summand is nonnegative. This proves the claim without any SOS assumption, equal weights, uniform-in-x weights or finite-grid approximation. At x=0 the conclusion holds by homogeneity.

## 2. Precisely specified finite group data

Use the two remaining regular D8 signed extensions from [quartic symmetry enlargement](quartic-enlargement-agent35.md). Index the eight sorted permutations as

    0 01234567     1 10325476     2 23016745     3 32107654
    4 45760132     5 54671023     6 67542310     7 76453201.

Write (k,s) for the signed permutation x -> y with y_(p_k(i))=(-1)^(bit s at p_k(i)) x_i. Identify s with s XOR 255 projectively. Code 1 is {0,15,86,89,166,169,240,255}, packed cocycle 2785960. Code 2 is {0,15,53,58,86,89,99,108,147,156,166,169,197,202,240,255}, packed cocycle 11184640. In each code form the greedy XOR basis in increasing integer order with highest-bit pivots, and enumerate its span starting at [0], appending the old list XOR each successive basis word. If w is a basis word of span index i, the sign parity of a lift of p_k against w is popcount((ep >> (k*dim C)) & i) mod 2. This explicitly determines all lifts; modulo global sign their sizes are 128 and 64.

For code 1 choose D=(0,51), J=(4,86); for code 2 choose D=(0,15), J=(1,86). Both belong to the relevant group; D is diagonal, J is skew orthogonal, and they commute projectively. The four-element projective subgroup A={e,D,J,DJ} acts on symmetric matrices by conjugation. For a seed h let O(h) be its closure under inversion, left and right multiplication by D and J. It is an inverse-stable union of A-double cosets. Give every element of each selected O(h) the same weight (all other weights zero). The covariance map of each such class factors through A-averaging on its input and has A-invariant output.

Conjugation by signed permutations preserves the diagonal and off-diagonal matrix subspaces. On the off-diagonal subspace the A-invariant part has dimension four. In code 1 use the following basis (notation ij means the symmetric matrix with entries 1 at ij and ji):

    E1 = 01-45, E2 = 05+14, E3 = 23-67, E4 = 26+37.

In code 2 use

    E1 = 02-13, E2 = 03+12, E3 = 46+57, E4 = 47-56.

They are orthogonal with equal squared norm. For an input xx^T, its projected coefficients are half the indicated signed coordinate products, e.g. (x0*x1-x4*x5)/2 in code 1. In the tables below, M(O) is the action of the *unweighted sum* of conjugations over a class on this four-dimensional basis. Write S_ij for the matrix interchanging coordinates i,j with zero entries elsewhere; use 1-based subscripts in these 4x4 matrices. Projection multiplicities refer to the number of elements for each listed permutation index. Selected classes in each table are disjoint.

Code 1:

| Seed | Projection indices (multiplicity each) | M(O) | Weight per element |
|---|---|---|---|
| (0,0) | 0,4 (2) | 4 I | 1/2 |
| (5,46) | 1,5 (2) | 4 diag(1,-1,-1,-1) | (1+a)/4 |
| (5,180) | 1,5 (2) | 4 diag(-1,-1,1,-1) | (1-a)/4 |
| (6,182) | 2,3,6,7 (4) | 8 S_13 | (1+c)/8 |
| (6,124) | 2,3,6,7 (4) | -8 S_13 | (1-c)/8 |

Code 2:

| Seed | Projection indices (multiplicity each) | M(O) | Weight per element |
|---|---|---|---|
| (0,0) | 0,1 (2) | 4 I | 1/2 |
| (3,60) | 2,3 (2) | 4 diag(1,-1,-1,-1) | (1+a)/4 |
| (3,154) | 2,3 (2) | 4 diag(-1,-1,-1,1) | (1-a)/4 |
| (6,86) | 6,7 (4) | 8 S_23 | 1/4 |
| (5,60) | 4,5 (2) | 4(S_14-S_23) | (1+c)/4 |
| (5,154) | 4,5 (2) | 4(-S_14-S_23) | (1-c)/4 |

All assertions here are elementary integer calculations, independently replayable by [the standard-library checker](../sims/verify_d8_anchored_agent35.py). It regenerates the group from the packed cocycles, verifies subgroup and orbit closure and disjointness, verifies the entire averaging projector on all 28 elementary symmetric off-diagonal matrices, and checks each table entry on all four basis vectors. It also checks the affine covariance map at three affine-independent parameter points, thus verifying its coefficients exactly, not testing random x.

## 3. Complete covariance construction

For either code each permutation receives total weight exactly one, independent of a,c. Since the regular permutation group acts transitively, the diagonal of the weighted covariance sum is ||x||² times the identity diagonal. On the off-diagonal subspace, write u,v for the A-averaged coefficients of (E1,E3) in code 1, and (E1,E4) in code 2. Direct summation of the displayed matrices gives zero in the other two coordinates and the following two remaining coefficients:

    2 ((1+a)u + c v),    2 ((1-a)v + c u).

If u²+v²>0 choose

    a=(v²-u²)/(u²+v²),     c=-2uv/(u²+v²).

Then -1<=a,c<=1, since |v²-u²|<=u²+v² and 2|uv|<=u²+v². Both remaining coefficients vanish identically: multiplying through by the denominator gives 2v²u-2uv²=0 and 2u²v-2u²v=0. If u=v=0 take a=c=0. The weights are nonnegative, inverse-symmetric by construction, and the anchor e has weight 1/2. Hence the lemma for r=8 applies at every x with no exclusions by support, sign or magnitude.

This proves both D8 residual classes. Combined with the preceding [projection reduction](pair-v4-sextic-agent35.md), [regular-frame/cocycle analysis](regular-eight-frames-agent35.md) and [quartic enlargement](quartic-enlargement-agent35.md), every nonnegative homogeneous sextic in eight real variables invariant under a transitive signed-monomial group whose effective even diagonal-kernel annihilator has no weight-two word has nonnegative ordinary Laplacian. This closes the whole stated separating-kernel symmetry class; the earlier sparse-support, two-magnitude and equal-magnitude results are no longer needed for nonnegativity. Their quantitative/equality information remains useful.

For positive definite P, subtract epsilon ||x||^6 for epsilon equal to its positive minimum on the unit sphere; the Laplacian bound is then Delta P(x)>=72 epsilon ||x||^4. A nonzero nonnegative homogeneous sextic cannot be harmonic (spherical mean at zero), so its Laplacian is nonzero. For an invariant positive fourth moment q, averaging an arbitrary nonnegative sextic over the symmetry group shows <qR,P>=<q,Delta P> >=0 (apolar pairing, R=||x||²); finite-dimensional cone duality gives qR in the positive sixth-power moment cone. These consequences have the same scope as the theorem.

## 4. Scope and reproducibility

Run python3 sims/verify_d8_anchored_agent35.py from the problem directory; no third-party package or floating-point arithmetic is used. Both group and covariance identities pass. The real-variable proof above is analytic. The construction permits direction-dependent rational-function weights and resolves the continuum of all directions, rather than only a mesh or finitely many magnitude patterns. No claim is made for nonseparating diagonal kernels, nonmonomial representations, or general sextics in dimensions 6--8. No new original-problem count. Independent review and external priority remain open.
