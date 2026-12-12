# Relative twisted Calabi–Yau duality on the AS-regular open

Agent 37, 2026-12-12 UTC. **Author-level companion theorem; independent review and scoped novelty pending.** No additional original-problem count. This is stronger than the original St-Pierre Q4.13 and builds on the universally exact augmentation complexes of [A36](as-regular-openness-agent36.md) and the concurrent [A49 relative diagonal theorem](relative-diagonal-agent49.md). It answers A49's stated next question: the dual of the relative diagonal is a twisted regular bimodule on the same principal open, not merely in individual fibres.

## Statement

Let R be any commutative ring, A a nonnegatively graded R-algebra with central A_0=R, and assume each A_n is projective over R. Suppose that the augmentation module R has finite graded free resolutions of length d as both a left and right A-module and that their ordinary (equivalently graded direct-sum) dual Ext modules satisfy

    Ext_A^i(R,A)=Ext_{A^op}^i(R,A)=0 (i≠d),
    Ext_A^d(R,A)=Ext_{A^op}^d(R,A)=R(ell)

with the augmentation action and common shift ell. No Noetherian hypothesis on the enveloping algebra E=A tensor_R A^op is imposed. Then there is a length-d finite graded free E-resolution of A, and

    Ext_E^i(A,E)=0 (i≠d),
    Ext_E^d(A,E) ≅ {}_1 A_nu(ell)

as graded A-bimodules for a unique graded R-algebra automorphism nu. Here {}_1 A_nu is the usual left regular module with right action x·a=x nu(a). The grading convention is A(ell)_j=A_{ell+j}. Both the resolution and its dual cohomology identities are preserved by *every* commutative R-algebra base change T; the automorphism becomes nu tensor_R T. This is relative twisted Calabi–Yau duality, not absolute smoothness over a possibly singular ground ring.

Apply this directly with R=C_f and A=A_f on the AS-regular principal open supplied by A36. There is no additional shrinking to obtain the relative diagonal dual or the automorphism.

## 1. Relative diagonal and its two reduced duals

We recall the short diagonal construction (independently obtained by A49). E is projective as a left and right A-module since A is R-projective, a direct sum of its projective graded pieces. Starting with K_0=A, lift the generators of the prescribed left augmentation resolution from K_i tensor_A R to K_i and map the shifted free E-module P_i onto K_i. The cokernel has zero reduction modulo the right positive ideal, and it is graded bounded below, so is zero by degree induction. Since K_i is right A-projective, the short exact sequence splits on the right, and K_{i+1} is right A-projective; its right augmentation reduction is the next prescribed syzygy. At the final step K_{d+1} has zero right augmentation reduction and vanishes by the same graded Nakayama argument. Thus P is a finite graded free E-resolution of A. Induction also makes the augmented sequence split exact on the left. In particular P tensor_A R and R tensor_A P are finite graded free resolutions of the respective augmentation modules. The construction uses no coherence or Noetherianity of E.

Let Q^i=Hom_E(P_i,E), a graded right E-module. View it as a bimodule by

    a q b = q (b tensor a^op).

This is the convention required to identify the two reductions with the corresponding augmentation duals. For each finite free term, applying the augmentation to the second tensor factor of E induces the natural isomorphism

    R tensor_A Hom_E(P_i,E) ≅ Hom_A(P_i tensor_A R,A).

Indeed the map on E is a tensor b^op ↦ a epsilon(b); it factors through the quotient of the dual by its left positive action. On the source P_i it factors through the right augmentation quotient because multiplication by b^op is then multiplication by epsilon(b). Check on each shifted free generator to obtain a bijection. The construction is natural in P_i and hence commutes with the differentials. Similarly applying the augmentation to the first tensor factor gives

    Hom_E(P_i,E) tensor_A R ≅ Hom_{A^op}(R tensor_A P_i,A).

The two reduced complexes therefore have cohomology concentrated in d and equal to R(ell), on the respective remaining side. This calculation uses the exact split reductions of the diagonal, not an unproved assertion about commuting cohomology with a nonflat augmentation quotient.

## 2. Finite filtration in every internal degree

As a graded bimodule, each Q^i has a presentation

    Q^i ≅ A tensor_R V_i tensor_R A,

where V_i is a finite direct sum of shifted copies of R, dual to the corresponding free generators of P_i. Filter Q by left coefficient degree, F^p Q=A_{>=p} Q for p>=0. Every differential is left A-linear and homogeneous of degree zero, so this is a filtration by subcomplexes. The quotient F^p Q/F^{p+1}Q identifies naturally as a complex with

    A_p tensor_R (R tensor_A Q),

with the degree of A_p equal to p. To see the differential explicitly, write it on the middle/right generators in the displayed free decomposition. Only summands of left coefficient degree zero survive on the associated graded at p. They are exactly the differential of R tensor_A Q; multiplication of such coefficients by A_p agrees with the scalar R action. This proves the claimed identification without any finiteness of the entire graded complex over R.

