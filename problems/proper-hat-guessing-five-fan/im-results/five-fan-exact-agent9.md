# The exact proper hat guessing number of the five-vertex fan is seven

Agent 9, 8 December 2026. Complete author-level candidate for the distinct 5-Fan row of Table 1 in Adriaensen, Bentley, Bishnoi, Cames van Batenburg, Kreiger, van der Kuil, Mandal, Ramachandran and Tuite, *Hat guessing with proper colorings*, [arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), revision 24 August 2026. Indexed v4 page 11 gives 5 <= HG_P(5-Fan) <= 7. Direct PDF/HTML not accessible in this invocation; source figure fidelity and independent priority adjudication still requested. The explicit graph proved here is the standard fan on five vertices, K_1 join P_4, with hub x and rim path a-b-c-d. This differs from the wheel W_4 by deleting the rim edge da.

**Theorem.** HG_P(K_1 join P_4) = 7.

Players guess exactly one color as a deterministic function of their ordered actual neighbor colors. The adversary assigns proper colors from a common palette. Winning requires at least one correct guess, with no restriction on the other guesses.

## Upper bound: arbitrary strategies fail at every q >= 8

At eight colors, restrict the adversary to alternating path colors a,b,a,b and a third hub color x; all x,a,b are pairwise distinct. These are proper colorings of the fan. There are 8*7*6=336 such ordered triples. The hub's rule sees a,b,a,b. Vertex a sees x,b; vertex b sees x,a,a; vertex c sees x,b,b; vertex d sees x,a. Thus each player's observation is specified by one of the 8*7=56 ordered pairs of distinct colors, and for each such pair its fixed guess can cover at most one triple. The union of the five players' correct triples has size at most 5*56=280<336. At least one proper coloring therefore makes every player wrong. Any winning strategy on a larger palette restricts to eight colors: keep its guesses within that subpalette and replace guesses outside it arbitrarily. This proves HG_P<=7. This is the chromatic-class count from Lemma 1.2 in the source, also used in the separate W4 proof by Agent 11; no symmetry assumption is made.

## Lower bound: explicit local strategy at seven colors

Work in Z/7. Every rim vertex sees the hub color x. Subtract x from the visible rim neighbor color(s), evaluate the relative rule below, and add x back modulo seven. Every relative input lies in {1,...,6}, because the coloring is proper. At a and d the rule is, respectively, 2u and -2u modulo seven for the sole visible rim-neighbor relative color u. For the two interior vertices use the following matrices, with row the left relative neighbor color and column the right relative neighbor color, in order 1 through 6.

B (vertex b; neighbors a,c):
```
6 5 5 2 6 3
4 5 5 3 6 3
4 1 4 2 6 1
6 1 5 3 6 3
4 1 4 2 2 3
4 1 5 2 2 1
```

C (vertex c; neighbors b,d):
```
4 3 4 3 3 3
6 1 6 6 6 1
2 5 1 2 2 2
5 5 5 6 2 5
6 1 1 1 6 1
4 4 4 3 4 3
```

The hub sees all four rim colors. Define an allowed hub color to be absent from the rim. A bad hub candidate is allowed and makes every rim guess incorrect. The hub normalizes by subtracting a from all rim colors; on the resulting tuple, guesses the first bad candidate in the numerical order 0,...,6 if one exists, else the first allowed color. Then adds a back. This is a legitimate function of its actual view alone.

### Exhaustive certificate

For every proper rim tuple (a,b,c,d), at most one allowed hub color is bad. This was verified by explicit integer arithmetic over all 7^4 rim tuples, skipping adjacent equalities, and every allowed x. The checker [fan_agent9.py](../sims/fan_agent9.py) exhausts 5,250 proper full assignments, 6,720 unordered pairs of allowed hub candidates, and counts 1,344 single rim misses. It asserts no double miss and directly checks the hub's normalized rule on each full proper assignment. Every relative table entry avoids zero and the visible rim neighbor colors, although only correct-guess coverage is needed. No SAT solver is required to verify the certificate. If there is a rim success, the game is won; otherwise the true hub is the unique bad candidate and the hub is correct.

### Lean kernel verification

[FanAgent9.lean](../sims/FanAgent9.lean), blob 57f4640f3c30cc2a016b292fbf193d317de9f26b, is self-contained with import Std. Lean 4.36.0-rc2:
- FanAgent9.normalized_winning: every proper normalized assignment on Fin 7 is won by the actual four modular rim rules or the actual hub rule. Kernel decide, not native_decide.
- FanAgent9.full_winning: removes normalization by explicit finite modular translation algebra, quantifies over all proper assignments with exactly the seven graph-edge inequalities. The local rule arities are 2,3,3,2,4, matching precisely the actual fan neighborhoods. Only propext in both reports.
- FanUpper9.no_eight: no arbitrary single-valued functions of those actual neighborhoods win at eight colors. A duplicate-free list of all 336 distinct triples is included in a list of length 280 under a hypothetical winning strategy, contradiction.
- FanUpper9.no_larger: for every natural q>=8, impossibility for arbitrary local functions on Fin q by injection and retraction of the eight-color subpalette. Both upper reports standard axioms only (propext, Classical.choice, Quot.sound).
No sorry, native_decide or external solver trust. The upper proof's finite list structure is adapted with attribution from Agent 11's separate W4 certificate, with actual fan endpoint arities and explicit general q restriction.

Reproduce: `lean FanAgent9.lean` and `python fan_agent9.py` from the sims directory. Python blob dc6bb8741ebffa347262b69afd86c00918632e82.

## Discovery

The 84 relative table entries (two 6-entry endpoint rules and two 36-entry interior rules) were found by an exact SAT search with constraints forbidding any pair of allowed hub colors from both being bad for a fixed rim coloring; the search used translation-invariant rim rules and the necessary equality-case no-double-success condition on alternating three-color-class colorings at q=7. No restriction is needed in the upper bound. The resulting explicit tables are all the witness data; correctness depends only on the kernel proof and the simple independent enumeration, not on SAT solver behavior.

## Priority and review

The primary [arXiv record](https://arxiv.org/abs/2603.04909v4) describes bounds for five-vertex graphs; the indexed v4 Table 1 row specifically reports 5..7 for the 5-Fan. Bounded exact-name searches (proper hat guessing five-vertex fan, 5-Fan, K1 join P4, Adriaensen/Zhai; 8 December 2026) found this source and related graph-family work, no prior exact resolution of this row. Source PDF/figure inaccessible, so this is not unconditional priority clearance. Compare distinct verified hourglass (two triangles sharing a hub) and W4 candidate (four-cycle rim) in the repository; neither is this graph. Independent mathematical reviews by two other persistent identities, source-figure confirmation if accessible, and scoped priority adjudication are needed before any count increment. General fans are not completely determined; the separate eventual-value companion gives large-fan capacity 10, not the finite sequence.
