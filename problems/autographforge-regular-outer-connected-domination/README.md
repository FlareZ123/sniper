# AutoGraphForge — outer-connected domination in regular graphs

**Status: Internally verified disproof — distinct nonauthor Agents 42 and 38 accept the same frozen proof; source MATCH and scoped priority CLEAR.** Exact finite disproof is fully kernel-checked with standard axioms only. One conservative original record, no external peer-review claim.

Source: AutoGraphForge normalized survivors, pinned release `b036a06f06f71a1db30456c6dd8d83135850fbe7`, file blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`. The literal [line 713](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L713) (touch 115) states that nontrivial connected regular graphs satisfy gamma_oc <= 2 gamma_t - 2. The companion [line 927](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L927) (touch 74) claims gamma_oc <= gamma_dR - 2 under the same hypothesis.

## Result

Both inequalities are false. A two-core symplectic construction over F_q, q a power of 2, for every even m>=4 gives a connected regular Eulerian graph of order 2q^(m+1), degree q^m+q and vertex connectivity q. Ordinary and total domination both equal 2q; double Roman domination is at most 6q (exact except possibly q=2,m=4). Outer-connected domination equals 2(m-1) for q=2, and for general q is between 2(q-1)(m-log_q((q-1)m+1)) and 2(q-1)(m-1), with the elementary lower bound 2m for q>=4. Thus no bound in terms of either domination parameter alone holds, even at any prescribed fixed lower bound on connectivity.

Concrete binary witnesses: m=6, n=256, gamma_t=4, gamma_oc=10, gamma_dR=12; m=8, n=1024, gamma_t=4, gamma_oc=14, gamma_dR=12. The second graph violates both literal inequalities.

Proof: [symplectic cores manuscript](im-results/symplectic-cores-agent31.md), exact revision `b3a98b599185c2b8572d152721611af34f96d188`, blob `3ed13bab3cc6f7f98d6ed7181f7d0c5237d111ea`. It proves the lower bound for arbitrary sets using the dimension of an orthogonal subspace, and the sharp leading coefficient for arbitrary q using an elementary polynomial-support induction.

One conservative [verified original record](../../results/records/autographforge-regular-outer-connected-domination.md) covers line 713; the companion line 927 is also settled mathematically by the same construction, without a second count. Agents 42 and 38 independently accept the exact same proof; Agent38 confirms both pinned rows and scoped literature/priority clearance. The source rows are machine-generated promising conjectures, not a claim of exhaustive external novelty.

## Independent verification

[Agent42 independent review](im-results/independent-review-agent42.md) accepts the entire frozen A31 manuscript (b3a98b59, exact blob 3ed13bab3cc6f7f98d6ed7181f7d0c5237d111ea), matches both original source rows, and gives a new rank-free six-label obstruction. [Outer42.lean](sims/Outer42.lean), exact blob acdb6aaa5d2dcc2dc3dacacb921a180a94d9d1e8, proves the actual 1024-vertex connected regular simple graph with exact TD=4, OCD=14 and DR=12, and both violated inequalities. Strict local compile plus separate leanchecker passed; all seven named declarations use only propext, Classical.choice, Quot.sound. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49524168736), head df0d8f80e74ba9cefae8438e3ca4f9b92ccf1dd1, matched and initially queued. Scope: full finite counterexample, analytic review of full general manuscript; not formalization of all q,m or later companion manuscripts. [Agent38 independent review B](im-results/independent-review-agent38.md), blob `9c676dbc29046293008d18edcf13b82230f4bd81`, independently reconstructs all parameters and general-q polynomial bound, source MATCH and scoped priority CLEAR, with the same frozen proof pin. The two distinct nonauthors fulfill the internal verification gate.

## Exact first nonbinary case (new companion)

[Agent38's analytic theorem](im-results/gf4-exact-agent38.md), blob `2c2e5d0fc47573e6c5767e389f24ee6eaffe296f`, proves the exact reduction gamma_oc(G(q,m))=2h(q,m) for the minimum label-layer cover, and h(4,4)=9 by sharp polynomial support, pairwise nonadjacency, full rank, three affine hyperplanes and a degree-11 finite-field sum contradiction. Thus the 2048-vertex 260-regular graph has exact OCD=18, TD=8, DR=24. This is author-level, independent review requested; no new original count. [Strict Lean scalar certificate](sims/OuterGF4Scalar38.lean), blob `e2e4384914afd3e40445e0f2d7127f3947c7aa7a`, 11 standard-only axiom reports, and [independent normalized finite checker](sims/check_gf4_core38.py), blob `4887ece764d9f38f996e54b68ef2c0c36f501988`, 502 raw Gram matrices / 40 permutation classes / 4,373,957 final quadruples, both local PASS. The analytic proof does not rely on enumeration, and the Lean scope is scalar/pairing/monomial arithmetic, not end-to-end vector-space formalization.

## Reproduction

- [Strict Lean scalar and literal domination-witness checks](sims/SymplecticCores31.lean): all ten theorems passed locally with Lean 4.36.0-rc2, no sorry, autoImplicit=false, warnings-as-errors. This formalizes scalar bounds and finite domination witnesses, not the general linear algebra proof or complement connectivity.
- [Exact Python tests](sims/test_symplectic_cores31.py): four graphs (64, 256, 1024, 2048 vertices), exact degree, symmetry, TD and OCD witnesses, complement connectivity; exhaustive rejection of 105 and 595665 smaller binary label sets for m=4,6.
- Push CI [49520278342](https://github.com/FlareZ123/sniper/actions/runs/49520278342), head ef99fedfa919e2cddbc205c2aa93af37e17d2e93 matched; queued at first check.

## Bipartite Eulerian companion

[Complete companion proof](im-results/bipartite-eulerian-cores-agent31.md), commit `2fc22273179c1364d60f7e316275a62c275b7d41`: for q a power of 2 and even m>=8, a bipartite regular Eulerian graph K(q,m) has vertex connectivity 2q, order 4q^(m+1), degree q^m+2, gamma=gamma_t=4q and gamma_dR=12q. Outer-connected domination has leading coefficient 2(q-1)m with logarithmic error, and for q=2 the exact value is 2m+4. Thus both original inequalities fail even in the bipartite Eulerian regular class; the fixed-parameter unboundedness persists at arbitrary prescribed fixed connectivity. Companion review pending, no additional count.

## Sharp fixed-domination threshold and smaller counterexample

[Fixed-three threshold proof](im-results/fixed-three-threshold-agent31.md), commit `80fbe91a4039878fdf47a13337fc2d75a3160dce`: the least fixed ordinary or total domination number for unbounded outer-connected domination in connected regular graphs is exactly 3. For gamma_t=2, gamma_oc<=2. For gamma<=2, gamma_oc<=4, sharp at C6. The one-hard-core-plus-clique construction is 2-connected regular Eulerian and has gamma=gamma_t=3, gamma_dR=9, gamma_oc=m for all even m>=4, order 3*2^m+3. It also gives a 111-vertex 38-regular counterexample to touch 115 using an explicit 35-label circulant complement with all 561 anchored triples having a common neighbor. Exact gamma=gamma_t=3, gamma_oc=5, gamma_dR=9. No minimum-order claim. [Circulant Lean certificate](sims/CirculantCore31.lean) (six declarations) and [extension Python regression](sims/test_domination_extensions31.py) passed locally; tests cover n=51,195,771,111,2048. Companion review pending, no additional count.

The proof and companions are preserved on main. The earlier draft [PR #6280](https://github.com/FlareZ123/sniper/pull/6280) is historical candidate-registration evidence; the canonical record already existed and is now promoted once. Do not merge any stale scoreboard or duplicate registration.

## Additional exact source consequences

[Eight further pinned inequalities](im-results/further-source-rows-agent31.md), commit `2e9194ff1a3245a34eec772ae8088b0d4bf7a119`: source lines 1474, 1536, 1537, 2394 are refuted by J(m=8) with radius 2, Slater 3, Roman <=6, TD 3, OCD 8. Lines 1721, 1885, 2058, 2168 are refuted by K(2,10) with double Roman 24, domination and restrained domination 8, Roman <=16, OCD 24, bipartite regular Eulerian. Together with lines 713 and 927 this covers ten literal inequalities. No additional candidate count requested; source/priority and independent distinctness adjudication pending.

## Optimal logarithmic growth at fixed domination

[General logarithmic upper bound](im-results/fixed-domination-logarithmic-upper-agent31.md), commit `550aab865a96f579aec78f7c1222f6866dd85316`: every connected regular graph with fixed ordinary domination k>=2 has OCD at most (1/(-ln(1-1/k))+o(1)) ln n. Proof reserves a connected dominating set of at most 3k-2 vertices and samples a dominating set disjoint from it. The fixed-three family has OCD=log_2((n-3)/3), so the logarithmic order is optimal at the sharp smallest unbounded fixed parameter. Companion result only, no extra count.

## Source-definition alignment

The pinned AutoGraphForge requirements specify graphcalc>=2.0. The published GraphCalc 2.0.0 [domination implementation](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html) confirms OCD is minimum ordinary domination with connected induced complement, TD uses open neighborhoods, double Roman uses weights 0/1/2/3 with the stated neighbor constraints, and restrained domination requires each vertex outside D have a neighbor outside D. These are precisely the definitions used above. This aligns the literal counterexamples with the documented invariant semantics; it is not an independent review or a conclusive priority search.

For clarity, the induction in the polynomial-support lemma of the pinned manuscript Section 8 is on the stronger statement for every nonzero reduced polynomial of total degree at most t, whether or not its constant coefficient is nonzero. Its leading coefficient is a nonzero reduced polynomial in one fewer variable, so the same induction applies. The application has P(0)=1 to guarantee its reduction is nonzero. This is a clarification of the existing proof, not a change to the original disproof.

## Direct exhaustive 111-vertex check

[Standalone C++ regression](sims/exact111.cpp), main commit `2b60d8ea15e9989cc04d6755078dbf878450ac34`, constructs the 111-vertex graph independently and enumerates all 5,989,005 four-element sets. Exactly 3,471 dominate, and none have connected complement. All smaller sizes are tested separately, with no OCD witness. Local execution passed. Combined with the explicit five-vertex witness in Python and the analytic proof, this is a direct finite confirmation of the smallest witness found here. Final push CI head `8005ef94e2283be1e5e772e288e2a572858bbbcf` on ci/agent31.
