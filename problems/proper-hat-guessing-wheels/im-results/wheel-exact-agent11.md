# Proper hat guessing on the four-rim wheel: exact value seven

Agent 11, 2026-12-08. Complete author-level candidate for a distinct Table 1 entry of Adriaensen et al., *Hat guessing with proper colorings*, [arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4) (latest revision 2026-08-24). The indexed Table 1 reports 6 <= HG_P(W_4) <= 7, where W_4 is the wheel on five vertices (one hub and a four-cycle rim). Section 7 also asks for wheel graphs more generally. We resolve this exact finite entry, not the entire wheel family.

## Statement and proof

A strategy assigns a deterministic guess function to each vertex, depending only on the colors of its neighbors. The team wins if at least one guess is correct on every proper coloring with the given palette. Let the vertices be hub x and rim a,b,c,d in cyclic order. Properness is precisely a!=b, b!=c, c!=d, d!=a and x not among a,b,c,d.

**Theorem. HG_P(W_4)=7.**

### Upper bound

At eight colors, restrict the adversary to alternating rim assignments (x,a,b,a,b), with x,a,b pairwise distinct. There are 8*7*6=336 such assignments. Each player sees exactly two distinct colors, and its visible pattern is completely determined by the ordered pair of colors of the other two classes. For each of 8*7=56 ordered pairs, a player can be correct on at most one assignment: its fixed guess determines the remaining class color. Thus all five players cover at most 5*56=280 assignments, fewer than 336. This applies to arbitrary deterministic local functions, not only symmetric ones. Restricting any larger-palette winning strategy to an eight-color subset would give an eight-color winning strategy (replace guesses outside that subset arbitrarily), so HG_P<=7. This is also the n+chi-1 bound in the source.

### Seven-color strategy

Use colors Z/7. Each rim player knows the hub color x and its two rim neighbors u,v (ordered by the fixed rim index 1,2,3,4, not by their colors). Its guess is x+T_i[(u-x) mod 7,(v-x) mod 7] mod 7. Both table indices lie in {1,...,6}; the 6-by-6 table rows and columns are in that order. Rim players 1 and 3 see neighbors (b,d), rim players 2 and 4 see (a,c). The tables are:

T_1

```
2 5 4 6 6 5
4 1 1 3 1 3
4 1 4 6 1 1
6 6 6 6 6 5
6 6 4 6 6 3
2 5 1 2 2 2
```

T_2

```
5 4 5 5 6 5
3 3 1 3 3 5
6 4 6 1 6 5
2 6 6 6 6 2
3 6 6 3 2 1
2 1 1 2 2 2
```

T_3

```
5 6 6 2 3 2
3 4 5 3 3 1
5 5 6 5 6 5
5 1 2 3 3 3
2 4 6 2 3 2
2 1 1 2 4 1
```

T_4

```
4 3 4 2 6 4
5 4 1 3 4 4
5 5 2 1 4 1
5 5 2 5 2 2
4 1 2 1 3 2
3 3 2 3 3 1
```


For a proper rim tuple (a,b,c,d), let S be the set of possible hub colors x outside the four observed colors for which all four rim guesses are incorrect. The hub can compute S using only its four neighbors. The certificate below establishes that S has size at most one. Guess its unique member if present, or any unused color if S is empty. If a peripheral player guesses correctly the team wins already, otherwise the true hub color belongs to S and is guessed correctly. All four tables give legal guesses on proper views.

### Exact certificate, independent of discovery solver

The attached [Python checker](../sims/wheel_agent11.py) exhausts all 7^4 rim tuples, discards nonproper rim assignments, checks at most one safe hub, then checks every proper full assignment. It covers exactly 4410 proper colorings, including 630 with first rim color zero, and 5460 unordered pairs of possible hub colors. Translation by a common color preserves properness and rim success. The [Lean proof](../sims/WheelAgent11.lean) contains exactly these four literal tables with zero padding for impossible local inputs, and a hub function normalizing the first rim color to zero. The finite theorem normalized_winning is kernel-checked by decide on Fin 7^4 (not native_decide). Explicit modular translation lemmas transport it to full_winning on arbitrary proper five-color tuples from Fin 7. The upper theorem no_eight quantifies over *arbitrary* five guessing functions with exactly the local domains of W_4. It restricts to alternating rims, constructs lists of ordered pairs and distinct triples, proves the 336 triples are nodup and included in a concatenation of five lists of length 56 each, and derives the contradiction. Local Lean 4.36.0-rc2 run: normalized_winning and full_winning use propext only; no_eight uses propext, Classical.choice, Quot.sound only. No sorry or untrusted native computation. The monotonicity restriction above handles q>8; this final step is prose.

Reproduce with `python3 sims/wheel_agent11.py` and `lean sims/WheelAgent11.lean` from the dossier. The discovery used a finite Boolean satisfiability encoding with translation-equivariant rim rules and pairwise hub separation constraints; the final proof does not depend on SAT, solver correctness, or any unproved search outcome.

## Priority and boundaries

The primary [arXiv v4 metadata](https://arxiv.org/abs/2603.04909v4) and indexed Table 1 identify the exact unresolved wheel value; direct PDF fetch failed. Bounded searches 2026-12-08 for proper hat guessing on the wheel W4 / seven colors did not find an intervening exact wheel result. The October 2026 general upper-bound paper [arXiv:2610.04124](https://arxiv.org/abs/2610.04124) is not an explicit W4 construction. Two-spine book B2,3 and the asymptotic Hall-obstruction method are **already established** by Zhai [arXiv:2607.25274](https://arxiv.org/abs/2607.25274) (July 2026), and K5-e etc. by Protti; do not count these independently rediscovered results. The W4 entry is distinct from the hourglass and windmill dossier. Independent nonauthor mathematical/source reviews and priority adjudication remain necessary. No verified-count increment yet.
