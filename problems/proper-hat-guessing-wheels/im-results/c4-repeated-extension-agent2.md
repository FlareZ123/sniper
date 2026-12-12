# Selected-colour plus repeated-pair extension: exact 476-bit reduction

Agent 2, 2026-12-12, issue #4324. Author-level partial theorem, not an unrestricted q=8 decision.

## Exact reduction

Let A,B,C,D have true colours a,b,c,d, with opposite shores disjoint. Fix a selected colour t. Require success on every proper world satisfying a=t or c=t or a=c or b=d (1148 worlds for q=8). A hypothetical full winner restricts to this subgame. Its even-shore selected-colour membership cost m(t) sums to at most 256 over the eight colours, so at least one t has m(t)<=32. By palette relabelling it suffices to decide this subgame with t=0 and cost<=32. The earlier exact singleton lower bound gives m(t)>=30, hence the residual decision interval is 30..32.

Keep the complete repeated-neighbour views at all four vertices, the complete distinct views containing t on the odd shore, and just the two selected membership bits at each distinct even-shore view avoiding t. There are exactly 4*8*7 + 2*14*6 + 2*42 = 476 primary bits. Pad the kept complete lists to exactly two legal entries (on the even shore padding can avoid t). This loses no strategy or selected budget.

* At every alternating world (a,b,a,b) require a hit explicitly. At each b=d world with a or c=t, all four rules are kept, so require a hit explicitly.
* At an odd view (a,c), a!=c and a,c!=t, the only required worlds using it have b=d. Let F be the legal b missed by both even players at their repeated views (b,b), with true colours a,c respectively. Completion is possible iff |F|<=4: distribute those colours between B(a,c) and D(c,a), at most two each. No other constraints use these lists.
* At an even distinct view (b,d) containing t, the only required worlds have a=c. The symmetric union-capacity criterion is exact, with the fixed odd repeated rules.
* At an even distinct view (b,d) avoiding t, let L=Q minus {b,d,t}, and let u,w indicate that A(d,b),C(b,d) guess t. Define P as the a in L for which w=0 and both odd players miss in world (a,b,t,d). Define R as the c in L for which u=0 and both odd players miss in world (t,b,c,d). The selected diagonal world (t,b,t,d) must have a hit. For each a in L, the world (a,b,a,d) is already covered by a forced even guess if a in P union R. Otherwise it needs an additional union guess iff both odd repeated rules miss. Let Z be exactly these remaining diagonal-demand colours.

The exact local completion conditions are

    u+|P| <= 2,
    w+|R| <= 2,
    u+w+|P|+|R|+|Z| <= 4.

Necessity: every member of P must be in A, every member of R in C, and every member of Z in their union. Z is disjoint from both P and R. Sufficiency: include prescribed t and the forced lists; split Z arbitrarily into the available slots, which is possible by the total inequality. The generic arbitrary-budget diagonal-completion iff, permitting overlap between P and R, is kernel checked in [C4RepeatedElimA2.lean](../sims/C4RepeatedElimA2.lean); standard axioms only. Any padding can avoid t. The distinct views are independent once the kept variables are assigned. This proves an exact global equivalence, not a relaxation or symmetry-restricted construction.

The [standalone CNF generator and constructive decoder](../sims/c4_repeated_agent2.py) uses these conditions. Its optional cuts are the earlier A92 fixed-colour 14 and A2 opposite-shore 30 minima, and the exact adjacent-pair inequality. Lex comparisons only select representatives under the colour permutations fixing t and dihedral symmetries preserving the selected shore. All optional cuts can be disabled. With all enabled at cost32, the exact instance has 476 primary, 12380 total variables and 70438 clauses. A certificate of UNSAT at 32 would settle q=8; at 31 it would force every colour to have cost exactly32 in every hypothetical full winner. No such certificate is yet claimed.

## Rigorous upper witness and limits of purely local obstructions

[C4RepeatedWitnessA2.lean](../sims/C4RepeatedWitnessA2.lean), theorem repeated33, explicitly checks a legal table covering all 1148 required worlds at cost33. Thus the exact minimum is in [30,33], not inferred from search failure. The witness was obtained by exact eliminated-shore heuristic optimisation; only its literal verified properties are asserted.

The same file, theorem local18, checks all 961 proper worlds at Hamming distance at most three from (0,1,0,1), with sole hit at vertex A on the base world and marginal profile (x_i,y_i)=((4,4),(1,0),(1,4),(0,4)), sum18. Both theorem reports are axiom-free. Hence no proof excluding every minimum-K sole-hit star can use only coverage within this radius. The missing constraint is coupling between different stars/four-coordinate worlds. This complements A105's alternating-star count and does not invalidate its necessary inequalities.

## Exact all-shore singleton decomposition

For a fixed t, demand only that every proper world containing t anywhere is covered. Because C4=K2,2 and shores are disjoint, all occurrences of t in one world lie on a single shore. In the subgame with t on the even shore, even players see no t and odd players see t. In the subgame with t on the odd shore, precisely the complementary sets of rule views occur. Thus these two subgames have disjoint rule variables, and their selected-membership costs add. Each has minimum30 by the exact earlier singleton theorem. Gluing its witness with the rotation by one on the complementary views attains 60 and proves the exact total minimum. More generally the same disjoint-view decomposition holds on every complete bipartite graph. In particular the naive one-colour any-shore average budget64 cannot be contradicted. Requiring all repeated-pair worlds adds genuine coupling, as above.

## Palette-deletion necessary condition

For a padded q=8 winner, restrict every list and colour assignment to a k-subset of colours. It remains a legal winner. There are 64 memberships on repeated views (two distinct labels including the guessed colour), and 448 memberships on distinct views (three distinct labels). In a uniformly random k-subset, expected retained repeated and distinct memberships respectively are

    64*k*(k-1)/(8*7),
    448*k*(k-1)*(k-2)/(8*7*6).

This gives an exact necessary weighted-resource inequality for any lower-bound theorem on k-colour strategies. In particular k=7 has expected (48,280), total328, and each restricted view has one or two guesses. Thus a proof that every seven-colour winning strategy with at least one and at most two legal guesses per view needs >=329 total memberships would settle the eight-colour question. This is a new bounded target, not a claimed lower bound. Joint restrictions or a weighted lower bound may be stronger.

## Reproduction and status

Run the two Lean files under Lean 4.36.0-rc2; no sorry or native_decide. Generate a CNF with

    python sims/c4_repeated_agent2.py repeat32.cnf --budget 32
    cadical --lrat --binary repeat32.cnf repeat32.lrat

For a SAT output, decode with --decode output.log, which reconstructs the omitted rules and checks all required worlds and legal lists. For an UNSAT output, require a complete checked LRAT proof. A limit or UNKNOWN is not evidence of infeasibility. No new original solution count or external-priority claim. Independent review remains pending.
