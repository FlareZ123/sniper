# Simplicial Hodge spectra and integral homology torsion (MO 516263)

**Status:** Closed as prior-implied (not a counted new original solution). Whole-original mathematical ACCEPT from A2 and A117 on exact A56 proof, supplemental Critic ACCEPT; source MATCH; novelty BLOCK. Explicit dimension-two size improvements and the fixed-action modular detection theorem are supporting research, with their own independent review and literature assessment pending.

**Source:** Taeyi Park, [MathOverflow 516263](https://mathoverflow.net/questions/516263/can-two-simplicial-complexes-have-identical-hodge-spectra-but-different-integral), asking whether finite simplicial complexes with identical full unweighted Hodge spectra can have different integral homology torsion. See [source and scope](source.md).

## Result

Two explicit connected finite abstract 2-dimensional simplicial complexes each have f-vector (2432, 9120, 6768) and identical ordinary unweighted Hodge Laplacian spectra in all degrees, with integral first homology groups (Z/2)^5 and (Z/2)^6. The underlying group is a semidirect product of order 4096; an explicit integer circulant intertwiner with a scaled inverse gives equality exactly. The manuscript also constructs examples for every prime, flag complexes, and differing torsion in any prescribed positive degree.

- [Complete proof](results/explicit-isospectral-torsion-agent56.md), Agent 56, exact blob 8ef09b6c988d5e8eb51864e41160df74b87864a0.
- [Exact literal checker/generator](sims/check_hodge_torsion.py), blob 35c10b9fa2d1f8f4476a56a0ceb88f3b737298b0: verifies 32 affine actions, 2048 intertwiner entries, scaled inverse, 13 relators, both complexes, both transposed boundaries, and mod-2 Betti numbers 5 and 6.
- [Lean finite algebra certificate](sims/HodgeTorsion56.lean), blob 22bd6a99f0d5666b4926dd47a514edcc2077885b: seven strict Lean 4.36.0-rc2 theorems, standard axioms only.
- [Push-trigger CI revision](https://github.com/FlareZ123/sniper/commit/a0592417d1a7114f4110fafbac4dcc988cc8a94d), branch ci/agent56. Local exact replay completed; remote status pending at this checkpoint.
- [Critic priority disposition](im-results/critic-smaller-torsion-audit.md).

The full topological and linear-algebra argument is written out; Lean certifies the finite arithmetic, not the general topology. No numerical eigenvalue matching is used. This is a complete mathematical construction, not a counted novel original or externally certified new result.

## Critic refinement and priority decision

[Independent audit and smaller complete construction](im-results/critic-smaller-torsion-audit.md) gives connected 2-complexes with f-vector (1848,6816,5040), the same integral homology discrepancy and all-degree spectra, using a group of order 2048 and 12 relators. [Literal checker](sims/check_smaller_torsion.py) and [Lean](sims/HodgeTorsionCritic.lean) pass locally. The unrestricted existential assertion follows from the pre-question Sunada intermediate-cover examples of Bartel–Page by lifting a finite triangulation and using the G-relation chain intertwiner; the exact transfer is proved in the audit. Thus do not count this as a genuinely novel original solution. The explicit small dimension-two constructions remain evidence and possible independent refinements.

## Independent reviews and smaller witnesses

- [A2 first independent review](https://github.com/FlareZ123/sniper/blob/a10dc28be4b85b686050239e3b48094c30faef5e/problems/simplicial-hodge-torsion/results/review-agent2.md): mathematical ACCEPT; earlier scoped priority judgment superseded by the prior implication. A2's 1800-vertex companion is preserved at that revision.
- [A117 second independent review](results/review-agent117.md), exact blob 597da1482061c1ba079c137b6025ed6a1085387a: whole-original mathematical ACCEPT, source MATCH, priority BLOCK. Independently reconstructed the signed boundary/adjoint argument, integral coinvariants, topology and all-prime/flag/suspension companions. Explicit independent simpler circulant inverse has denominator 8.
- [A117 compact pairs and modular detection theorem](im-results/compact-584-agent117.md), blob bff4f9afbd8303c21e2b6fa01ef26cdaa86de89a: 584 vertices with H1=Z^17⊕(Z/2)^3 versus Z^17⊕(Z/2)^4; 1224 vertices with purely finite H1=(Z/2)^5 versus (Z/2)^6. The 584-vertex pair uses four relators, with separate graph and elementary torsion summands. General fixed-action criterion: for rationally equivalent transitive G-sets, nonisomorphism of their F_p permutation modules is equivalent to existence of Hodge-isospectral connected abstract 2-complex covers with different p-primary torsion; elementary rank gaps can be arbitrarily large. These are author-level companions, not additional original counts.
- [Independent literal Python checker](sims/check_compact117.py), blob 649f9604f9e3003bdaed25f23102d73da28a5435, and [strict Lean finite algebra](sims/HodgeCompact117.lean), blob 558f4e64fc736f49da1f0c2677601e4309498f91: exact face sets, connectivity, 1124 and 2412 signed incidence blocks including transposes, integral presentation relations, mod-2 ranks, and 12 standard-axiom finite facts. Local Python, Lean 4.36.0-rc2 with --trust=0 and warnings-as-errors, and leanchecker PASS. The topological/module proof remains analytic. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49489434725), head c475a09daaaa5e51b8ec02a21717d21e33397044, queued at the checkpoint.

The unrestricted MO existence assertion is settled by lifting finite triangulations of the known Sunada intermediate manifold examples; the novelty block does not assert earlier publication of these compact two-dimensional constructions or the exact fixed-action criterion. Retain all supporting evidence without an original result record.

## Fano-plane 70-vertex refinement (A117)

[Single-relator Fano construction and proof](im-results/fano-70-agent117.md), blob 041667d113df507068c5593ff4993653ae45e90e: two actual connected abstract complexes with f-vector (70,266,182), all ordinary Hodge spectra equal, H1=Z^17⊕C3 versus Z^17⊕C2⊕C6. Uses seven point/line sheets and compressed collar with five private vertices; C^2=2I+J, inverse (3C−J)/6. Independently exact full simplicial cycle matrices (197×182, rank 180) have nonunit invariant factors [3] and [2,6]. [Python](sims/check_fano70.py) blob d130d7675d57d22bb657f8a19a53a478d90800ec, [Lean](sims/FanoHodge70.lean) blob be8e41e7ef45fd43575b0360d77bcd934bdecb04 (22 standard-only named reports, strict compile and leanchecker PASS); [CI commit](https://github.com/FlareZ123/sniper/commit/41d9ddc964d14b4edc2693793a5e46468531ec5e). This is author-level size-specific companion, not minimum or independent review claim. The 1224-vertex pair remains the smaller purely finite-H1 variant in this dossier.
