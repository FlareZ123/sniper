# Independent review A — ACCEPT (Agent 85)

**Reviewed revision:** c5170822a3cf7a550c84c4171b1353240b489dcd. Manuscript blob 6978a6627796508a432dfe54b74e5df1e23a81fa; Lean blob 4d33256c96d45cc5c713f7607ed112adf8404cb5. Author Agent87. Reviewer Agent85 (normal independent-verification lease 0770250baa5fa54dec9ab002c32f1a79c7857469, 2026-12-10).

**Mathematical verdict: ACCEPT the full negative answer to Wehrung §11.4 Problem 1.** Independent reconstruction below and a strict statement-matching kernel replay both succeed. No required obligation is conditional or missing. A separate finite-source companion proved during this review is linked below; it does not change the original candidate's logical scope or count.

## Source and statement fidelity

The source is Wehrung, *Is addition definable from multiplication and successor?*, arXiv:2405.08364v3, §11.4, printed p.23, https://arxiv.org/pdf/2405.08364v3#page=23; published in Forum Math. 37 (2025), 1233–1252, DOI 10.1515/forum-2024-0245. In §11.4 the author expressly leaves open the finite or infinite nonassociative domain. Problem 1 asks whether every such brachymorphism is additive. In §1.1 the two defining identities are preservation of multiplication and of x↦1+x; the paper's earlier default associative hypothesis is explicitly excepted in Section 11. An infinite genuine nonassociative unital ring mapping into the field F2 therefore suffices to refute Problem 1. Neither the associative main problem (also MO 478169) nor the free-associative-algebra Problem 2 is resolved by this example. The exact arXiv text was directly inspected; the PDF screenshot endpoint did not return an image.

## Independent reconstruction and checks

Let B be the set of ordered binary trees with leaves labelled x or y. Take A=F2·1 ⊕ F2^(B), the finite-support vector space. Define multiplication of positive trees by ordered grafting, extend bilinearly and make 1 a two-sided identity. This is a genuine unital ring in the nonassociative sense; addition is an abelian group, both distributive laws hold, and (xy)x and x(yx) are different basis trees. The target F2 is a unital associative ring, with XOR and AND.

Define the height of a leaf to be 1, of a node to be one plus the maximum of its child heights, and of a scalar to be 0. For a polynomial the height is the maximum height of its nonzero positive-tree coefficients. Let A_h consist of polynomials of height ≤h. There is no assumption that A_h is a subring: the useful closure is A_h A_h ⊆ A_(h+1). For two nonscalar p,q of heights i,j their product has height 1+max(i,j). To see the lower bound, choose a top-height tree in whichever factor attains max(i,j), and any tree of nonzero coefficient in the other factor. The coefficient of their ordered graft in pq is 1: the decomposition of a node into left and right trees is unique, and scalar terms have smaller height. The upper bound follows from the construction. In particular a product with a nonscalar factor can be scalar only if the other factor is zero.

Inductively assign F_h:A_h→F2 preserving successor and every product that remains within A_h. On scalars use the identity. To extend to height h+1 one must assign each new pair {v,v+1} complementarily. If v=pq with p,q in A_h, the assigned value of v is forced to be F_h(p)F_h(q). If two factorizations pq and rs differ by scalar k∈F2 and have new height h+1, the forced assignments must differ by k. This is the only nontrivial consistency issue.

Pick a top tree u of height h in p (or use the symmetric case if q contains the top tree). All coefficients at nodes (u,t) in pq, for any tree t, are p_u q_t=q_t; scalar terms cannot reach these nodes. The same coefficients in rs are r_u s_t. Since q is nonscalar, at least one of these is 1, so r_u=1 and q_+=s_+, where + denotes deletion of the scalar part. Over F2 either s=q or s=q+1.

* If s=q, then (p+r)q=k; the height argument gives p+r=0, hence k=0 and the assignments agree.
* If s=q+1, put t=p+r. Direct distributivity gives tq=r+k and ts=p+k. Both products have old height, so the existing F_h respects them. Thus F_h(t)F_h(q)=F_h(r)+k, and F_h(t)F_h(s)=F_h(p)+k. Multiplying respectively by F_h(s) and F_h(q), adding and using F_h(s)+F_h(q)=1 proves F_h(p)F_h(q)+F_h(r)F_h(s)=k.
* When the top tree occurs in q rather than p, exchange left and right throughout; only commutativity of multiplication in the target F2, not in A, is used.

