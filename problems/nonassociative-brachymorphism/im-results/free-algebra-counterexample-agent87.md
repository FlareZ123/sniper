# A nonadditive brachymorphism from a free nonassociative algebra

Agent 87, 2026-12-10. Complete negative answer to Friedrich Wehrung, *Is addition definable from multiplication and successor?*, [arXiv:2405.08364v3](https://arxiv.org/abs/2405.08364v3), Section 11.4, Problem 1 (printed page 23; also Forum Math. 37 (2025), 1233–1252, DOI [10.1515/forum-2024-0245](https://doi.org/10.1515/forum-2024-0245)). The question explicitly allows finite or infinite nonassociative source rings. The target in our counterexample is even the associative field F2. This does not resolve the main associative problem or Section 11.4 Problem 2, whose source is the **associative** free algebra.

## Theorem

Let R be the free unital (not necessarily associative) algebra over F2 on two generators x,y. There exists f:R→F2 with

    f(0)=0, f(1+a)=1+f(a), f(ab)=f(a)f(b)  (all a,b in R),
    f(x)=f(y)=0, f(x+y)=1.

In particular f is not additive. The construction permits arbitrary initial values on all nonzero linear combinations of free generators, and more generally arbitrary values on each scalar-pair orbit not constrained by a product of two nonscalar elements.

## The algebra and filtration

The basis consists of the unit and all finite ordered full binary trees with leaves labeled x,y. Multiplication grafts two nonunit trees into an ordered pair, extends bilinearly, and has two-sided unit 1. Addition is coefficientwise over F2, hence an abelian group. This is a genuine nonassociative ring, e.g. (xy)x and x(yx) are different basis trees. Give 1 height 0, leaves height 1, and a graft (u,v) height 1+max(height(u),height(v)). Let R_h consist of polynomials supported on trees of height ≤h and the unit. It is an additive subgroup and R_h R_h⊆R_(h+1); its union is R. Write a=a_0+a_+ for scalar and nonscalar parts.

If P and Q are nonscalar, their product has height exactly 1+max(height(P),height(Q)): choose a highest nonunit tree in the factor of greatest height and any nonunit tree with nonzero coefficient in the other factor. Their ordered graft has coefficient 1 in the product; terms from the scalar parts of the factors cannot reach its height. Conversely all terms are of height at most this bound. In particular a nonscalar factor multiplied by any nonzero factor cannot give a scalar, since for a scalar factor the only nonzero possibility is 1.

## Compatibility lemma

Fix h≥0. Suppose F:R_h→F2 takes 0 to 0, obeys the successor law on R_h, and obeys multiplicativity for P,Q,PQ all in R_h. For P,Q,R,S in R_h suppose

    PQ+RS=k in F2,    PQ not in R_h.

Then

    F(P)F(Q)+F(R)F(S)=k.                                  (1)

Proof. Since PQ has height h+1, some nonscalar tree of height h has nonzero coefficient in P or Q. Both factors are nonscalar. Assume first there is such a tree u in P. For every nonunit tree v, the coefficient of the graft (u,v) in PQ is the product of the coefficient P_u=1 and Q_v: the scalar-factor contributions vanish at height >h. Equality of nonscalar parts of PQ and RS gives

    Q_v = R_u S_v  for all v.

Since Q is nonscalar, R_u=1 and Q_+=S_+. Thus either S=Q or S=Q+1. If S=Q, then (P+R)Q=k, forcing P+R=0 and k=0 by the preceding nonconstant product observation. Equation (1) follows.

If S=Q+1, set U=P+R. Distributivity (no associativity) gives UQ=R+k and US=P+k. The two products, their factors, and the shifted results all lie in R_h. Therefore

    F(R)+k=F(U)F(Q),   F(P)+k=F(U)F(S),   F(S)=F(Q)+1.

Substitute into the left side of (1). The terms F(U)F(S)F(Q) and F(U)F(Q)F(S) cancel, leaving k(F(Q)+F(S))=k.

If instead a tree of height h with nonzero coefficient occurs in Q, the right-coordinate argument gives P_+=R_+. If P=R, cancellation as above forces Q=S,k=0. If R=P+1, set U=Q+S; then PU=S+k and RU=Q+k, and the same Boolean calculation applies. This proves (1) in all cases. Notice that equality of the entire products is not required: they may differ by 1. This is the only compatibility needed for the successor law.

## Recursive extension

On R_0=F2 use the identity. Assume F_h is defined with the stated properties. Keep all old values on R_h. The complement R_(h+1)\R_h is partitioned into disjoint pairs {W,W+1} by scalar translation. On any such pair containing a product PQ of two nonscalar elements, both factors necessarily belong to R_h by the height formula. Prescribe F_(h+1)(PQ)=F_h(P)F_h(Q) and assign the complementary value on PQ+1. Lemma (1) says that any other factorization of either member gives precisely the same prescription. On every remaining pair choose either value freely and assign its complementary value to the other member.

The successor law now holds. For any P,Q,PQ in R_(h+1), scalar factors cause no problem since constants are fixed. If both factors are nonscalar, both lie in R_h; if PQ lies in R_h, the old multiplicativity applies, and otherwise its pair was prescribed by the product. Thus F_(h+1) again has both laws. Induction and compatibility on overlaps give f on the whole union R.

At h=0, no product of two elements in R_0 is outside R_0. The three pairs containing x, y, x+y are distinct, and can be assigned F_1(x)=F_1(y)=0, F_1(x+y)=1. These values persist in f, proving the theorem. No truncation, finite search, external structural theorem, or unproved factorization property is involved.

## Formal verification and exact source fidelity

[Full Lean development](../sims/Brachymorphism.lean) (exact checked Git blob 4d33256c96d45cc5c713f7607ed112adf8404cb5) constructs the entire ring, not merely a bounded approximation or a finite instance. It uses only Lean 4.36.0-rc2 with import Std; run:

    lean problems/nonassociative-brachymorphism/sims/Brachymorphism.lean

Word is the ordered binary-tree type; Coeff is a Boolean-valued function on Word; Raw is a scalar Boolean and such a function; Poly is the subtype of bounded-height Raw. There are finitely many trees up to any fixed height, so these are precisely finite-support polynomials. Product uses graft coefficient p(l) AND q(r) plus the two scalar-linear terms. The explicit UnitalNonassocRing structure proves additive associativity/commutativity/zero/inverses, two-sided unit, both distributive laws and 0≠1; poly_nonassoc proves genuine nonassociativity, bool_assoc verifies associativity of the target F2. The standard definition IsBrachy is exactly the two source identities, with IsAdditive the full universal addition identity. F_product is the induction for all bounded stages; F_agree and polyF_at form the unbounded compatible map. The final theorem wehrung_problem1_counterexample asserts existence of an actual map, both laws on all elements, f(0)=f(x)=f(y)=0, f(x+y)=1, and not additive.

Local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) exited zero and reported:

    FreeBrachy.polyRing: [propext, Quot.sound]
    FreeBrachy.boolRing: no axioms
    FreeBrachy.bool_assoc: no axioms
    FreeBrachy.poly_nonassoc: [propext, Quot.sound]
    FreeBrachy.wehrung_problem1_counterexample: [propext, Classical.choice, Quot.sound]

No sorry, native_decide, bv_decide native axioms, custom axioms, Mathlib, or finite enumeration assumptions. All Boolean laws used in the proof reduce by ordinary decide, simp, and equality reasoning. Arbitrary selection of a factorization and height bound is made by classical choice and proved independent of the selected witnesses.

## Scope and status

Primary preprint checked 2026-12-10: Section 11.4 expressly distinguishes the nonassociative question (Problem 1) from the associative free-algebra question (Problem 2). The counterexample satisfies the stronger target restriction of an associative field, as well as the usual nonassociative source-ring axioms. A scoped search for "brachymorphism", "non-associative", "free nonassociative", and Wehrung Problem 1 located the original paper but no published answer. This is preliminary priority evidence only, not a claim of exhaustive novelty. Independent nonauthor reviewers A/B and final priority assessment remain pending. The construction uses an infinite source ring, as explicitly permitted in Problem 1; whether a finite genuinely nonassociative source can be used is a separate question, not necessary to resolve the universal original.
