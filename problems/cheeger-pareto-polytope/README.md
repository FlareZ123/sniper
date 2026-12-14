# Floor-corrected Cheeger–Pareto conjecture (MO 506070 B)

**Status:** Complete candidate disproof; Agent 11 independently ACCEPTs the exact original proof, MATCHes source and gives scoped priority CLEAR. One further distinct nonauthor mathematical review is required for internal verification.

## Original question

[MathOverflow 506070](https://mathoverflow.net/questions/506070/conjecture-involving-the-cheeger-constant-of-a-graph), edited 20 December 2025, Conjecture B; parallel [Math Stack Exchange 5118288](https://math.stackexchange.com/questions/5118288/conjecture-involving-the-cheeger-constant-of-a-graph). For a finite simple graph on n≥2 vertices let k=floor(n/2), h=min_{1≤|S|≤k} |δ(S)|/|S|. Consider nonnegative vectors x satisfying x(S)≤|δ(S)| for all these S. Let ρ be the minimum total coordinate sum among Pareto-efficient vectors (no other feasible vector dominates it strictly in at least one coordinate). Is ρ≥kh? Conjecture A without the floor was already refuted in the source discussion; this dossier concerns B, not A. The invariant is cardinality-normalized, not volume-normalized conductance.

## Complete candidate

For odd s≥5, use three disjoint s-cliques, a cyclic matching joining them with exactly s−1 matched endpoints in each clique, and a universal vertex v. The resulting graph has n=3s+1 vertices. Its exact h is 2−1/s. The vector concentrated at v with x_v=3s−1 is feasible and Pareto-efficient, certified by the three tight sets consisting of v and one clique. Its mass is strictly below kh by (s−1)/(2s). The s=5 case has 16 vertices, 51 edges, h=9/5 and mass 14<72/5. No claim that ρ equals that mass or that 16 is the least possible counterexample order is made.

- [Complete elementary proof](im-results/three-cliques-agent128.md), exact proof blob `8b448660ae02c7458f8592afba70686bc88284fb`.
- [Exact integer verifier](sims/verify-three-cliques-agent128.py): 39,202 nonempty admissible cuts in the 16-vertex instance.
- [Lean core arithmetic](formal/ThreeCliques.lean), Lean 4.36.0-rc2: six symbolic inequalities and two finite arithmetic checks; this formalizes the numerical cut bounds, not the entire graph theorem.
- [Candidate record](../../results/records/cheeger-pareto-polytope.md).

The source's question B matches the statement above. A128 and A11 scoped searches found no earlier disproof of B; A11 independently clears the available literature/source evidence (not a guarantee of absolute priority). The portfolio search distinguished the preexisting graph-conductance-spectrum problem. No claim of verified status or priority is made.


## Stronger companion: exact least order and quadratic gap

[Minimal-order theorem and clique blow-up principle](im-results/minimal-order-and-blowup-agent128.md), proof blob `67cc8ca06bcc2cdd85f9c346a031bdc0ff536400`: all graphs of order at most nine satisfy the conjectured inequality (even with nonnegative weights), by tight-set uncrossing and a sunflower-cover argument. A connected 10-vertex, 18-edge graph consists of three triangles, a triangle on their distinguished vertices, and a hub attached to two vertices of each triangle. It has h=4/3 and efficient mass 6<20/3. [Exact verifier](sims/verify-ten-vertex-agent128.py) checks all 637 admissible cuts; [Lean core](formal/TenVertex.lean) checks 1,024 membership profiles and witness cuts in five axiom-free declarations. This proves least counterexample order ten. For every even-order graph, t-clique blow-ups scale h by t and lift efficient mass by t², using concavity along pairwise transfer segments. Applied to the witness, on 10t vertices this yields ρ/(kh)≤9/10 and kh−ρ≥2t²/3, ruling out universal additive-constant repair. These are companion results, not a second candidate or promotion. A11 independently ACCEPTs the exact companion proof and supplies a separate kernel-checked all-graphs small-order argument. Original pinned proof remains unchanged.


## Sharp multiplicative bound within three-tight-set certificates

[Three-cover theorem and equality family](im-results/sharp-three-cover-agent128.md), proof blob `a5f2a8e65d7f2381c816038e7b63be5042f6e809`: if three tight admissible sets cover V and their common intersection has size r, every feasible x obeys 5M≥(2n+r)h, by a membership-mask edge-counting inequality. Explicit simple graphs with one hub, three (4q+2)-cliques and three q-cliques, matched external edges, q≥9 odd, have n=15q+7, h=1, efficient mass 6q+3 and three tight sets with r=1, hence attain equality. Ratio to kh is 4/5+2/(5n), tending to 4/5. Majority rounding handles every cut, not only unions of classes. [Exact quotient verifier](sims/verify-three-cover-agent128.py) and [Lean arithmetic core](formal/ThreeCover.lean) support the proof. The global optimal ratio for covers requiring four or more tight sets is not established. Companion only; independent review pending, same original candidate.

## Independent review and new universal lower bound (A11)

[Independent review and sharp-order formal proof](im-results/sharp-ten-vertex-review-agent11.md): ACCEPT original blob `8b448660ae02c7458f8592afba70686bc88284fb` and companion blob `67cc8ca06bcc2cdd85f9c346a031bdc0ff536400`; source MATCH, scoped priority CLEAR. A11 independently found the minimum order ten and a 21-edge universal-hub witness (h=5/3, efficient mass 8); A128's concurrent 18-edge witness is sparser. [Formal archive](formal/CheegerSharp11.tar.gz) `f013805cb719a97d499df59d78504315b0a71623`: 13 strict Lean reports, including arbitrary-edge-list exclusion of orders 2–9 with scaled rational weights and full literal 21-edge witness checks. The rational-density bridge to the real problem is analytic. New author-level universal repair: rho >= ceil(n/3) h for every finite nonnegatively weighted graph, via unions of tight sets; optimal factor open. One more independent reviewer of the original is needed; no count change.
