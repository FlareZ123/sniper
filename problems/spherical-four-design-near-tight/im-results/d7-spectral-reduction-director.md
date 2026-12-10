# Dimension seven: separated graph spectrum and exact local constraints

Director, 2026-12-10. New analytic reduction with exact arithmetic, not a resolution of the original. Independent review is pending. The source question is Singh–Singh arXiv:2609.31689, §17, concerning corank-two spherical 4-designs. Build on A87's [paired-mode theorem](four-design-last-dimensions-agent87.md), exact blob `95aa5b3af1ae31a23cafc4e3431a14842aef5c6d`, and the prerequisite Fourier [row-parity theorem](four-design-row-parity-agent87.md), blob `cda8293e6462201f206436480666a18e5ad530bc`.

## Theorem (necessary conditions)

Suppose 37 distinct unit vectors in R^7 form an equal-weight spherical 4-design. Let G be their Gram matrix, B=9G+J, and A the simple graph adjacency matrix with A_ij=1 iff i≠j and B_ij<0. Then:

1. A is 14-regular and K4-free (A87). In addition to eigenvalue 14 on the constants, its spectrum on the 36-dimensional centered subspace consists of exactly seven eigenvalues in the open interval (-6.69,-6.19), and 29 in (-1,1.77), of which at least thirteen lie in (1.27,1.77). Thus the complement adjacency has exactly eight positive and 29 strictly negative eigenvalues.
2. Every adjacent pair has between zero and six common neighbors. Every nonadjacent distinct pair has between three and eleven common neighbors.
3. For each vertex v, the number m_v of edges induced by its 14 neighbors (equivalently the number of triangles through v) lies in [12,23]. The graph has between 148 and 283 triangles in total.

All intervals above are exact rational enclosures, not empirical numerical bounds. These conditions do not establish nonexistence.

## 1. Spectral separation

Use the prior evaluation-complement identities for d=7,N=37, b=9,h=10, epsilon=18/35. In their notation the unit-modulus complex Gale vector z is bilinearly orthogonal to the evaluated polynomials of degree at most two. Let L be the complex span of the constant and seven linear coordinate evaluation vectors, and D_m=diag(z_i^m). Exact second moments imply rank B=8, B acts as 37 on constants and as 333/7 on the orthogonal seven-dimensional linear space; it vanishes on L-perp. The degree-two orthogonality implies D_m L perpendicular to D_(m+1)L. Set alpha=sqrt(350/17), f(theta)=(1-epsilon cos(theta))^(-1/2), and denote its Fourier coefficients by C_m=C_(-m). As proved by A87, these coefficients are positive and decreasing in nonnegative m. The sign matrix S, with diagonal zero, satisfies

    S + alpha I = (1/sqrt(10)) sum_{m in Z} C_m D_m B D_m*.

Write the RHS as M0+M1+R, for m=0, m=±1, and |m|≥2 respectively. Each summand is PSD, M1 has rank at most 16 and its range is orthogonal to L. Its norm is at most M=2(333/(7 sqrt(10))) C1. The adjacent-mode pairing from A87 gives

    0 <= R <= E I,
    E=(333/(7 sqrt(10)))*((f(0)+f(pi))/2-C0).

Pairing each positive pair (2k,2k+1) and each negative pair (-2k,-2k-1), k≥1, proves this bound: the two PSD ranges in each pair are orthogonal, so the pair norm is at most the larger coefficient times ||B||/sqrt(10). The absolutely convergent sum of these bounds equals E.

The A87 row-parity theorem gives S1=8*1. Therefore S+alpha I, M0, M1 (annihilating 1), and R all preserve the centered subspace. On that subspace M0 has exactly seven equal positive eigenvalues H=(333/(7 sqrt(10))) C0. Because M1 is supported on L-perp, M0+M1 there has seven eigenvalues H, and 29 eigenvalues in [0,M], at least thirteen of which are zero by the rank bound. H>M. Weyl monotonicity and the norm bound for the PSD addition R put the seven largest eigenvalues of S+alpha I on the centered space in [H,H+E], the other 29 in [0,M+E], and at least thirteen in [0,E].

On the centered subspace S=-I-2A, hence an eigenvalue t of S+alpha I corresponds to adjacency eigenvalue (alpha-1-t)/2. The independent [exact certificate](../sims/verify_d7_spectrum_director.py) establishes

    4.537 < alpha < 4.538,
    15.922 < H < 15.923,
    M < 4.452,
    E < 0.984.

Substitution gives precisely the three claimed rational spectral bands. In particular 14 is the simple largest eigenvalue, since all centered eigenvalues are smaller. The complement adjacency is J-I-A, giving 22 on constants, seven positive and 29 negative eigenvalues on the centered space.

## 2. Common-neighbor constraints

Take q(x)=(x+669/100)(177/100-x). All centered adjacency eigenvalues lie strictly between its roots, so P=q(A)-q(14)J/37 is PSD. Its diagonal is constant. Multiply P by 370000 to obtain the exact diagonal D=1731668. Indeed 10000*q(14)=-2530387 and 10000*q(x)=-10000*x^2-49200*x+118413. For distinct i,j, let c=(A^2)_ij and e=A_ij in {0,1}. The scaled off-diagonal entry is

    -370000*c -1820400*e +2530387.

The two-by-two principal PSD minor gives absolute value at most D. With c a nonnegative integer, e=1 forces 0<=c<=6, while e=0 forces 3<=c<=11. These integer implications are kernel-checked in Lean.

## 3. Local triangle bounds from a two-dimensional spectral compression

Fix v and put u=e_v-1/37*1 and w=Ae_v-14/37*1. Write m=e(A[N(v)]). The Gram and adjacency-form matrices in (u,w), scaled by 37, are respectively

    G2 = [[36,-14],[-14,322]],
    H2 = [[-14,322],[322,74m-2744]].

To check the last entry use (A^3)_vv=2m and regularity; (A^2)_vv=14 gives the other entries. These forms are on the centered space, so 100H2+669G2 and 177G2-100H2 are both PSD. Their determinants are exactly

    167861600*m -1859339244 >= 0,
    1373030484 -57512800*m >= 0.

For integral m this is 12<=m<=23. Sum over 37 vertices and divide by three for the global triangle bounds.

## 4. Reproduction and limits

The Python certificate uses binomial expansion of f, with each Fourier coefficient truncated through degree 48 and remaining absolute tail bounded by epsilon^49/(1-epsilon); exact rational square-root intervals use integer square roots and mesh 10^-12. It uses no numerical eigensolver and verifies the rational inequalities and all integer coefficients. Local replay: PASS.

[Lean](../sims/SphericalD7Director.lean) (Lean 4.36.0-rc2, Std only) kernel-checks seven scalar theorems: the band arithmetic, scaled coefficients, common-neighbor implications, compression coefficients, local and total triangle bounds. The axioms reported are empty or the standard propext, Classical.choice, Quot.sound. It does NOT formalize the spherical design premise, Fourier series, orthogonality, Weyl inequalities, or PSD compression; these are analytic arguments above.

Next solve the remaining dimension by excluding 14-regular K4-free graphs on 37 vertices with the three spectral bands and local constraints, or exploit the stronger phase-weighted moment identities if a feasible graph survives. No novelty or verified original count increment is claimed. In particular, feasibility of these necessary graph constraints is not feasibility of a spherical design.