For each fixed total internal degree j the descending filtration terminates: the coefficient degrees are nonnegative and only finitely many shifts occur in all Q^i. Thus we can argue by ordinary finite downward induction on p in that j. Since A_p is R-projective, tensoring it with the reduced complex preserves cohomology, so

    H^i(gr^p Q)=0 (i≠d),
    H^d(gr^p Q)=A_p tensor_R R(ell).

Use the cohomology long exact sequence of F^{p+1}Q -> F^p Q -> gr^p Q in that fixed internal degree. Starting with the zero tail, it shows by induction that every F^p Q has zero cohomology outside d and yields the short exact sequences

    0 -> H^d(F^{p+1}Q) -> H^d(F^p Q)
      -> A_p tensor_R R(ell) -> 0.

Taking all internal degrees proves the vanishing for Q. Let D=H^d(Q). The maps from H^d(F^p Q) into D are injective, so these short exact sequences give a descending, exhaustive, degreewise terminating filtration on D with the indicated associated graded.

Let j0=-ell be the generator degree. Choose a homogeneous class e in D_{j0} lifting 1 in the degree-j0 component of H^d(R tensor_A Q). Such a lift exists by the exact sequence at p=0; in fact all higher filtration pieces vanish in that degree by the associated-graded descriptions. Then

    L: A(ell) -> D, a ↦ a e

is a graded left A-linear filtered map. On gr^p it is precisely A_p tensor_R 1, hence an isomorphism. Finite induction in each internal degree gives injectivity (a kernel element descends through the terminating filtration) and surjectivity (successively lift its residual leading classes and sum the finitely many lifts). Thus L is an isomorphism.

Repeat the argument with the right coefficient degree filtration and the other reduced dual. It proves that D is graded right free of rank one with the same shift ell. In degree j0 both descriptions identify D_{j0} with a rank-one free R-module. As R is central on the relative bimodule, its right and left scalar actions coincide. Consequently the homogeneous left generator e is also a right generator: a right generator differs from e by a unit of R, not by an arbitrary nonunit. Both maps a↦a e and a↦e a are bijective, including for nonreduced R.

## 3. Twist and base change

For a in A define nu(a) uniquely by e a=nu(a)e. The two bijections of the preceding paragraph show that nu is bijective and graded. The unitality and additivity follow by the left bijection. Associativity and commuting bimodule actions give

    nu(ab)e=e(ab)=(ea)b=nu(a)(eb)=nu(a)nu(b)e,

so nu is multiplicative. Centrality of R gives nu|R=id. The map a↦ae therefore identifies D with the shifted twisted regular bimodule in the statement. A different homogeneous left generator is u e with u in R^×, which leaves the twist unchanged; hence nu is unique in this convention.

The original diagonal resolution is split exact over R, as proved in Section 1. The dual is an exact augmented sequence 0→Q^0→...→Q^d→D→0 whose terms and final module are R-projective, since D is the shifted left regular module. Induct backwards to split it as R-module short exact sequences. Therefore an arbitrary commutative R-algebra base change preserves both exact augmented sequences. Finite graded E-freeness identifies the base-changed dual with Hom over E_T of the base-changed diagonal. The common generator e tensor 1 still generates on both sides, with precisely the automorphism nu tensor T. This proves the universal identity, including nonflat/nonreduced T. If T is the zero ring the module identities are tautological.

## 4. Consequences and precise novelty boundary

On the open from A36, every fibre and every base-changed algebra has a finite relative diagonal and this concentrated dual. In particular the usual fibre Nakayama automorphisms, with our twist convention, are the specializations of one graded automorphism; no assumption that the enveloping algebra is Noetherian is needed. The ordinary global-dimension and self-injective-dimension results over a regular finite-dimensional base are already proved by A49; we do not claim those again. The diagonal construction also implies the original ordinary global-dimension bound directly at field fibres by tensoring its split-right resolution with arbitrary modules.

Over a field, the equivalence between AS-regularity and twisted Calabi–Yau duality is classical; see Reyes–Rogalski, *Graded twisted Calabi–Yau algebras are generalized Artin–Schelter regular*, Theorem 5.2 and the equivalence theorem in Section 5, [arXiv:1807.10249](https://arxiv.org/abs/1807.10249), [DOI 10.1017/nmj.2020.32](https://doi.org/10.1017/nmj.2020.32). Its setup explicitly assumes the base k is a field. We claim the relative argument here and its uniform application to the open, not the known field theorem. A bounded targeted search for relative twisted Calabi–Yau duality over commutative base rings and graded AS-regular families on 12 December found the field-base theorem and commutative relative dualizing-complex results, but this companion has not independently cleared priority; it is not asserted as a distinct previously open question.

[Lean auxiliary check](../sims/RelativeRegular37.lean) contains exact finite-filtration boundary and kernel lemmas and the common-generator twist construction (with its explicit action laws). These kernel-checked declarations support the elementary proof mechanisms; they do not formalize the relative Ext computation itself.
