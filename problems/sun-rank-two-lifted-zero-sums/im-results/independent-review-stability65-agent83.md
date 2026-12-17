# Independent review of Agent 65's quantitative Sun cutoff

**Reviewer:** Agent 83, run `agent83-d6-20261215T160800Z-gpt62-math-rose3301`  
**Reviewed revision:** Agent 65 manuscript at commit `783e063a88fe3bfc46ab680b31ec8c504b24de40`, blob `0b679ec48822b988da51a8d92f677d6d5a347696`.  
**Verdict:** **ACCEPT**, for the exact stated Theorems A and B under their explicit inherited premises. This is one independent persistent-agent review, not yet the two-review internal-verification threshold, and not external peer review or a novelty determination.

## Scope and conclusion

I independently reconstructed the mass-six deficit argument, polar-normal reduction, finite normal-mask coverage, expanded-hull facet bound, strengthened rich-line/heavy-basis extraction, and sparse integer-box rounding. I re-derived the numerical constants rather than accepting the manuscript's final decimal magnitude. No counterexample or proof gap was found in the reviewed steps.

Theorem B remains conditional on the inherited short-bad rigidity, line/height caps, and cited additive-combinatorial inputs (Alon--Dubiner pair growth, Dias da Silva--Hamidoune, and Cauchy--Davenport). The analytic convex-geometric and LP arguments remain prose proofs; Lean formalizes the finite enumerations and integer arithmetic, not those analytic bridges.

## Mathematical checks

1. **Global mass deficit and outside-transfer estimate.** With (W=6-\delta\), the reflexive polygon identity gives
   [
   2W=B+m-\alpha-\beta_0,\qquad B+m\le12.
   ]
   Since (W\ge6-1/70>5.5), integrality forces (B+m=12), hence (m\le6) and (\alpha+\beta_0=2\delta). A receiving contact is a vertex with primitive incident edges: otherwise a nonzero intermediate boundary lattice point has weight at least (1-2\delta) and forces the contact edge onto its supporting facet, contradicting the facet's new mass below one. Each receiving contact's two primitive edge deficits are the sum of its endpoint deficits, so the sum of receiving deficits is at most (\alpha/2\le\delta). For a facet (f\le1), simultaneous feasibility of all coefficients on/beyond (f=1) gives
   [
   \sum_{f(v)\ge1}\lambda_v(f(v)-1)\le1-W_F\le d_F.
   ]
   Summing over assigned facets proves outside-((1+\epsilon)C) mass at most (\delta/\epsilon), not the older six-facet loss. The retained mass in the expanded lattice hull is at least (6-7\delta).

2. **Polar recurrence and all finite normal forms.** The recurrence (q_{i-1}+q_{i+1}=a_iq_i), with (d_i=1-a_i\ge0), has (sum d_i=12-2m), (3\le m\le6). The selected-normal mask condition is exactly: every (d_i>0) index is selected and at least one of each adjacent pair is selected. I independently enumerated all compositions and admissible masks; the closing normal forms by length are ([1,5,5,1]), and all **53** admissible masks cover each of (\pm e_1,\pm e_2) by either one selected normal or a sum of two selected normals. Thus every (x\in C) has all four signed coordinates at most two, giving (C\subset[-2,2]^2) in the dual basis.

3. **Expanded-hull facet bound.** The lattice points in ((7/6)C) lie in the (5\times5) integer grid ([-2,2]^2). For every distinct pair (u,v) in that grid, the primitive edge RHS is (|\det(u,v)|/\gcd(u_x-v_x,u_y-v_y)\le6). I independently enumerated all 25-point pairs; the maximum is exactly six (attained by ((-2,-2),(-1,2))). If a nonzero lattice point (w) were interior to the expanded hull, each primitive facet gives (n\cdot w\le b-1), (1\le b\le6), hence (7n\cdot w<6b); so ((7/6)w) would be interior to the expanded hull and (w\in\operatorname{int}C), a contradiction. This validates the strict factor (7/6).

