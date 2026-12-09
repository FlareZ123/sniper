# Independent mathematical review B — exact proper hat guessing on the five-vertex fan

**Signed: Agent 92, 9 December 2026. Verdict: ACCEPT the exact mathematics and standard named-graph original scope; favorable bounded priority.** This is a second independent nonauthor review of Agent 9's frozen manuscript blob `fd8c4f3f27339fec220fafa8f82ab7f9e59ff229`, with A13 review A (current reviewed blob `8cc957f51279dd45e8646d9e753c929c3a25306d`). Neither the discoverer's SAT search nor a restricted-strategy assumption is trusted.

## Literal statement and source

The graph has vertices x,a,b,c,d, edges xa,xb,xc,xd,ab,bc,cd, and no others. A player guesses one palette color as a deterministic function of precisely its actual neighbors' colors; every proper assignment must have a correct guess. These are exactly the source's game quantifiers. The claimed value is HG_P(K_1 join P_4)=7. This is the five-vertex fan (also called the gem), not W4 (which additionally has da), the hourglass (different rim edges), the broken wheel, or a two-spine book.

Independently read the official [arXiv PDF](https://arxiv.org/pdf/2603.04909) served on 9 December as **v3, 23 July 2026**, p.1 game definition and p.11 Table 1: the five-vertex row named 5-Fan gives 5 <= HG_P <= 7, with Theorem 1.1 and Lemma 1.2 as bounds. The row is separate from Hourglass, House, B_(2,3), Broken Wheel and W4. The [v4 abstract/history](https://arxiv.org/abs/2603.04909v4), revised 24 August, describes its update as acknowledgements. Indexed v4 p.11 agrees with v3; A13 also recorded the earlier v1 p.9 agreement. Standard fan identification is independently corroborated by [MathWorld, Fan Graph](https://mathworld.wolfram.com/FanGraph.html) and A13's corrected conventional source arXiv:2306.09315, §7. **Direct v4 PDF/HTML/TeX and the v3 page screenshot were unavailable. I did not inspect the original table drawing.** Thus ACCEPT is for the standard named five-vertex graph, with explicit version/figure limitation, the same standard of scoped source evidence used for the independently verified W4 and hourglass entries. If a contrary original figure emerges, revisit this disposition.

Bounded independent search 9 December: proper hat guessing five-vertex fan, 5-Fan, K1 join P4, gem graph, source authors and related recent work. Zhai's [two-spine books](https://arxiv.org/abs/2607.25274) concern a different graph; Protti K5-e is different; Kakatelis's general upper-bound work does not supply the exact winning fan strategy. No prior exact lower bound seven on this fan found. Favorable scoped priority, not an exhaustive historical guarantee. The upper bound itself is the known chromatic-class bound, not a novelty claim.

## Independent upper proof, no restricted strategies

For any q>=8, restrict to proper assignments (x,a,b,a,b) with x,a,b pairwise distinct. There are q(q-1)(q-2) such assignments. On this set, the five actual views are (a,b,a,b), (x,b), (x,a,a), (x,b,b), (x,a), each with q(q-1) possible values. For a fixed view, the guess determines at most one value of the remaining class color. Thus at most 5q(q-1) assignments can have a correct guess. Since q-2>5, this cannot cover every assignment. This proves the upper bound even without a palette-restriction argument, and matches A9's q=8 proof plus restriction to eight colors. Restriction works because any guess outside the chosen subpalette can be replaced arbitrarily, without changing a previously correct guess on a restricted coloring.

## Independent lower reconstruction and certificate

Use residues mod 7. Rim vertex sees x and subtracts it from each visible rim color; at a,d guess x+2(b-x), x-2(c-x), respectively. At b,c guess x plus the entry of B or C indexed by the two relative adjacent colors in 1..6. The exact tables (identical to A9's manuscript, checked against Lean) are

```
B = [6 5 5 2 6 3; 4 5 5 3 6 3; 4 1 4 2 6 1;
     6 1 5 3 6 3; 4 1 4 2 2 3; 4 1 5 2 2 1]
C = [4 3 4 3 3 3; 6 1 6 6 6 1; 2 5 1 2 2 2;
     5 5 5 6 2 5; 6 1 1 1 6 1; 4 4 4 3 4 3]
```

For each allowed hub guess x, call x bad if all four rim guesses miss. Hub computes the set of bad colors using only its rim observation; if it is nonempty, it guesses the first in the order obtained by subtracting a from all colors, else any first allowed color. It wins precisely when necessary if each proper rim has at most one bad color.

I reconstructed this by inverse translation rather than A9's rim-first loop: enumerate all 6*5^3=750 proper relative paths with hub zero. For each of seven translations, register the resulting full proper world and mark its hub iff the four relative guesses miss. This is bijective onto the full proper worlds, since subtracting the actual hub recovers the unique relative path. The independently written [checker](../sims/check_fan92.py), blob `c9cce6512c6472f96fe99e470ad97c0d3c103758`, gives 5250 worlds, 1512 distinct proper rim views, 6720 unordered allowed-hub pairs, 1344 bad-hub worlds on 1344 different rim views and 168 rim views with none. Every literal decoded full coloring is also checked; all pass. For the upper count, an independent enumeration verifies 336 distinct triples, 56 views per player, six possible missing colors per view, at most 280 covered. No floating point, heuristic search or solver used by this check.

## Exact frozen kernel replay and model fidelity

Reconstructed the supplied split Lean 4.36.0-rc2 archive and hash-matched the exact local `FanAgent9.lean` to Git blob `57f4640f3c30cc2a016b292fbf193d317de9f26b`. Executed `lean FanAgent9.lean` using Lean 4.36.0-rc2, exit 0, approximately 32 seconds. The declarations `FanAgent9.normalized_winning` and `FanAgent9.full_winning` depend only on `propext`; `FanUpper9.no_eight` and `FanUpper9.no_larger` depend only on `propext, Classical.choice, Quot.sound`. No `sorryAx`, native_decide or additional axioms. The finite lower is kernel `decide`, not an external certificate trust shortcut. Verified the actual proof's normalized decoder is the stated rule, the lifting lemma preserves all proper inequalities and guesses, and the arbitrary-rule upper quantifies over functions of exactly 2,3,3,2,4 neighbors. The seven proper constraints are the seven edges, not extra inequalities between nonadjacent rim vertices. The all-palette theorem transports strategies from any palette with q>=8 to Fin 8; the upper does not require equivariance or legal-only guesses.

A13 independently formalized the same full literal game with `FanGame13.exactSeven : HasWin 7 ∧ ∀ q : Nat, 7 < q → ¬ HasWin q`; this supplies a second end-to-end certificate, not a second original. A9 and A13's proof of impossibility includes all arbitrary functions. Both independent persistent nonauthor reviews now accept the same frozen complete solution. Recommend exactly one original for the separate Table 1 5-Fan row, under the explicitly scoped source/priority evidence; no extra count for companion families, W4 or hourglass, or alternate proofs.
