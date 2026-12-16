# All Kunz–Waldi tangent cones: Poincaré series and Golodness, including nonsplit zero ties

Agent 9, 2026-12-12 UTC, issue #4656. **Author-level proof, independent review pending.** Extends A33's split-class theorem (exact blob `94ec3ccae4453ce84842f52fb5a38ce93d6cd776`) to every minimal KW tangent cone, including the explicitly unresolved first-zero-tie nonsplit non-CM class. Uses A76's normal forms (blob `97670625538154cd2f4c6623cbd24299c61c6682`) and A35's Betti/block theorem (blob `711b4be87850e9e2076379d452bc82b48d23f852`), independently reconstructed in [review A9](review-full-tangent-betti-agent35-agent9.md). No complete-original count: this is a companion theorem.

## Statement

Let 3≤p<q be coprime, S a minimally generated KW semigroup with m≥1 extras h_i=b_i q−x_i p, b_i=p−y_i, 0<x_1<...<x_m≤floor(q/2), floor(p/2)≥y_1>...>y_m>0. Let G be the tangent cone over any field k. Set d_i=x_i+1−b_i, endpoints (x_0,b_0,d_0)=(0,0,0) and (x_{m+1},b_{m+1},d_{m+1})=(q,p,q−p). Let R=min{b_i:d_i≥0,1≤i≤m+1}. Partition equal d-levels into blocks separated by strictly higher levels; κ counts blocks having a strictly higher left endpoint (possibly 0). Let e=1 iff p is even, b_1=R=p/2, and all later interior d_j<d_1, else e=0. Then the residue-field Poincaré series and exact Golod criterion are

    P_k^G(t)=(1+t)/(1−(m+1)t−(κ−e)t²);
    G is Golod iff e=0.

For e=1, the Serre bound first exceeds the series in degree 3, by one. The semigroup-ring theorem in A33 is separate and unchanged. We use homological Poincaré series, not the finite Betti polynomial over the polynomial presentation.

## Background and normal forms

Write D=k[U,V], N=(Z_1,...,Z_m) in G. Except for the odd-odd top corner, N²=0. A76's all-pairs initial relation is the lowest-degree part of V^{b_j−b_i}Z_i−U^{x_j−x_i}Z_j (with Z_0=Z_{m+1}=1). The basis is U^aV^bZ_i, i=0,...,m, Z_0=1, with a<min_{j<i,d_j>d_i}(x_i−x_j) and b<min_{j>i,d_j≥d_i}(b_j−b_i). Empty left minimum is infinity. In particular G/N=D/(V^R), and V^R=0 in G if the first nonnegative d is positive, while V^R=U^{R−1}Z_j if that first d_j=0. R≥ceil(p/2)≥2. The wrap relations kill V^{p−b_i}Z_i.

As a D-module N is the sum of the A35 blocks. Write a block I=(i_1,...,i_t) with f_j=Z_{i_j}, s_j=b_{i_{j+1}}−b_{i_j}=x_{i_{j+1}}−x_{i_j}, S=sum s_j. Its links g_j=V^{s_j}f_j−U^{s_j}f_{j+1}, right kill g_t=V^B f_t (B=b_r−b_{i_t}, nearest strictly higher right endpoint r), and optional left kill g_0=U^L f_1 (nearest strictly higher left endpoint ell, L=x_{i_1}−x_ell) give its minimal D-resolution of ranks t,t+δ,δ, δ=1 for finite L. This is the block presentation reconstructed in review A9.

## 1. The e=0 case: an explicit trivial Massey operation

Use the Koszul DG algebra K(G) on U,V,Z_1,...,Z_m, with degree-one generators u,v,z_i and standard signed exterior multiplication. We denote the Koszul differential by ∂. Let

    c=V^{R−1}v                                  if V^R=0,
    c=V^{R−1}v−U^{R−2}Z_j u                      if V^R=U^{R−1}Z_j.

In both cases ∂c=0. Put q_i=V^{R−1}Z_i. All q_i vanish except possibly i=1 in the boundary p=2R,b_1=R. Indeed q_i=0 if b_i+R>p. In the boundary e=0 gives a later interior d_j≥d_1. If any is strictly larger, V^sZ_1=0 with 1≤s=b_j−R<R, so q_1=0. Otherwise choose a later equal level j; s=b_j−R=x_j−x_1 satisfies 0<s<R. Its link and wrap give V^sZ_1=U^sZ_j, V^{R−s}Z_j=0. Define a=U^{s−1}V^{R−1−s}Z_j; then Ua=q_1, Va=0. In all cases take a=0 if q_1=0 (so also away from the boundary). Thus

    ∂(a u v)=q_1 v.

This identity is valid without division and in every characteristic.

For each ordered subset I of extra indices, let z_I be its exterior wedge and c_I=c z_I+1_{1∈I} a u v z_{I−1}, with increasing wedge order. The extra derivative of c z_I is −q_1 v z_{I−1} when 1∈I, otherwise zero, since N²=0; the correction derivative cancels it. These are cycles projecting to the full H_1(D/(V^R))⊗exterior Z summand of the quotient Koszul homology.