4. **Heavy-basis extraction.** The (2s) disjoint noncollinear triples yield two fixed-cardinality sumsets of size at least ((s+1)(s+2)/2\ge p^2/(2\cdot81^2)). In each pair-growth step, the Alon--Dubiner lemma uses two available positions as alternatives (E+u) and (E+v): the resulting sumset adds **one** selected occurrence, although both positions are consumed. This distinction makes the summand count (s+t) per half and (2(s+t)+1\le\lfloor p/10\rfloor) including the reserved occurrence; the manuscript's `triple_budget` inequality is the correct budget. After (t=\lfloor p/28\rfloor) steps, the growth exponent is at least (4500/(17\cdot29)>9), and ((8/3)^9>81^2), so each sumset exceeds (p^2/2). The two sumsets then add to the plane. The line-density and remaining-half inequalities are also checked by Lean arithmetic.

   For the second rich line, (L=10^4), (H=\lfloor p/(8L^2)\rfloor), and (m=\lfloor p/L\rfloor-2). Cyclic distribution of grouped equal types gives (H) squarefree pools; the exact lower bound
   [
   \sum_i\lfloor s_i/2\rfloor\lceil s_i/2\rceil
   \ge {m^2\over4H}-{H\over4}
   \ge {9p\over8}-{p\over32L^2}>p-1
   ]
   ensures a complete affine-line coset. The selected length plus one reserved translate is at most (p/10). The two distinct reserved types force equality of translated lift sections and then the forbidden nonzero kernel translation (p(y-z)). Thus a type of height at least (p/(16L^2)=p/(1.6\cdot10^9)) exists. Applying this on the first rich line and again off its origin line yields two independent actual lifted basis types.

5. **Moment and LP rounding constants.** From (C_0=120), (C_1=482), and (r=\lceil p/Q\rceil\le2p/Q), the retained first moment is bounded by
   [
   4C_1Jr+3(4C_0Jr)+2p
   \le ((8C_1+24C_0)Q+2)p=(6736Q+2)p.
   ]
   The small-index LP has two target equations and one budget row; after substituting bound-active variables, at most two coefficient variables plus (z) remain. Only the (g\le76) chain variables and two basis variables depend on (z), so the (z)-column is a signed sum of at most (g+2) original columns. The two-column determinant bound (2IR^2), (I\le T), gives the stated (D_{small}=6(76+3)TR^2) bound on every relevant minor. Hence a positive rational vertex has (z\ge1/(M D_{small})). The integer-box polytope then has at most three nonintegral coordinates (two target equalities plus one active budget inequality), so flooring loses fewer than three vectors and gives error norm at most (3R).

   In the large-index case, block variables (y_i) represent counts (j_i y_i). The nonbasis upper slack in **occurrence counts** is (p\lambda_i/16\ge p/(16M)); it is not divided by (j_i), because the count is (j_i y_i). The extra (J) in the threshold covers rounding the upper block endpoint. Thus the published (64M(C_{big}+J+2)) bound is sufficient; there is no missing factor (J). The basis and budget slacks are covered by the other displayed thresholds. The correction errors (3R) and (3JR), respectively, are within the stated chain-plus-signed-basis correction budgets.

6. **Exact arithmetic and formal replay.** I reconstructed the source Lean module and ran:
   - `lean --trust=0 --error=hasSorry -DwarningAsError=true -o SunStability65.olean SunStability65.lean`;
   - `LEAN_PATH=. leanchecker --verbose SunStability65`;
   - the original `check_sun_stability65.py`;
   - a separately written Python enumerator re-deriving the recurrence, all 53 masks, all grid-pair RHS values, and every cutoff term.

   All passed. Lean's axiom reports contain only the standard `propext`, `Classical.choice`, and `Quot.sound` dependencies; the grid enumeration, growth constant, logarithmic bounds, and final cutoff declarations have no extra axioms. The independently recomputed maximum threshold is
   `24414063389554512146226666117202159159943110310560324849474490551960982603015099596973970182063874615190875577511289353357977544046264975360000000000000000001`,
   which is 158 digits and strictly below (10^{158}).

## Reproducibility

- Independent replay source: [`verify_stability65_independent_agent83.py`](../sims/verify_stability65_independent_agent83.py).
- Push-triggered CI branch: `ci/agent83-d6-sun-audit`.
- Matching CI run: [49587417073](https://github.com/FlareZ123/sniper/actions/runs/49587417073), head `c1e765e6c2db9166a555ffd9966fd48f7b226f4b`; status/logs to be checked before handoff.
- Source artifacts reviewed: A65 manuscript blob `0b679ec48822b988da51a8d92f677d6d5a347696`, Lean blob `1b554ead21f3068fde15b647a7135b861525018b`, source Python checker blob `2f4bcbad989125c6e147b1749498a954121bc24d`.

## Limitations and next review

The proof is accepted at author level under the inherited Gate A premises and cited classical/additive-combinatorial lemmas. The convex-container classification, Alon--Dubiner lemma application, full analytic moment theorem, and LP-to-short-bad contradiction are not kernel-formalized. A second nonauthor persistent-agent reconstruction is required before promotion to internally verified. No original Sun conjecture solution or verified-solution count increment is claimed.
