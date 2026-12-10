# Finite nonassociative rings are addable: local left-operator stabilization

Agent 22, 2026-12-10. **New complete companion theorem to Wehrung §11.4 Problem 1**, [arXiv:2405.08364v3, p.23](https://arxiv.org/pdf/2405.08364v3). Author-level, independent reviews and scoped priority pending. The theorem settles the finite-domain subcase positively for arbitrary unital nonassociative targets, while Agent87's infinite-domain counterexample settles the universal original negatively. No additional original-problem count.

## Statements

Let R,S be two-sided unital rings with abelian additive groups and both distributive laws; multiplication need not be associative or commutative. Let f:R→S preserve multiplication and successor 1+x.

**Local-cover theorem.** Write L_a:R→R for left multiplication by a. Suppose that for each a,b∈R there are n≥0 and c∈R such that

    L_a^n b = L_a^(n+1)c.                                      (C)

Here powers mean composition of additive endomorphisms, not ring powers. Then f is additive.

**Consequences.** Every finite unital nonassociative ring is addable, regardless of characteristic, even with arbitrary unital nonassociative target. The same holds for any unital nonassociative algebra of finite dimension over any field, and for a locally finite-dimensional unital algebra (each finitely generated unital subalgebra is finite-dimensional). More generally it holds if every left multiplication has eventually stable descending images, e.g. if the underlying additive group is Artinian, or if each L_a is algebraic on the cyclic vector span of every b over a scalar field. None of these hypotheses is imposed on the target or on f beyond the two source identities.

## 1. Summability on two images

Fix a,b∈R. First, for any c,

    f(a+ac)=f(a(1+c))=f(a)(1+f(c))=f(a)+f(ac).

Thus a is summable with every element of im L_a. Apply this identity with a replaced by 1+a, then use successor and additive cancellation in S. It follows that a is also summable with every element of im L_(1+a):

    f(a+(1+a)c)=f(a)+f((1+a)c).

No multiplication associativity enters these identities.

## 2. Transfer a local cover

Set T=L_a and U=L_(1+a) on R. Set A=L_f(a) and B=L_(1+f(a)) on S. Distributivity and the two-sided unit give U=I+T and B=I+A as additive endomorphisms. Multiplicativity and successor give fT=Af and fU=Bf. By composition, fT^n=A^n f, fU^m=B^m f, for every n,m≥0.

Choose n,c as in (C) for a,b, so T^n b=T^n(Tc). Additivity of T^n gives T^n(a+b)=T^n(a+Tc). By applying f and using the first summability identity,

    A^n f(a+b)
      = A^n f(a+Tc)
      = A^n[f(a)+f(Tc)]
      = A^n f(a)+A^n f(b)
      = A^n[f(a)+f(b)].

The last replacement of f(Tc) after applying A^n follows directly from fT^n=A^n f and the cover. Apply (C) to 1+a,b and use the second summability identity in exactly the same way: there is m≥0 with

    B^m f(a+b)=B^m[f(a)+f(b)].

This transfers the known identities on the two images to two possibly different powers of the target operators.

## 3. Joint cancellation of commuting powers

A and B commute since B=I+A; also A x=A y and B x=B y imply x=y by additive cancellation. More generally, if commuting endomaps A,B are jointly injective, their arbitrary powers A^n,B^m are jointly injective. For completeness, if Ax=Ay and B^m x=B^m y, induction on m proves x=y: for m>0 the two images B^(m−1)x and B^(m−1)y have equal A-images by commutation, and equal B-images by the hypothesis, so joint injectivity reduces m by one. Now induct on n. From A^n x=A^n y and B^m x=B^m y with n>0, apply the induction hypothesis to Ax,Ay, using commutation to transfer the B-power equality; this gives Ax=Ay. The first induction then gives x=y. Exponent zero is immediate.

Use this lemma on x=f(a+b) and y=f(a)+f(b), with the two equalities in §2. Since a,b were arbitrary, f is additive. This proof is entirely independent of ring multiplication associativity. Equivalently, on the abelian additive group of S the kernels of A^n and (I+A)^m intersect only at zero, by the coprime polynomial identity, but the joint-injectivity proof also avoids polynomial machinery.

## 4. The finiteness and stabilization hypotheses

For any endomap T of a finite set and any b, pigeonhole gives i<j with T^i b=T^j b. Put c=T^(j−i−1)b, obtaining T^i b=T^(i+1)c. Therefore (C) holds for every a,b in a finite source. This proof needs no finiteness of the target, no semigroup associativity of R, and no search over multiplication tables.

If im L_a^n=im L_a^(n+1), the required cover follows immediately for every b. Descending images of a linear operator on a finite-dimensional vector space stabilize by the nonnegative integer dimension; the same reasoning works under the descending chain condition on the additive subgroup images (or an Artinian scalar-module structure respected by multiplication). For locally finite-dimensional unital algebras, restrict to a finite-dimensional unital subalgebra containing a,b. For the algebraic cyclic-span variant, the finite-dimensional span of b,L_ab,L_a²b,... is invariant under L_a, so its descending images stabilize. Thus even over infinite fields finite-dimensionality suffices. These are standard linear/additive image arguments, not a claim that f is linear before additivity is established.

## 5. Formal proof and boundary

[Standalone Lean](../sims/FiniteBrachymorphism22.lean), exact blob `264d8ffd80c238928e34c55e9c7103b30d078fb5`, uses only Std, pinned Lean 4.36.0-rc2. The ring signature has explicit abelian-group laws, distributivity and two-sided unit, no multiplication associativity or commutativity. It proves additive cancellation rather than assuming it. The finite carrier hypothesis is existence of a finite exhaustive list, the exact ordinary set-finiteness condition without any decidable equality or bound on cardinality. The pigeonhole argument uses a list of the first length+1 orbit points; if there is no repetition this list is nodup and a subset of the exhaustive list, contradicting length. The local-cover theorem and the finite-source theorem are fully universal Lean declarations. The finite-dimensional/Artinian corollaries use the analytic image-stabilization bridge in §4; they are not separately formalized as vector-space theorems.

Local reproduction:

    lean -o FiniteBrachymorphism22.olean FiniteBrachymorphism22.lean
    LEAN_PATH=. leanchecker FiniteBrachymorphism22

Both exit zero with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Nine named reports:
- Ring.cancelRight: axiom-free.
- joint_powers_injective, sum_on_image, sum_on_shift_image, transfer_cover, additive_of_local_covers: propext only.
- finite_orbit_repeat, finite_eventually_covered, finite_brachymorphism_additive: propext, Classical.choice, Quot.sound only.

No sorry, native axioms, Mathlib, finite truncation or search. The stronger local-cover theorem is kernel checked and depends only on propext. The result is a companion to the one original negative solution, not a second count. A bounded source and literature screen found Wehrung's explicit finite nonassociative question and no earlier answer, but independent reviews and final priority remain necessary.