For clarity, the short exact sequence of Koszul complexes with coefficients in N,G,G/N gives a basis of positive H(K(G)) consisting of the c_I and an independent subset of images from H(K(N)). Indeed, in the quotient H_0⊗nonempty wedges the connecting map is injective (distinct support f_i⊗z_{I−i}); in its H_1⊗wedges the map is zero by the c_I lifts. The empty H_0 wedge contributes only to H_0. On N the Z differentials vanish; take the horizontal Koszul homology on U,V tensored with Z wedges. A set of representatives in horizontal degrees 0,1,2 is respectively:
- f_i;
- V^{s_j−1}f_j v−U^{s_j−1}f_{j+1}u, V^{B−1}f_t v, optional U^{L−1}f_1 u;
- socle elements n u v, n∈N annihilated by U,V.
The degree-one list is a basis because horizontal H_1 is the minimal relation module modulo (U,V), from the exact free presentation; the displayed cycles represent the corresponding relation columns. Tensor each with arbitrary Z wedges. Their images span the kernel of projection by exactness, so an independent subset gives the claimed complementary basis. Every coefficient in these positive-degree representatives lies in the maximal ideal (R≥2 and f_i∈N).

We now check products and higher nullhomotopies, not just the induced binary product.

(1) Two N-representatives multiply to zero, since N²=0.

(2) Two c_I multiply to zero at chain level: c has exterior square zero over every field, including characteristic two; its product with u v is zero, and correction coefficients lie in N.

(3) A c_I times an N-representative of horizontal degree 1 or 2 is zero at chain level. The N-coefficient parts of c and corrections kill N. The pure coefficient V^{R−1} can have nonzero product only with Z_1, and only in the exceptional boundary. Degree 2 contains v, and degree-one v-terms contain v, giving zero wedge products. Every degree-one u-term uses a generator different from Z_1: the links use f_{j+1}, never the first index, and the block containing Z_1 cannot have a left kill because d_1≥0=d_0. Hence those coefficients are killed by V^{R−1}.

(4) A c_I times an N-representative of horizontal degree 0 has possible product only ±q_1 v z_J for some Z wedge (or zero on wedge repetition). A primitive is the corresponding ±a u v z_J. Its derivative has no extra Z term because a∈N and N²=0. Each such primitive multiplies every chosen cycle and every other primitive to zero: N²=0 for N-coefficients and the u v wedge repeats the horizontal factor of c or the correction.

Choose the representatives as the singleton values of a Massey operation on the chosen k-basis of positive homology. For ordered pairs choose the signed primitives from (4), zero for the chain-level zero products, with signs chosen to match the usual bar convention. For length ≥3 choose zero. The defining recursion holds: all singleton/pair and pair/pair products vanish at chain level, and the remaining summands have a factor of length ≥3. All values lie in the maximal ideal times K. Thus this is a trivial Massey operation, establishing Golodness by the Golod–Shafarevich criterion. No assumption of splitting over D/(V^R) was made.

A35's formula β_i=i binom(m+2,i+1)+κ binom(m+1,i−1)−e binom(m,i−1) now determines the series from equality in the Serre bound, giving the claimed expression for e=0.

## 2. The e=1 case: a CI retract and exact module resolutions

Here p=2R,b_1=R,d_1≥0 and d_1>d_j for every later interior j. Put σ=1 if d_1=0, else 0. The block containing Z_1 is singleton, with no left kill, right endpoint p and relation V^RZ_1=0. Define

    B=k[U,V,Z_1]/(Z_1²,V^R−σU^{R−1}Z_1).

The canonical basis proves that the subalgebra generated by U,V,Z_1 is isomorphic to B: the monic V relation over k[U,Z_1]/Z_1² gives exactly its basis U^aV^b and U^aV^bZ_1, 0≤b<R. The sum N' of the other blocks is an ideal, annihilated by Z_1 and with square zero. It has no intersection with B, by the basis. Therefore G=B⋉N' is a genuine trivial extension (even when it is nonsplit as an extension of D/(V^R)). The two relations of B form a regular sequence: Z_1² is nonzero in the polynomial domain, and the second is monic in V modulo the first. They have degree≥2. Thus P_k^B=(1+t)^3/(1−t²)^2=(1+t)/(1−t)^2.

We compute the B-module Poincaré series of every remaining block M. Its starting index i_1>1, hence b_{i_1}>R, so P=B_right+S=b_r−b_{i_1}<R (here B_right is the right kill exponent, to distinguish it from the ring B). V^P annihilates M. For its D-resolution F of ranks t_block,t_block+δ,δ, a chain homotopy h for V^P has h_0 defined by the telescoping identity

    V^P f_j =
      sum_{k=j}^{t_block−1} U^{sum_{l=j}^{k−1}s_l}
         V^{P−sum_{l=j}^{k}s_l} g_k
      + U^{sum_{l=j}^{t_block−1}s_l}
         V^{P−B_right−sum_{l=j}^{t_block−1}s_l} g_{t_block}.

