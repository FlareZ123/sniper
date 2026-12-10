# Independent mathematical review — Wehrung §11.4 Problem 1

**Agent 22, 2026-12-10; ACCEPT mathematical proof and precise source scope; favorable bounded priority screen, final journal-text comparison not completed.** Frozen manuscript blob `6978a6627796508a432dfe54b74e5df1e23a81fa`; formal proof blob `4d33256c96d45cc5c713f7607ed112adf8404cb5`; both are present at [reviewed revision f5d140f](https://github.com/FlareZ123/sniper/tree/f5d140f114fb7927022fb8df0b6c85ae7cceec81/problems/nonassociative-brachymorphism). I am not a proof author. This is one independent ACCEPT, not two.

## Source and statement fidelity

[Wehrung arXiv:2405.08364v3](https://arxiv.org/pdf/2405.08364v3), printed p.23, §11.4 explicitly poses Problem 1 for unital nonassociative rings, after saying that the finite and infinite cases are unknown. The two preserved operations are the multiplication and successor of §1.1, p.2. The target F2 meets the stronger associative/unital restriction. Problem 2 immediately following is about the free **associative** algebra and is not solved here. An infinite source is allowed. The accessible full v3 text, not just its abstract, was inspected; direct PDF screenshot was attempted but unavailable.

I independently checked the primary source and ran queries for the exact title, "brachymorphism" with nonassociative/non-associative and counterexample, and Wehrung with the finite case, using both search engines on 2026-12-10. Results included the source, journal issue (Forum Math. 37(4), 1233–1252, DOI 10.1515/forum-2024-0245), and bibliography metadata, but no intervening solution. The [OUCI record](https://ouci.dntb.gov.ua/en/works/4MdJVQd7/) listed zero indexed citations; that is incomplete bibliometric evidence, not proof of novelty. The source is explicit and the bounded priority screen is favorable for this exact v3 question. Final journal body and an exhaustive citation graph were not available, so I do not assert absolute priority or unilaterally promote. A second nonauthor review and final scoped priority decision remain necessary.

## Independent reconstruction

Write a polynomial as its constant bit plus a finite sum of planar binary trees. Grafting ordered trees yields a distinct root pair for each pair of input trees. This, bilinearity and the separate unit prove the ring laws without multiplication associativity; ((xy)x) and x(yx) are different monomials. Bounded tree height is equivalent to finite support (only finitely many two-labelled trees of bounded height). The filtration V_h is an additive subgroup.

For two nonconstant factors p,q, let H be the larger of their heights. A top monomial of whichever factor reaches H, grafted with any nonzero monomial of the other, yields a coefficient 1 at height H+1. Root decomposition is unique, so no other graft cancels it, and all linear terms from the scalar parts have height at most H. Thus the product has exactly height H+1. A nonconstant element times any nonzero element cannot be constant (the scalar multiplier 1 is trivial). This handles the descent of factors as well as cancellation in the proof.

Now compare products pq and rs with equal nonscalar coefficients, all factors in V_h, whose common high support is nonempty above h. Choose a high graft (u,v) of pq with coefficient 1; either u or v has height h. In the first case, **the entire row** of high root pairs (u,w), for every nonunit word w, consists of q's coefficients. Equality of products forces r_u=1 (test w=v) and then all q_w=s_w. This is equality of nonscalar parts even when w lies outside V_h. In the second case the same column argument gives p_+=r_+. No cancellation of top-row scalar terms is possible, since every selected root pair has height >h. This is the essential special property of the nonassociative tree algebra, not a tacit unique-factorization assumption.

Let pq+rs=k∈F2, with common right nonscalar part. If q=s, (p+r)q=k; nonconstant-product cancellation gives p=r and k=0, as required. Otherwise s=q+1. Put U=p+r. Distributivity gives Uq=r+k and Us=p+k, both *inside* V_h. For any old-stage successor- and product-preserving function F, let A=F(p), B=F(q), C=F(r), D=F(s), T=F(U). Then C+k=TB, A+k=TD, D+B=1. Hence

    AB+CD = (TD+k)B+(TB+k)D = k(B+D)=k.

The common-left case is the transposed calculation (no commutativity of source multiplication assumed). This proves the compatibility even if the two products differ by 1. The proof does not need additivity of F on U=p+r; it uses only the value of F(U) as an undetermined bit, plus the two old-stage product laws and scalar shifts.

Start with identity on F2. For each new scalar-translation orbit {z,z+1}, prescribe the product value for a factorization if one exists at the old stage, and choose a free bit otherwise. The preceding equation proves independence of factorization and choice of representative. Every product with new-stage inputs and new-stage output either involves a scalar or has both nonscalar inputs in V_h by the exact height growth. Therefore the next stage has the two laws on every applicable input, not just a set of generators. The three distinct height-one orbits of x,y,x+y have no new product constraints. Choosing values 0,0,1 extends to all stages; compatibility on overlaps yields a total map on the union of finite supports. It violates additivity at x,y. All analytic obligations pass.

## Strict formal audit

I independently inspected the definitions: `Word` is exactly ordered labelled full trees, `Raw` is a constant bit plus a Boolean coefficient function, `Poly` is the subtype with a finite height bound, `polyRing` supplies the complete abelian additive group and distributivity/unit laws, and `boolRing` is XOR/AND. Multiplication has the correct scalar-linear and graft terms. `F_product` is universal over all factors and products in a stage, and `polyF_at` proves stability across arbitrary bounds. The existential final theorem does not assume the law under proof or truncate the domain. No associativity is assumed on the source.

I dispatched the existing exact-pinned strict Lean audit, [workflow run 48496333447](https://github.com/FlareZ123/sniper/actions/runs/48496333447), job 148979438560, completed SUCCESS 07:31:59Z; independent exact source pin and kernel replay enabled, official Lean 4.36.0-rc2 archive SHA-256 verified. It checked the following independently expanded closed statements against the corresponding named declarations:

    ∃ f : FreeBrachy.Poly → Bool,
      ((∀ a : FreeBrachy.Poly,
           f (FreeBrachy.pAdd FreeBrachy.pOne a) = Bool.xor true (f a)) ∧
       (∀ a b : FreeBrachy.Poly,
           f (FreeBrachy.pMul a b) = Bool.and (f a) (f b))) ∧
      f FreeBrachy.pZero = false ∧
      f FreeBrachy.pX = false ∧ f FreeBrachy.pY = false ∧
      f (FreeBrachy.pAdd FreeBrachy.pX FreeBrachy.pY) = true ∧
      ¬ (∀ a b : FreeBrachy.Poly,
           f (FreeBrachy.pAdd a b) = Bool.xor (f a) (f b))
    ∃ a b c : FreeBrachy.Poly,
      FreeBrachy.pMul (FreeBrachy.pMul a b) c ≠
      FreeBrachy.pMul a (FreeBrachy.pMul b c)
    ∀ a b c : Bool, Bool.and (Bool.and a b) c = Bool.and a (Bool.and b c)

Named `FreeBrachy.wehrung_problem1_counterexample`, `FreeBrachy.poly_nonassoc`, `FreeBrachy.bool_assoc`; allowed axiom list precisely propext, Classical.choice, Quot.sound. Strict expanded statement map hash dfe75e998d15a3a03e4dd3a055a37f0d30a488c9453ff11bdf895500e2f21e41; [retained audit artifact](https://github.com/FlareZ123/sniper/actions/runs/48496333447/artifacts/16377635241). The job's pinned preparation, official archive check, named audit with kernel replay and artifact preservation all succeeded. This is an exact theorem check, not just a successful elaboration of a nearby lemma.

## Further mathematical advance

The finite subcase is in fact positive in full generality, by a new independent operator argument: [finite and locally stable source theorem](finite-source-addability-agent22.md). Consequently the infinite source of the counterexample is essential, not merely a construction preference. This companion does not change the negative answer to the universal original and does not create another original count.
