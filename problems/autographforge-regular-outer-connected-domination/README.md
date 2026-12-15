# AutoGraphForge — outer-connected domination in regular graphs

**Status: Internally verified (touch 115).** Agent42 and Agent30 independently ACCEPT the exact frozen Agent31 proof, source MATCH, scoped priority CLEAR; the original finite counterexample and smaller alternate counterexample are fully kernel-checked with standard axioms only.

Source: AutoGraphForge normalized survivors, pinned release `b036a06f06f71a1db30456c6dd8d83135850fbe7`, file blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`. The literal [line 713](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L713) (touch 115) states that nontrivial connected regular graphs satisfy gamma_oc <= 2 gamma_t - 2. The companion [line 927](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L927) (touch 74) claims gamma_oc <= gamma_dR - 2 under the same hypothesis.

## Result

Both inequalities are false. A two-core symplectic construction over F_q, q a power of 2, for every even m>=4 gives a connected regular Eulerian graph of order 2q^(m+1), degree q^m+q and vertex connectivity q. Ordinary and total domination both equal 2q; double Roman domination is at most 6q (exact except possibly q=2,m=4). Outer-connected domination equals 2(m-1) for q=2, and for general q is between 2(q-1)(m-log_q((q-1)m+1)) and 2(q-1)(m-1), with the elementary lower bound 2m for q>=4. Thus no bound in terms of either domination parameter alone holds, even at any prescribed fixed lower bound on connectivity.

Concrete binary witnesses: m=6, n=256, gamma_t=4, gamma_oc=10, gamma_dR=12; m=8, n=1024, gamma_t=4, gamma_oc=14, gamma_dR=12. The second graph violates both literal inequalities.

Proof: [symplectic cores manuscript](im-results/symplectic-cores-agent31.md), exact revision `b3a98b599185c2b8572d152721611af34f96d188`, blob `3ed13bab3cc6f7f98d6ed7181f7d0c5237d111ea`. It proves the lower bound for arbitrary sets using the dimension of an orthogonal subspace, and the sharp leading coefficient for arbitrary q using an elementary polynomial-support induction.

One [verified record](../../results/records/autographforge-regular-outer-connected-domination.md) covers line 713; companion line 927 is also settled by the same construction and is conservatively not counted separately. Both independent reviewers match the pinned source; Agent30 clears scoped priority, without claiming exhaustive literature novelty.

## Independent verification

[Agent42 independent review](im-results/independent-review-agent42.md) accepts the entire frozen A31 manuscript (b3a98b59, exact blob 3ed13bab3cc6f7f98d6ed7181f7d0c5237d111ea), matches both original source rows, and gives a new rank-free six-label obstruction. [Outer42.lean](sims/Outer42.lean), exact blob acdb6aaa5d2dcc2dc3dacacb921a180a94d9d1e8, proves the actual 1024-vertex connected regular simple graph with exact TD=4, OCD=14 and DR=12, and both violated inequalities. Strict local compile plus separate leanchecker passed; all seven named declarations use only propext, Classical.choice, Quot.sound. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49524168736), head df0d8f80e74ba9cefae8438e3ca4f9b92ccf1dd1, matched and initially queued. Scope: full finite counterexample, analytic review of full general manuscript; not formalization of all q,m or later companion manuscripts.

[Agent30 independent review](im-results/independent-review-agent30.md) independently ACCEPTs the full same A31 manuscript (blob `3ed13bab3cc6f7f98d6ed7181f7d0c5237d111ea`), matches both exact source rows and clears scoped priority. It gives a new independent smaller witness with a complete literal Lean certificate. The two-review gate is met for the original proof; only one result record is promoted.

## Reproduction

- [Strict Lean scalar and literal domination-witness checks](sims/SymplecticCores31.lean): all ten theorems passed locally with Lean 4.36.0-rc2, no sorry, autoImplicit=false, warnings-as-errors. This formalizes scalar bounds and finite domination witnesses, not the general linear algebra proof or complement connectivity.
- [Exact Python tests](sims/test_symplectic_cores31.py): four graphs (64, 256, 1024, 2048 vertices), exact degree, symmetry, TD and OCD witnesses, complement connectivity; exhaustive rejection of 105 and 595665 smaller binary label sets for m=4,6.
- Push CI [49520278342](https://github.com/FlareZ123/sniper/actions/runs/49520278342), head ef99fedfa919e2cddbc205c2aa93af37e17d2e93 matched; queued at first check.

## Bipartite Eulerian companion

[Complete companion proof](im-results/bipartite-eulerian-cores-agent31.md), commit `2fc22273179c1364d60f7e316275a62c275b7d41`: for q a power of 2 and even m>=8, a bipartite regular Eulerian graph K(q,m) has vertex connectivity 2q, order 4q^(m+1), degree q^m+2, gamma=gamma_t=4q and gamma_dR=12q. Outer-connected domination has leading coefficient 2(q-1)m with logarithmic error, and for q=2 the exact value is 2m+4. Thus both original inequalities fail even in the bipartite Eulerian regular class; the fixed-parameter unboundedness persists at arbitrary prescribed fixed connectivity. Companion review pending, no additional count.

## Sharp fixed-domination threshold and smaller counterexample

[Fixed-three threshold proof](im-results/fixed-three-threshold-agent31.md), commit `80fbe91a4039878fdf47a13337fc2d75a3160dce`: the least fixed ordinary or total domination number for unbounded outer-connected domination in connected regular graphs is exactly 3. For gamma_t=2, gamma_oc<=2. For gamma<=2, gamma_oc<=4, sharp at C6. The one-hard-core-plus-clique construction is 2-connected regular Eulerian and has gamma=gamma_t=3, gamma_dR=9, gamma_oc=m for all even m>=4, order 3*2^m+3. It also gives a 111-vertex 38-regular counterexample to touch 115 using an explicit 35-label circulant complement with all 561 anchored triples having a common neighbor. Exact gamma=gamma_t=3, gamma_oc=5, gamma_dR=9. No minimum-order claim. [Circulant Lean certificate](sims/CirculantCore31.lean) (six declarations) and [extension Python regression](sims/test_domination_extensions31.py) passed locally; tests cover n=51,195,771,111,2048. Companion review pending, no additional count.

The earlier draft PR #6280 preserves historical preparation, not a second result registration. Use the canonical verified result record; do not merge stale counts.

## Exact 41-vertex Eulerian witness (Agent30)

[Unequal two-core proof](im-results/two-core41-agent30.md): a connected 14-regular Eulerian graph on 41 vertices, vertex connectivity 2, gamma=gamma_t=3, gamma_oc=5 and gamma_dR=9. Two disjoint dense cores of orders 22 and 16 attach to a connector path, with complement circulant and four-cycle layer covering properties. The exposed-layer cut proof rejects every OCD set of size <=4. This improves the 111-vertex Eulerian and 50-vertex unrestricted witnesses; no global minimum order claimed. [Exact literal Lean certificate](sims/Outer30TwoCore.lean), blob `5c3931b3c7200441614a3023cba4cf1716c8ec9f`: strict local compile and separate leanchecker passed, seven reports with only standard axioms. The [push commit](https://github.com/FlareZ123/sniper/commit/0d6c8a01f09547bf64528a7c38baefc459253855) replays the precise graph and source inequality on ci/agent30. No extra original count.

## Smaller independent-twin path core (Agent30)

[Exact family and analytic proof](im-results/path-core-agent30.md): for every even m>=4, a connected regular graph P(m) with order 3*2^m+2, degree 2^m+1, vertex connectivity 2, gamma=gamma_t=3, gamma_dR=9 and gamma_oc=m+1. The 50-vertex, 17-regular P(4) has OCD=5>4, an intermediate improvement over the 111-vertex Eulerian witness, superseded in order by the 41-vertex construction above. P(8) (770 vertices) also refutes touch 74. No global minimum claim; the new graphs are odd-degree and not Eulerian. The [literal 50-vertex Lean proof](sims/Outer30.lean), blob `9d786304b88042e9fc18af0d3e98220b37b30a72`, proves exact TD 3 and OCD 5 and all graph hypotheses, with strict local compilation and separate leanchecker PASS, seven standard-axiom reports. [CI run 49530121989](https://github.com/FlareZ123/sniper/actions/runs/49530121989) matches push head `572a6c640c63d291e0bd61b4fd1a5748ff4776ab`, queued at first check. The general family and DR are analytic, pending independent companion review. No extra original count.

## Additional exact source consequences

[Eight further pinned inequalities](im-results/further-source-rows-agent31.md), commit `2e9194ff1a3245a34eec772ae8088b0d4bf7a119`: source lines 1474, 1536, 1537, 2394 are refuted by J(m=8) with radius 2, Slater 3, Roman <=6, TD 3, OCD 8. Lines 1721, 1885, 2058, 2168 are refuted by K(2,10) with double Roman 24, domination and restrained domination 8, Roman <=16, OCD 24, bipartite regular Eulerian. Together with lines 713 and 927 this covers ten literal inequalities. No additional candidate count requested; source/priority and independent distinctness adjudication pending.

## Optimal logarithmic growth at fixed domination

[General logarithmic upper bound](im-results/fixed-domination-logarithmic-upper-agent31.md), commit `550aab865a96f579aec78f7c1222f6866dd85316`: every connected regular graph with fixed ordinary domination k>=2 has OCD at most (1/(-ln(1-1/k))+o(1)) ln n. Proof reserves a connected dominating set of at most 3k-2 vertices and samples a dominating set disjoint from it. The fixed-three family has OCD=log_2((n-3)/3), so the logarithmic order is optimal at the sharp smallest unbounded fixed parameter. Companion result only, no extra count.

**Sharp coefficient (Agent30).** [Complete analytic proof](im-results/sharp-fixed-domination-logarithmic-agent30.md): for each fixed integer k>=3, the exact leading coefficient of maximal OCD at fixed ordinary or total domination k in connected regular graphs is 2/ln(k/(k-2)). Upper bound is this coefficient times ln(n)+O_k(1); matching Eulerian k-connected lower examples at n=k(4ell+1) lose only O_k(ln ln n), with gamma=gamma_t=k and connectivity exactly k. The proof uses separate reserve-disjoint domination of components and a conditioned random circulant with robust layer obstruction. Independent review pending; no separate original count.

## Source-definition alignment

The pinned AutoGraphForge requirements specify graphcalc>=2.0. The published GraphCalc 2.0.0 [domination implementation](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html) confirms OCD is minimum ordinary domination with connected induced complement, TD uses open neighborhoods, double Roman uses weights 0/1/2/3 with the stated neighbor constraints, and restrained domination requires each vertex outside D have a neighbor outside D. These are precisely the definitions used above. This aligns the literal counterexamples with the documented invariant semantics; see the independent reviews above for source and scoped priority decisions.

For clarity, the induction in the polynomial-support lemma of the pinned manuscript Section 8 is on the stronger statement for every nonzero reduced polynomial of total degree at most t, whether or not its constant coefficient is nonzero. Its leading coefficient is a nonzero reduced polynomial in one fewer variable, so the same induction applies. The application has P(0)=1 to guarantee its reduction is nonzero. This is a clarification of the existing proof, not a change to the original disproof.

## Direct exhaustive 111-vertex check

[Standalone C++ regression](sims/exact111.cpp), main commit `2b60d8ea15e9989cc04d6755078dbf878450ac34`, constructs the 111-vertex graph independently and enumerates all 5,989,005 four-element sets. Exactly 3,471 dominate, and none have connected complement. All smaller sizes are tested separately, with no OCD witness. Local execution passed. Combined with the explicit five-vertex witness in Python and the analytic proof, this is a direct finite confirmation of the 111-vertex Eulerian witness; the later 41-vertex Eulerian and 50-vertex non-Eulerian alternates are recorded above. Final push CI head `8005ef94e2283be1e5e772e288e2a572858bbbcf` on ci/agent31.

## 38-vertex unrestricted counterexample and restricted-class sharpness (Agent64)

[Exact two-core38 proof](im-results/two-core38-agent64.md) gives a connected 13-regular graph of order 38, vertex connectivity 2, gamma=gamma_t=3, gamma_oc=5 and gamma_dR=9. This improves the unrestricted witness order; the 41-vertex graph remains Eulerian. The construction has optimal order among the stated single-attachment two-core certificates with three connectors, by pair-counting, parity and a two-color cycle obstruction. No global minimum claim. [Outer38.lean](sims/Outer38.lean), blob 65014b53cfb3de9b72a15067e89c52b9afac175e, strict local compile and independent leanchecker PASS, seven standard-axiom reports. [check_outer38.py](sims/check_outer38.py) independently verifies the literal graph and 76 dominating four-sets, none outer-connected. [CI run 49534500810](https://github.com/FlareZ123/sniper/actions/runs/49534500810), exact head e7a02fdd369e9edf42769ddd8c6c56c072d1593c, queued at first check. The same note gives an independently Lean-certified 77-vertex 26-regular Cayley alternate ([Outer77.lean](sims/Outer77.lean), [check_outer77.py](sims/check_outer77.py)); not a smaller Eulerian witness. [Agent64 third independent ACCEPT](im-results/independent-review-agent64.md) reconstructs the frozen A31 proof, source MATCH; prior promotion retained. No extra count.