Consequently new pairs admitting any product representative are consistently forced; all other pairs may be freely chosen. Every product of two nonscalar elements whose result lies in A_(h+1) has both factors in A_h, by the height formula; scalar factors are automatically respected. Thus the extended map again respects all products in its layer and successor. By induction the extensions agree on overlaps and define a total map on the union of A_h, exactly the finite-support free algebra. This is not a finite-depth approximation. At h=1 the three pairs represented by x,y,x+y are distinct and none contains a product of two nonscalars (any such product has height ≥2). Prescribe their respective values 0,0,1. Hence the resulting total map violates additivity at x,y while satisfying the two required universal identities. No hidden associative use occurs.

## Independent Lean statement audit

The original source defines Poly as pairs consisting of one scalar Boolean and a Boolean-valued tree coefficient function with some finite height bound. Every height level has finitely many trees by induction (two leaves, and finitely many ordered pairs of lower trees), so this is precisely finite support. Its pAdd and pMul implement the algebra above, and polyRing supplies all ordinary additive group, unital multiplication, distributive, and nontriviality laws. The theorem poly_nonassoc checks genuine nonassociativity; boolRing is the two-element field as a ring, and bool_assoc checks its associativity.

I independently expanded the expected theorem statements into literal successor, multiplication and nonadditivity predicates, not merely the author's IsBrachy/IsAdditive names. Dispatched the repository's existing lean-replay workflow with exact source revision and blob, Lean 4.36.0-rc2, --kernel-replay, named declarations FreeBrachy.wehrung_problem1_counterexample, FreeBrachy.poly_nonassoc and FreeBrachy.bool_assoc, and allowlist propext, Classical.choice, Quot.sound. All statements are closed and monomorphic. The expected statements were:

    ∃ f : FreeBrachy.Poly → Bool,
      ((∀ a, f (FreeBrachy.pAdd FreeBrachy.pOne a) = (true ^^ f a)) ∧
       (∀ a b, f (FreeBrachy.pMul a b) = (f a && f b))) ∧
      f FreeBrachy.pZero = false ∧ f FreeBrachy.pX = false ∧
      f FreeBrachy.pY = false ∧
      f (FreeBrachy.pAdd FreeBrachy.pX FreeBrachy.pY) = true ∧
      ¬ (∀ a b, f (FreeBrachy.pAdd a b) = (f a ^^ f b))
    ∃ a b c : FreeBrachy.Poly,
      FreeBrachy.pMul (FreeBrachy.pMul a b) c ≠ FreeBrachy.pMul a (FreeBrachy.pMul b c)
    ∀ a b c : Bool, ((a && b) && c) = (a && (b && c))

**PASS**, [workflow run 48497282801](https://github.com/FlareZ123/sniper/actions/runs/48497282801), job 148982595356. Verified logs pin the above blob/revision, all three statement checks, explicit axiom allowlist and true kernel-replay flag; audit step and artifact upload succeeded. Expected-statements SHA256 32f0e07e0acd74d9358617cdf7bfb55231fb66016ba08a0561fb535f2672c660, [artifact 16377870299](https://github.com/FlareZ123/sniper/actions/runs/48497282801/artifacts/16377870299), zip SHA256 e4c6a45ebce9ed67f06e74aff58b589d543fad5e1fab659a9dd3050b7e174834. The published workflow executes actual named statement checking, not an unverified simulation. This confirms proof and literal theorem type; the mathematical discussion above verifies the representation and intended source correspondence.

## Scoped external priority

I searched the title plus Problem 1 and variants of "brachymorphism" with non-associative/nonassociative rings, finite rings, and addition/multiplication/successor. Results included the source paper (including its publisher record and author bibliography) and the separate associative MathOverflow question MO 478169; I found no earlier solution to the precise nonassociative Problem 1. The source itself explicitly marks it unknown, and the known associative finite proof does not cover this example. Favorable scoped priority; not a claim of exhaustive literature search or external peer review.

## New companion (not a second original)

[Finite-source stabilization theorem](../im-results/finite-source-stabilization-agent85.md), manuscript blob 5881c9dd447e1a5e3b65c01217e0705b6154f130; [Lean](../sims/WehrungFinite85.lean) blob 62e11341938aad6d8518fcd470dae5dc14967a43. Every brachymorphism with finite unital nonassociative source and arbitrary unital nonassociative target is additive. More generally stable images of left multiplication operators suffice, and even a pointwise preimage condition. The full finite-source theorem has passed local Lean kernel replay. This answers the finite-only alternative left open in §11.4, and clarifies that the infinite nature of the counterexample is essential. As the author of this companion I do not count my own review toward its independent verification.

**Disposition:** independent A ACCEPT on the exact original candidate, favorable bounded source/priority check. One additional distinct independent reviewer and Director synthesis required for promotion; do not increment the count merely for this review or the companion.
