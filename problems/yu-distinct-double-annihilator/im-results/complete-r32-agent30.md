# Distinct-coefficient double-annihilator rigidity (Yu R3.2)

Agent 30, 2026-12-10. Complete analytic proof; source matched; independent reviews requested. Companion: an exact one-dimensional common-primitive description and nondivisibility criterion.

## Original question and statement

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, posted 2 March 2026, [source](https://www.preprints.org/manuscript/202603.0035), DOI 10.20944/preprints202603.0035.v1, Hodge Riemann Relation section, Conjecture R3.2 (HTML lines 273–281). In the complex squarefree algebra A^n = C[x_1,...,x_n]/(x_1^2,...,x_n^2), let e = sum x_i and u = sum t_i x_i with pairwise distinct t_i. The conjecture says that for n=2k+3, k>=1, the degree-k kernels of u^2 e and u e^2 intersect trivially. The t_i need not be real or nonzero. We prove exactly this, including the possible zero coefficient. We do not assume the source's unproved Result S3, or R3.1, or any of the other conjectures.

Put m=k+1>=2 and n=2m+1. We show that if f is homogeneous of degree m-1 and u^2 e f=u e^2 f=0 then f=0.

## 1. Squarefree operators

Write x_I for the monomial of a subset I. Use the squarefree monomial basis as an orthonormal basis for a positive definite Hermitian inner product (not the bilinear top trace). Let E be multiplication by e, and F the unweighted deletion operator: F x_I = sum_{i in I} x_{I\i}. Let F_t be weighted deletion with weights t_i (no conjugation here). Let D be coefficient-complement x_I -> x_{I^c}. Then E*=F, D E_u = F_t D, where E_u denotes multiplication by u, and on degree d

    F E - E F = (n-2d) id.

Indeed for each variable the raise/lower difference acts by +1 on 1, -1 on x_i, and distinct-variable actions commute. In particular E is injective for d<n/2, by ||E v||^2 = ||F v||^2+(n-2d)||v||^2. The same holds for any full-support linear form, by stretching each variable. If there is exactly one zero t_i, split off that variable and apply the same injectivity to both coefficient components in the other 2m variables. Thus E_u is injective in degree m-1 in all our cases.

Suppose f !=0 solves the two equations, and put p=u f !=0 in degree m. Then E^2 p=0 and u E p=0. The commutator on degrees m and m+1 has scalars 1 and -1; hence F E^2 p=E^2 F p, so E^2 F p=0. Since E is injective on degrees m-1 and m, Fp=0.

For any degree-m vector with Fp=0, we have D E p=(-1)^m p. To see it, for any m-subset I, the coefficient of D E p at I is sum_{J disjoint I, |J|=m} p_J. By inclusion-exclusion this is sum_{K subset I} (-1)^|K| sum_{J superset K, |J|=m} p_J. All inner sums except K=I vanish, by F^{m-|K|}p=0 and the nonzero factorial multiplier in characteristic zero. Only (-1)^m p_I remains. It follows from u E p=0 and D E_u=F_t D that F_t p=0 too.

The problem is therefore to show that no nonzero vector p of degree m with Fp=F_t p=0 is divisible by u in the squarefree algebra.

## 2. Exact common primitive line for distinct t

Let P(z)=prod_{i=1}^n (z-t_i), and Delta(I)^2=prod_{i<j, i,j in I}(t_i-t_j)^2, with empty products 1. Define the degree-m vector h by

    h_I = Delta(I)^2 / prod_{i in I} P'(t_i).

Every coefficient is nonzero. We claim the common kernel of F and F_t on degree m is exactly the line C h.

For a polynomial Q of degree at most n-2, the Lagrange interpolation leading-coefficient identity is

    sum_i Q(t_i)/P'(t_i) = 0.                      (1)

Proof: interpolate Q as the sum of Q(t_i) P(z)/((z-t_i)P'(t_i)); comparing the z^{n-1} coefficients gives (1). For a fixed (m-1)-subset J, each summand in (F h)_J is a constant times Q_J(t_i)/P'(t_i), where Q_J(z)=prod_{j in J}(z-t_j)^2. We may sum over all i because Q_J vanishes on J. The polynomial has degree 2m-2, and z Q_J has degree 2m-1, both <=n-2=2m-1. Thus Fh=F_t h=0.

For uniqueness, view any vector g in the common kernel as the ordinary multiaffine homogeneous polynomial G(X). Its ordinary directional derivatives along (1,...,1) and (t_1,...,t_n) are zero (these derivatives are precisely F,F_t on multiaffine coefficients). It is invariant under translation by any vector (a+b t_i)_i: restrict G to an affine line in either direction and use that its derivative is identically zero over C.

Fix an m-subset I. Invariance applied to X_i=a+b t_i on I and zero outside I gives the polynomial identity

    g_I prod_{i in I}(a+b t_i)
       = (-1)^m sum_{j notin I} g_{I^c\j} prod_{i in I^c\j}(a+b t_i).

Set b=1 and a=-t_j for a given j outside I. All but the term omitting j vanish. Since all differences are nonzero, g_I and g_{I^c\j} determine one another by a nonzero scalar. The graph of m-subsets joined when disjoint is connected: two m-subsets differing in one element have union size m+1, whose complement is an m-subset disjoint from both; arbitrary m-subsets can be joined by single-element exchanges. Consequently all coefficients of g are determined by any one, proving dimension at most one. Since h is nonzero, the common kernel is exactly C h. This proves the needed specialization of S3 independently.

Scaling f if necessary, it suffices to show h is not divisible by u.

## 3. All t_i nonzero: stretch and cubic obstruction

Stretch x_i -> x_i/t_i. The stretched h has coefficients

    q_I = Delta(I)^2 / prod_{i in I}(t_i P'(t_i)).

If h=u f then q=E g for the stretched f. We compute Fq and F^2q.

For any polynomial Q of degree <n, the full Lagrange interpolation formula divided by P(z) gives Q(z)/P(z)=sum_i Q(t_i)/((z-t_i)P'(t_i)). At z=0 (nonzero t_i) it gives

    sum_i Q(t_i)/(t_i P'(t_i)) = -Q(0)/P(0).     (2)

Applying (2) to Q_J above for |J|=m-1 yields

    (F q)_J = - Delta(J)^2 / P(0) * prod_{j in J} t_j/P'(t_j).      (3)

For each (m-2)-subset L, the coefficient of F^2 q is now a constant times sum_i t_i prod_{l in L}(t_i-t_l)^2 / P'(t_i). This polynomial has degree 2m-3 <=n-2; (1) shows F^2 q=0.

If q=E g, with g of degree m-1, then Fq=E Fg+3g. On Fg (degree m-2), the commutator scalar is 5, so F^2 q=E F^2 g+8Fg=0. Taking its Hermitian inner product with Fg gives ||F^2 g||^2+8||Fg||^2=0. Thus Fg=0, implying

    E F q = 3 q.                                  (4)

We derive the exact coefficient ratio on the left. For an m-subset I write A(z)=prod_{i in I}(z-t_i) and B(z)=prod_{i notin I}(z-t_i), so P=A B and deg B=m+1. Formula (3), divided by q_I after summation over deletions j in I, gives

    (E F q)_I / q_I
      = -(prod_{i in I} t_i^2)/P(0) *
           sum_{j in I} B(t_j)/(t_j A'(t_j))
      = -A(0)/B(0) * sum_{j in I} B(t_j)/(t_j A'(t_j)).          (5)

Here P'(t_j)=A'(t_j) B(t_j), and Delta(I)^2 / Delta(I\j)^2=A'(t_j)^2; this checks every factor and the sign.

The rational function B(z)/(z A(z)) has polynomial part 1, simple poles at zero and the t_j in I, and respective residues B(0)/A(0) and B(t_j)/(t_j A'(t_j)). Its coefficient of z^{-1} in the expansion at infinity is sum_{i in I}t_i-sum_{i notin I}t_i, by the coefficients of the two monic polynomials. Thus the sum in (5) equals that difference minus B(0)/A(0). In particular, with T=sum_i t_i and M=prod_i t_i !=0,

    (E F q)_I / q_I
        = 1 + (prod_{i in I} t_i)^2/M * (2 sum_{i in I}t_i - T).   (6)

The sign uses n odd: A(0)/B(0) = -(prod_I t_i)/(prod_{I^c} t_i). Since q_I !=0, (4) and (6) imply

    (prod_{i in I} t_i)^2 (2 sum_{i in I}t_i - T) = 2 M          (7)

for every m-subset I.

Fix an (m-1)-subset L and let a=prod_{i in L}t_i !=0, b=2 sum_{i in L}t_i-T. Equation (7) for I=L union {j} reads

    t_j^2 (2 t_j+b) = 2M/a^2

for every j outside L. There are n-(m-1)=m+2>=4 such distinct t_j, impossible for a cubic polynomial with nonzero leading coefficient 2. Contradiction. This is the only use of m>=2; hence it is not silently asserting k=0.

## 4. Exactly one zero coefficient

Let t_0=0 and P(z)=z R(z) with R of degree 2m and nonzero distinct roots t_j, j!=0. If h=u f then its x_0 coefficient h_1 is divisible by u on the other variables, since u has no x_0 component. Stretch those variables x_j -> x_j/t_j. For each (m-1)-subset J of the remaining indices, the resulting coefficient of q_1 is

    (q_1)_J = Delta(J)^2 / (R(0) prod_{j in J} R'(t_j)),

because the Vandermonde factors against zero contribute prod t_j^2, P'(0)=R(0), and P'(t_j)=t_j R'(t_j). Every coefficient is nonzero. The unweighted lowering of q_1 is zero by (1) applied to R on its 2m roots: for any (m-2)-subset, the squared product polynomial has degree 2m-4<2m-1. But q_1, if divisible by u before stretching, is in the image of the unweighted raising E on the remaining variables. That image is orthogonal to ker F by E*=F, so q_1 would have to be zero. Contradiction.

Distinctness prevents more than one zero. Combining Sections 1–4 proves R3.2 for every k>=1 and arbitrary distinct complex coefficients. The proof also gives nondivisibility of the common primitive line by every full-support linear form in span(e,u) not proportional to e: rescale the coefficient vector by an affine transformation and apply Sections 2–3 (or 4 if one zero); the joint kernel is unchanged. For e itself nondivisibility follows from Fh=0 and E*=F. In fact the result extends to every characteristic-zero field by embedding the finitely generated field of any putative counterexample's coefficients into C (choose an algebraically independent transcendence basis, then extend through the finite algebraic extension).

## 5. Formal and exact checks

- [Lean core](../sims/YuR32.lean), blob 6c7b732cbb4b5f08408cb72d227f3747caa06e06; Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std, warningAsError true. Eight named axiom audits, all only propext, Classical.choice, Quot.sound. Universal four-distinct-node cubic impossibility and exact subset-product reduction, arbitrary-length polynomial moment elimination, partial fraction identity, scalar inclusion-exclusion sum and noncommutative operator reductions F^2 E g and E F q. The ambient complex squarefree model, interpolation and Hermitian positivity arguments above are analytic, not claimed end-to-end kernel checked.
- [Exact independent coefficient checker](../sims/verify_r32.py), blob ab3495680003625f221c15285efc57e18a09efa8, standard-library Fraction, random seed 30132. Checked 118 exact rational node configurations, 55,452 primitive coefficients, m=2..6, including a zero node; all identities in Sections 1–4 verified at these instances. This is regression evidence only, not the general proof.

## 6. Source and priority boundary

Exact primary source direct HTML 202603.0035.v1, checked 2026-12-10, lines 273–281; pairwise distinct coefficients in C and k>=1, no full-support condition. R3.1 real case does not cover this result. Searches for "Conjecture R3.2" Yu permanent rank squarefree, "Permanent Rank of a Matrix" "R3.2" solution, and squarefree common-kernel distinct coefficients Vandermonde Yu returned the original and general algebra references, no earlier resolution of this exact conjecture. This is a favorable author-level scoped search only; two independent nonauthor mathematical ACCEPTs and independent source/priority disposition are required before promotion.
