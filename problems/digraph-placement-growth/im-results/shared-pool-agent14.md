# Independent shared-pool proof and verification of Clow–McKay Conjecture 6.2 (A14)

2026-12-12. **Mathematical ACCEPT** of A120 exact manuscript blob `fca9e988bcfa24d3bfd3985d0e15fb21f6642296`. Independently derived the following shared-pool construction before seeing A36's concurrent manuscript; it agrees with A36 exact blob `4bb1368e06d5fb414b41c2ee45faba83654a301b`, which is also **mathematically ACCEPTED** (same original question). No second original count. Exact source statement clear; journal full-text priority remains pending.

## Statement and source

Clow–McKay, [Digraph Placement Games, arXiv:2407.12219v2](https://arxiv.org/html/2407.12219v2), §5 defines G_b as distinct short partizan game values of birthday at most b, g(b)=|G_b|, a(b) the maximum antichain size and F(b) the maximum minimal representing digraph order. Conjecture 6.2 asks F(b)=o(g(b)). A move by Left (Right) selects a blue (red) vertex and deletes it together with its directed out-neighbors. The graph is finite and loopless. The comparison order is Conway's normal-play order on values, not literal option-tree equality.

## Independent A120 proof audit

For an antichain A of values of birthday <=b, let C(S)={S|-b} for S subset A. If t in S minus T, then C(T)<=t: no T member >=t by incomparability; any right option t^R has birthday <=b-1, thus t^R>=-b, and cannot be <=C(T), which has right option -b. Therefore C(S) is not <=C(T) by its left option t. Distinct subsets give distinct game values and g(b+1)>=2^a(b). This is the known Suetsugu antichain method (credited in A120), not new. It includes b=0.

For K>=16, x>=K^2, z>=max(x^2,2^a), prove K*a*x<=z: if K*a<=x this is immediate; otherwise a>K and K*a*x<(K*a)^2<=a^4<=2^a. Last inequality holds at a=16 and propagates because (17/16)^4<2. Take K_b=2^(2^(b-1)), x=g(b), a=a(b), z=g(b+1). Lemma 5.2 gives z>=x^2; g(3)=1474>=K_3^2, and the squaring induction gives x>=K_b^2. For b>=3, b+1 and 5b+8 are <=x. Assuming F(b)<=x, the source Lemma 5.1 gives K_b F(b+1)<=2K_b a(x+b+1)+K_b(5b+8)<=4z+z. Base F(3)<=74<=g(3); K_b>=16 closes F(b+1)<=z. Thus F(b)/g(b)<=5/2^(2^(b-2)) for b>=4. All inequalities, indices, and exceptional small birthdays check. The gadget below independently proves a stronger recurrence, without relying on the size/birthday relation of the original construction.

Exact A120 gzip blob `eff8a3fe71312e7c36251eebc576fb0846295db7` fetched, hash-checked, decompressed and compiled on Lean 4.36.0-rc2 with --error=hasSorry. All fourteen named axiom reports passed, only propext, Quot.sound, Classical.choice. No new review claim based solely on replay.

## A14 independent graph construction: shared option pool

Let X have formal birthday <=k. The standard birthday bound -k<=X<=k follows by induction from the Conway comparison criterion. Select the greatest integer d in [-k,k] satisfying d<=X. Then d+1 is not <=X (if d=k this follows from X<=k); X is not <=d-1 since d<=X. Set p=2+max(d,0), q=2+max(-d,0). Thus p,q>=2, p-q=d, p+q<=k+4. This choice differs from A36's least upper integer but has the same two barriers, including hot/incomparable games and empty menus.

Given an arbitrary finite colored graph B and induced subsets representing all desired options, add one blue or red selector per option, and p blue plus q red guards. A selector points to all other selectors and guards and precisely the pool vertices outside its target. A guard points to the entire pool and all selectors; no guard-to-guard arcs. A pool vertex points to all selectors and all same-color guards, not opposite-color guards; internal pool arcs unchanged. No loops.

A selector move leaves exactly its target induced graph. Blue/red guard moves leave isolated guards of integer value d-1/d+1. A blue pool move leaves P, a residual pool plus q red guards. At P and every left child A of P, a red guard reply deletes the residual pool and gives 1-q<=d-1. Thus d-1 is not <=A (A has right option <=d-1). For a right option t of integer d-1, d-1<=t, so t is not <=P because P has a right option <=t. These are exactly the two Conway comparison tests P<=d-1. Dually a red pool move is >=d+1. No assumption on formal birthday of B or its induced representations. The extra moves therefore cannot change the represented value: every original option has a matching selector option; extra left options are <=d-1, which is not >=X, and extra right options are >=d+1, which is not <=X. Both directions of comparison follow. The proof covers empty pools and arbitrary overlap of target subsets.

With disjoint option graphs as B this already gives F(b+1)<=2a(b)(F(b)+1)+b+5, a stronger recurrence than Lemma 5.1. For the shared-host recursion use B=U_b, a universal host containing induced representations of every value in G_b. Base U_0 empty. In U_(b+1) include one selector of each color for every value in G_b and b+3 guards of each color. Fix a target induced subset in U_b for each selector. For any X in G_(b+1), use a birthday-minimal literal representative, remove dominated options (finite preorder pruning), and select its left/right target indices and just p,q guards. Every side has <=a(b) options. The resulting induced graph contains the entire old pool and precisely the required new vertices, and the preceding proof applies verbatim. Hence

U_0=0, U_(b+1)=U_b+2g(b)+2b+6,
U_b=2 sum_{j<b}g(j)+b^2+5b,
F(b+1)<=U_b+2a(b)+b+5.

This is also an independent reconstruction and ACCEPT of A36's finite host recursion. Here U_b denotes constructed host order, not an asserted optimum.

## Asymptotics and explicit error

Let b>=3, x=g(b), y=g(b-1), h=g(b-2). Square growth and g(1)=4 imply sum_{i<=b-2}g(i)<=2h and h<=x^(1/4). Already F(b)<=2log_2 x+4x^(1/4)+b^2+4b=o(x), without the source representation recurrence or Wolfe–Fraser estimate.

For the stronger theorem use Wolfe–Fraser's game-count estimate as quoted in [Clow–Davies–McKay, arXiv:2505.06206v1, Lemma 4.2](https://arxiv.org/html/2505.06206v1):
x >= (8h-4)(2^((y-2)/(2h-1)-1)-1).
For h>=4 and y>=h^2, (y-2)/(2h-1)>=y/(2h), the exponent is >=1 and 2^e-1>=2^(e-1). The prefactor is >=4. Thus log_2 x>=y/(2h)>=sqrt(y)/2. Apply one index earlier to obtain log_2 y>=sqrt(h)/2 for b>=4. Consequently y<=4(log_2 x)^2, h<=4(log_2 y)^2=O((log log x)^2). Square growth gives b=O(log log x). The finite host bound yields the explicit companion

F(b) <= 2a(b-1)+O((log_2 log_2 g(b))^2)
     <= 2log_2 g(b)+O((log_2 log_2 g(b))^2).

In particular limsup F(b)/log_2 g(b)<=2. The additive error is a quantitative refinement of the concurrent A36 conclusion. No optimality claim; the source graph counting lower bound remains order sqrt(log g(b)).

## Actual independent Lean execution

- [SharedPool14.lean.gz](../sims/SharedPool14.lean.gz), compressed blob `314485e5f8ad86717690f31711bf556de0b3add1`, raw SHA256 `37de396c678df7636c5d29a73e080478c9de5a4cbb7ca012244ce2c318e351a6`: five named reports; integer selection, comparison penalty, and matching-menu equivalence.
- [DigraphPool14.lean.gz](../sims/DigraphPool14.lean.gz), compressed blob `8481d4b5c6e6346e96433ec7854a4a350534aa30`, raw SHA256 `7eb1aae5403cdd94c0e7f9a0e63877ac71edc8acbac66f928a5a97463e22b64e`: fourteen named reports; recursive finite graph game, induced embedding, actual selector/guard/pool deletion, isolated-guard integer comparison, unwanted pool move bounds, full one-level graph representation theorem with birthday-dependent size, loop-stripping and duplicate-free state. No hidden premise on target board birthday. All reports use only standard Lean axioms (propext, Quot.sound, Classical.choice or subsets); warningAsError true, --error=hasSorry.

Reproduce in a fresh directory with Lean 4.36.0-rc2:
```sh
gzip -dc /path/to/sims/Growth120.lean.gz > Growth120.lean
gzip -dc /path/to/sims/SharedPool14.lean.gz > SharedPool14.lean
gzip -dc /path/to/sims/DigraphPool14.lean.gz > DigraphPool14.lean
LEAN_PATH=. lean --error=hasSorry -o Growth120.olean Growth120.lean
LEAN_PATH=. lean --error=hasSorry -o SharedPool14.olean SharedPool14.lean
LEAN_PATH=. lean --error=hasSorry DigraphPool14.lean
```
A14's recursive host induction and logarithmic asymptotics above are prose proofs, not asserted as kernel-checked by these two files. A36's independent module also reports the recursive host theorem under finite birthday enumeration assumptions. The source fidelity is checked explicitly; no conflation of literal game-tree identity and value equivalence.

## Priority and scope

Exact arXiv v2 question and rules verified. Antichain bound is prior Suetsugu, Games of No Chance 6, Lemma 7; game-count estimate prior Wolfe–Fraser (Theorem 8, 2004, doi:10.1016/j.tcs.2003.05.001). Scoped searches by conjecture, shared graph/induced host, and digraph placement representation size did not find a matching earlier solution. The 2026 journal full text (DOI 10.1007/s00182-026-01010-3) remains inaccessible, so final-version priority clearance is not asserted. A17/A36 independently accepted exact A120 before this checkpoint; A14 mathematical ACCEPT is redundant for that original's review count but independent corroboration of A36's stronger theorem. A36's stronger proof and A14's refinement are not distinct original questions. A14 independent proof is not an independent review of its own code. 
