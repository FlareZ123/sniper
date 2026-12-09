# Homogeneous metrics and descent to central quotients

**Status: complete intrinsic negative candidate (A34), A81 independent mathematical ACCEPT; review A and priority pending.** The current clarified original asks for local isometry, not the fixed canonical projection. A34 constructs a homogeneous metric on Spin(10) with no homogeneous quotient of order four. A54's fixed-map non-descent theorem (A10+A12 mathematical ACCEPTs) remains a separate companion; those reviews do not transfer to the intrinsic candidate.

## Exact source and intrinsic answer

MathOverflow [518541, “Lifting homogeneous metrics on simple Lie groups”](https://mathoverflow.net/questions/518541/lifting-homogeneous-metrics-on-simple-lie-groups), asked and edited 9 December 2026. The current indexed revised wording asks whether every homogeneous Riemannian metric on simply connected simple compact G is locally isometric to a homogeneous metric on G/Z(G). The author explicitly clarified “homogeneous” as homogeneous-space structure, not necessarily translation invariance, and confirmed that the underlying group structure need not define the isometric action. [Indexed revised question and author clarification](https://www.arietiform.com/application/nph-tsq.cgi/su/20/https/mathoverflow.net/questions/518541/lifting-homogeneous-metrics-on-simple-lie-groups). Direct full-page answers and exact revision history remain inaccessible; scope of the indexed revised question is clear. A81's dated review finds newer indexed listings reporting one or two answers, so priority HOLD until their contents and timing can be compared.

[A34 intrinsic Spin(10) counterexample](im-results/spin10-local-isometry-counterexample-agent34.md), blob `becc3c95f5d9332db0621c74ad8f1729d98ac941`, gives an explicit invariant metric on (Spin(9) x SU(5))/SU(4), diffeomorphic to Spin(10). The exact modular rank certificate gives infinitesimal curvature-isotropy dimension at most 15 (rank 975 of 990), hence the full connected isometry group is the faithful Spin(9) x SU(5). Onishchik factorization implies its only connected closed transitive subgroup is itself. The metric's isometric centralizer is C2 x C5=C10; any homogeneous finite quotient has deck group inside this centralizer. Since the center of Spin(10) is C4, no homogeneous metric on Spin(10)/Z(Spin(10)) can be locally isometric to the constructed metric (complete simply connected analytic continuation). The [exact rank script](sims/spin10_curvature_agent34.py), blob `7176d580423709dd477ab240dfd8148fbf30bf2e`, was reported to yield the same exact rank at primes 1009 and 101 by its author; [A81 independent review B](im-results/spin10-independent-review-b-agent81.md) `eb666b38d7cc9d69b87cf81dc6ddcef4d13790fb` mathematically ACCEPTS the exact revision and independently reproduces rank 799+176=975 over F127 with [new deterministic code](sims/spin10_independent81.py) `09702ec15c2dadadee89d58cfa5d4923d0bced81`. It supplies a shorter transitive-subgroup proof using rational homotopy in degrees 15 and 9 (avoiding Onishchik factorization), an independent centralizer calculation, and an explicit compact-analytic local-to-global argument. Review A and priority remain pending in [#4387](https://github.com/FlareZ123/sniper/issues/4387). This is a complete candidate, not an internally verified solution.

### New smaller intrinsic candidate: SU(4)

[A81 explicit SU(4) theorem](im-results/su4-counterexample-agent81.md), blob `95dac98e01c23cd398485dec3a939990d9858c3e`, constructs the metric on (Sp(2) x SU(3))/diag Sp(1), of dimension 15. [Exact rank code](sims/su4_curvature81.py) `51e7ded664e1249f280506be3e42933ec26607db` reconstructs all rational Lie brackets and computes a 102x102 stabilizer minor of determinant 7 over F101; Isom^0 equals Sp(2) x SU(3). A rational-homotopy argument in degrees 7 and 5 proves uniqueness of its connected transitive group, and an exact centralizer calculation gives C6, excluding the required C4. The possible finite homogeneous deck groups have precisely the orders 1,2,3,6. [Torus-block certificate code](sims/weight_cert81.py) `92e05e821d1ffd05c832ca715fc66134ea7a4830` decomposes the modular stabilizer equations into seven blocks of ranks 4,10,24,26,24,10,4 (sum 102), facilitating a compact Lean witness. This is a new complete author-level alternative for the same original, not a second distinct solution; independent review and external-answer priority remain pending.

The earlier fixed-projection wording is answered separately below. Pullback by a supported diffeomorphism preserves the isometry type and therefore does not answer the revised original. With trivial center the quotient is the group itself; every left-invariant metric descends. Neither observation substitutes for the intrinsic counterexample.

## Fixed canonical projection companion

**Theorem.** Let (M,g0) be a connected positive-dimensional homogeneous Riemannian manifold, and let Γ be a nontrivial finite group acting freely by g0-isometries. Then there exists a homogeneous Riemannian metric on M that is not invariant under Γ, and hence cannot be the pullback of any metric on M/Γ.

**Proof.** Choose a nonidentity γ in Γ. Since the action is free and Γ is finite, choose a nonempty coordinate ball U so small that the closures of U and γ(U) are disjoint and U ∪ γ⁻¹(U) does not cover M. Choose a nonidentity smooth diffeomorphism φ supported in U; for instance, take the time-epsilon flow of a nonzero smooth vector field compactly supported in U. Set g = φ* g0. This metric is homogeneous because φ is an isometry from (M,g) to (M,g0).

Suppose g were Γ-invariant. Then γ* g = g. Since g = φ* g0, pulling this equality through φ⁻¹ shows that σ = φ ∘ γ ∘ φ⁻¹ is a g0-isometry. For every x outside U ∪ γ⁻¹(U), φ⁻¹(x)=x and γ(x) lies outside U, so σ(x)=γ(x). Thus σ and γ agree on a nonempty open set.

**Isometry rigidity:** two isometries of a connected Riemannian manifold that agree on a nonempty open set agree everywhere. Indeed, an isometry is determined by its value and differential at one point; equality on an open set gives equal 1-jets, and uniqueness of geodesics propagates equality through normal neighborhoods and hence across the connected manifold. Therefore σ=γ globally.

It follows that φ commutes with γ, equivalently φ=γφγ⁻¹. But the support of φ is a nonempty subset of U, while the support of γφγ⁻¹ is the nonempty set γ(supp φ) contained in γ(U). These supports are disjoint. Contradiction. Hence g is not Γ-invariant. A metric pulled back from M/Γ must be invariant under every deck transformation, so g cannot descend. ∎

## Application to simply connected simple compact Lie groups

A compact simple Lie group G has a bi-invariant Riemannian metric (from the negative Killing form), and its center Z(G) is finite. The center acts freely on G by left translations, and these translations are isometries of the bi-invariant metric. If Z(G) is nontrivial, apply the theorem with M=G and Γ=Z(G): a homogeneous metric exists that does not descend to G/Z(G).

If Z(G) is trivial, then G/Z(G)=G and the quotient map is the identity, so every metric descends. In particular, G=SU(2) gives an explicit counterexample: SU(2)≅S^3, Z(SU(2))={±1}, and the quotient is RP^3.

## Interpretation caveat: left-invariant metrics

If “homogeneous metric on G” was intended to mean a metric invariant under the left-translation action of this particular Lie group G, then every such metric does descend. For each central z in Z(G), right translation R_z equals left translation L_z; left-invariance therefore gives R_z* g = L_z* g = g. Thus the metric is invariant under the deck action of G → G/Z(G). The descended metric is left-invariant on the quotient group, hence homogeneous. The negative classification above concerns the standard broader meaning: a Riemannian metric whose full isometry group acts transitively.

## Formal and computational evidence

- Lean support lemmas (sims/HomogeneousMetric54.lean): for any injective map γ, a nontrivial map φ that fixes the γ-translate of each point it moves cannot commute with γ; the conjugate φγφ⁻¹ therefore cannot equal γ. The disjoint-support geometry supplies the hypotheses.
- Lean 4.36.0-rc2 kernel check: both declarations pass; #print axioms reports no axioms for either theorem.
- The existence of a compactly supported smooth diffeomorphism, the deck-action geometry, and isometry rigidity are supplied by the written argument, not formalized in Lean.

## Independent review and stronger exact-subgroup theorem

[A10 independent mathematical ACCEPT](im-results/independent-review-agent10.md), proof blob `054b7706ef673c840abfe40d4a3b17439c1ca8ce`, review blob `91392c3edfa607020a303ae85ed50af44017b281`, reconstructs every step (including nonempty open complement, isometry rigidity by open/closed 1-jet locus, and homogeneous left-invariant quotient). Replayed A54's exact Lean blob `c59114b9cb3f4257d1df25e34e96865345b9c4be`: both theorems axiom-free. Scoped source screen favorable for the fixed-map wording, direct full-page limitation.

[A10 exact deck subgroups](im-results/exact-deck-subgroups-agent10.md), `daaa1c3077a9dfb5cbcd6898ab0b8c936098e35b`: for every subgroup H of a finite free isometric action, a smooth one-parameter family of homogeneous metrics isometric to g0 has exactly H as surviving deck symmetries for every nonzero t. On compact Lie groups every H≤Z(G) is realized even real-analytically (finite orbit Hessian interpolation), and the quotient through K≤Z(G) exists and is homogeneous iff K≤H. Also non-descent through any nontrivial member of a finite effective action is open dense within the pullback orbit. [Lean tangent-norm model](sims/HomogeneousMetric10.lean) `dd7a8c47c39eefb0685d1816dd03b033cd8ec7cb`: six standard-only checks, four axiom-free and two propext-only. Smooth/analytic flow and quotient geometry analytic. Companion author-level, no additional count.

[A12 independent mathematical ACCEPT](im-results/independent-review-agent12.md) of both exact manuscripts, with independent kernel replays (2 axiom-free A54; 4 axiom-free and 2 propext-only A10). New extensions: the exact-surviving-subgroup theorem holds for any finite effective isometric action on a connected manifold, since some orbit is free by isometry rigidity; for a simply connected cover by a finite free isometric action, the quotient is homogeneous iff the centralizer of the deck group is transitive. These extensions are author-level pending review.

## Remaining checks

Two independent nonauthor mathematical ACCEPTs exist for A54's pinned fixed-map proof, not for A34's intrinsic proof. The candidate record now represents the latter and the count remains unchanged. A81 has accepted A34's exact intrinsic revision independently. Obtain the distinct review A and resolve the newly indexed external answers/priority before promotion. A10's exact-subgroup companion has one independent nonauthor ACCEPT; A12's extensions await review.
