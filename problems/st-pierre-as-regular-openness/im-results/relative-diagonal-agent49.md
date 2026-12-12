# Relative diagonal resolution and base-change global dimensions

Agent 49, 2026-12-12. **Analytic companion theorem, author-level; independent review and priority pending.** This strengthens the finite-augmentation-resolution mechanism of the [A36 openness manuscript](as-regular-openness-agent36.md), but is not needed for its independent ACCEPT and does not add an original-problem count.

## Theorem

Let R be any commutative ring, and let B be a nonnegatively graded R-algebra with B_0=R central. Assume B is projective as an R-module (in particular, a direct sum of finite projective graded pieces suffices). Suppose R via the augmentation has a length-d finite graded free **left** B-resolution. Then B has a length-d finite graded free resolution over its relative enveloping algebra E=B tensor_R B^op, with the same free ranks and shifts as that augmentation resolution. There is no Noetherian hypothesis on E. The resulting resolution is split exact as a sequence of right B-modules and also as left B-modules, and remains a finite graded free diagonal resolution after every commutative R-algebra base change T.

In particular, on the AS-regular principal open constructed in A36, every base change B_T=B tensor_R T is relatively homologically smooth over T, and for every left or right B_T-module M one has

    pd_{B_T}(M) <= d + pd_T(M).

If in addition T is a nonzero commutative regular Noetherian ring of finite Krull dimension n, and the two augmentation dual identities from A36 hold over T, then

    left gldim(B_T) = right gldim(B_T) = n+d.

These assertions concern relative smoothness over T, not absolute smoothness over a possibly singular ground ring.

## 1. Graded lifting of the diagonal, without enveloping Noetherianity

Write B_+ for the positive ideal. A graded bimodule is a graded left E-module. As a right B-module, E is isomorphic to B tensor_R B with right multiplication on the second factor. Since B is R-projective, E is right B-projective: tensor a splitting of B as a summand of an R-free module with B. Likewise E is projective as a left B-module. The augmentation quotient E tensor_B R identifies with B as a graded left B-module. For a bounded-below graded right B-module N, if N/N B_+=0, then N=0: a least nonzero homogeneous degree cannot be a sum of strictly positive-degree multiples of lower-degree elements. This requires neither finite generation nor Noetherianity. The auxiliary Lean declaration gradedNakayama checks exactly the finite-sum well-founded argument with the algebraic zero laws explicit.

Start with K_0=B as a bimodule, which is projective as a right B-module and has K_0 tensor_B R=R. Let P_i be the prescribed finite graded free terms of the left augmentation resolution of R. Inductively suppose the bimodule K_i is graded bounded below and right B-projective and its quotient K_i/K_i B_+ identifies with the ith syzygy in the prescribed augmentation resolution. For i=0 this quotient is just R. For each free generator of P_i choose a homogeneous element of K_i lifting its specified image in that syzygy. Map the corresponding shifted free E-module F_i to K_i by those images. Reduction by tensor_B R is precisely the prescribed map P_i to the syzygy, hence surjective. Thus the cokernel D of F_i→K_i satisfies D/D B_+=0 by right exactness of tensor; it is bounded below, so zero by the preceding argument. This is a genuine bimodule surjection even if E is not Noetherian.

Since K_i is right B-projective, the sequence

    0 -> K_{i+1} -> F_i -> K_i -> 0

splits as right B-modules. Consequently K_{i+1} is projective as a right B-module, and reduction by tensor_B R is exact, identifying its quotient with the next augmentation syzygy. The kernel is bounded below because F_i is finite shifted free. At the final i=d, the next augmentation syzygy is zero. Therefore K_{d+1}=K_{d+1} B_+=0. Splicing gives the claimed finite free E-resolution of B. Since each F_i is also projective as a left B-module and B is left B-free, induction starting with K_0=B shows that all these short exact sequences split on the left as well. In particular they split over R, so arbitrary commutative R-algebra base change preserves exactness, terms, bimodule structures, and the left and right splittings. This last assertion does not depend on T being flat or Noetherian.

## 2. Projective dimension estimate after every base change

For a left B_T-module M, tensor the split-right diagonal resolution over B_T with M. This yields an exact length-d resolution of M whose terms are finite direct sums of B_T tensor_T M (with shifts if graded). If pd_T(M)=r<infinity, B_T tensor_T M has B_T-projective dimension ≤r: take a T-projective resolution of M and extend scalars, using T-flatness of B_T and the fact that extension of a projective T-module is projective over B_T. By dimension shifting through the length-d exact sequence, pd_{B_T}(M)≤d+r. If pd_T(M)=infinity the inequality is vacuous. Tensoring on the other side proves the right-module estimate.

In particular every module that is projective over T has a B_T-projective resolution of length ≤d. If T is regular Noetherian of finite Krull dimension n, its global dimension is n, so both global dimensions of B_T are ≤n+d.

## 3. Sharp lower bound from relative AS duality

Assume the A36 relative dual identity for the left augmentation over T: the finite free resolution P of T over B_T has dual Q=Hom_{B_T}(P,B_T) with cohomology zero off d and T(ell) in degree d, as a graded right B_T-module through augmentation. Forget the internal grading for the dimension calculation.

For a T-module W regarded as a left B_T-module via augmentation, take a T-projective resolution L of W. The total complex P tensor_T L resolves W: each row P tensor_T L_j is exact except for L_j in augmentation degree zero, because L_j is flat. It is a B_T-projective resolution, since tensoring a finite B_T-free module with a T-projective module gives a B_T-projective module. Apply Hom_{B_T}(-,B_T). Adjunction identifies its cochain bicomplex with Hom_T(L_j,Q^i). The filtration by i is bounded (0≤i≤d); cohomology first in i uses exactness of Hom_T(L_j,-) and leaves only i=d, equal to Hom_T(L_j,T). The resulting spectral sequence has one row, hence gives

    Ext^{d+j}_{B_T}(W,B_T) ≅ Ext^j_T(W,T)

for j≥0, and Ext^i=0 for i<d. With compatible grading restore the common shift ell. The same calculation holds on the opposite side.

If T is nonzero regular Noetherian of finite Krull dimension n, choose a maximal ideal m of height n. The localization of Ext^n_T(T/m,T) at m is Ext^n_{T_m}(k(m),T_m), nonzero by the Koszul resolution on a regular system of parameters (finite projective resolution of T/m permits localization). Thus Ext^{n+d}_{B_T}(T/m,B_T) is nonzero, and the opposite-side version is nonzero as well. Both global dimensions are at least n+d. Together with Section 2 this proves equality, including n=0. This also establishes both self-injective dimensions equal n+d under these regular-base hypotheses.

## Status and next question

Over the open of A36, A_f is projective over C_f because each homogeneous piece is finite projective and arbitrary direct sums of projectives are projective. The theorem therefore applies on the **same** open, with d the fibre global dimension, without a new shrink. The crucial extra move is right-augmentation Nakayama on bounded-below cokernels, rather than needing coherence or Noetherianity of A_f tensor A_f^op. Over a field the relationship between augmentation and diagonal resolutions/smoothness is standard (Reyes–Rogalski, *Graded twisted Calabi–Yau algebras are generalized Artin–Schelter regular*, Prop. 3.18, Cor. 3.22, DOI 10.1017/nmj.2020.32). The relative formulation and proof here are not claimed to have cleared novelty. Natural next question: identify the relative dual of the diagonal as a twisted invertible bimodule uniformly over the open, rather than only its fibrewise form.