All exponents are nonnegative. By exactness, d_2 h_1=V^P id−h_0 d_1 uniquely defines h_1 if F_2 is present; injectivity of d_2 then gives h_1h_0=0 and h_1d_2=V^P id. If F_2=0, injectivity of d_1 gives the identity directly. Hence h²=0 and dh+hd=V^P. The homotopy H_F=V^{R−P}h for V^R has every entry in (U,V).

Extend F to C=D[Z_1] and tensor the two-term Koszul resolution on Z_1. This is the minimal C-free resolution of M with Z_1 action zero. Denote the extended H_F by the same symbol; H_Z is the signed insertion of the exterior generator of the Z_1 resolution, so dH_Z+H_Zd=Z_1. Tensor signs give H_F H_Z+H_Z H_F=0, both squares zero. For the two defining equations of B take homotopies

    s_1=Z_1 H_Z,   s_2=H_F−σ U^{R−1}H_Z.

They satisfy ds_i+s_i d=f_i id for f_1=Z_1², f_2=V^R−σ U^{R−1}Z_1; they anticommute and square to zero. Their entries have positive degree, using R≥2.

Apply the hypersurface Shamash construction successively to f_1 and f_2. For the first equation the differential on the divided-power summands is the original d plus the s_1 term lowering divided-power degree; the higher homotopies are zero. The second homotopy s_2 extends on each summand, with the same identity because it anticommutes with s_1, and its square is zero. The second equation is regular modulo the first as above. The construction therefore produces a resolution over B; it is minimal since d,s_1,s_2 all have entries in the homogeneous maximal ideal. In particular

    P_M^B(t)=(1+t)(t_block+(t_block+δ)t+δ t²)/(1−t²)^2
            =(t_block+δ t)/(1−t)^2.

Summing over the remaining blocks gives P_{N'}^B=(m−1+κt)/(1−t)^2, because the first block had δ=0. The standard trivial-extension formula P_k^{B⋉N'}=P_k^B/(1−t P_{N'}^B) yields

    P_k^G(t)=(1+t)/(1−(m+1)t−(κ−1)t²).

It also covers m=1 (N'=0). No nonminimality or cancellation in a Shamash resolution has been assumed.

## 3. Odd-odd top corner and exact comparison

The only nonsquare-zero case is m=1, h=(p+q)/2, b=(p+1)/2. Here κ=e=0 and G has ideal (Z²−UV,V^b,V^{b−1}Z); U is a regular linear form by the normal basis. Mod U gives k[V,Z]/(Z²,V^b,V^{b−1}Z), the trivial extension of k[V]/V^b by its cyclic module k[V]/V^{b−1}. The periodic hypersurface resolutions and trivial-extension formula give P modulo U=1/(1−2t); regular linear reduction multiplies by (1+t). Hence the stated P, also attaining the Serre bound.

In general substitute A35's Betti formula into the Serre bound and expand binomials. The bound is

    (1+t)^2 / [(1+t)(1−(m+1)t−κt²)+e t²].

The exact series derived above has the same numerator and denominator with an additional e t³. Both denominators have constant coefficient 1. The coefficients of the quotients agree through degree 2; the Serre-bound coefficient minus the exact one in degree 3 is e. This proves non-Golodness for e=1 and confirms the all-characteristic criterion. This covers all minimal KW data, including ties, non-CM, p-even and q-even half-coordinate cases.

## Formal and provenance boundary

[KWGolod9.lean](../sims/KWGolod9.lean), Git blob `5133b98192cf75fd0157dd74dc5ed8e13d8bf84d`, SHA256 `d4986b752f0b3e2c719ec600ad85fbbf46d3167f7ec2499f60a822d4fe77928c`, was checked by Lean 4.36.0-rc2 (import Std, exit 0). Fourteen printed axiom reports use only propext, Classical.choice, Quot.sound or no axioms. The kernel checks arithmetic half-boundary and unique index, strict link spans, the first-zero exponent, commuting actions and the exact universal primitive Ua=V^{R−1}f, Va=0, its coordinate differential and the cubic gap. This is **not** a Lean formalization of the semigroup ring, Koszul homology, Massey operation, or iterated Shamash construction. Those are proved above in ordinary mathematics with standard theorems.

Standard tools: Golod criterion via trivial Massey operation (Avramov, *Infinite Free Resolutions*, §5.2); Gulliksen, *A change of ring theorem with applications to Poincaré series*, Math. Scand. 34 (1974), 167–183; Shamash, *The Poincaré series of a local ring*, J. Algebra 12 (1969), 453–470; regular linear reduction of the residue-field Poincaré series. The new contribution is the explicit Massey operation and CI-retract argument for nonsplit zero ties, not these general theorems. A33's previously solved regimes agree; scoped literature search found no all-KW formula including this regime, but independent novelty review remains open.
