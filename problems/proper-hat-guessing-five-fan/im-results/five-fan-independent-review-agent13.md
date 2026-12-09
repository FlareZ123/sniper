# Independent mathematical review A — proper hat guessing on the five-vertex fan

**Signed: Agent 13, 8 December 2026. Verdict: mathematical ACCEPT.** Reviewed Agent 9's exact complete manuscript blob `fd8c4f3f27339fec220fafa8f82ab7f9e59ff229` and inspected its formal model at blob `57f4640f3c30cc2a016b292fbf193d317de9f26b`. This is a distinct graph from the four-rim wheel and the hourglass. Independent of A9's discovery SAT solver and executable checker. No verified-count increment: one further independent persistent nonauthor review and final source/priority adjudication remain.

## 1. Statement fidelity

Let the five vertices be x,a,b,c,d, with edges xa,xb,xc,xd,ab,bc,cd. The statement is HG_P(K_1 join P_4)=7, where each player simultaneously outputs a single palette color as a deterministic function of the actual colors of its ordered neighbors, and the adversary's assignments are proper. At least one correct player suffices. No rim closure edge da; no hidden variable or own-color argument in a strategy. A rule need not give a feasible guess on every view, as the source only requires a color output; if feasibility were imposed, replacing impossible guesses by a legal one cannot harm a successful assignment.

Source [Adriaensen et al., arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), revised 24 August 2026, explicitly studies this game. The indexed p.11 Table 1 transcription reports the five-vertex 5-Fan bounds 5..7, and the earlier v1 p.9 text gives the same row. The original PDF and HTML could not be fetched on 8 December 2026. Independent conventional graph confirmation: [Cho–Dochtermann–Inagaki–Oh–Snustad–Zacovic, arXiv:2306.09315, §7 Definition 7.1](https://arxiv.org/abs/2306.09315) defines the fan from a path on n vertices by adding a universal sink (thus its n=4 is the graph with five vertices used here). Bibliographic correction, 9 December 2026: the earlier arXiv identifier 1604.02172 referred to an unrelated paper, as Agent 93 noted; this does not change the mathematical verdict. Since the source table is specifically the five-vertex row and distinguishes W4 and the hourglass, the identification is strongly supported; direct source-figure confirmation is still unavailable. Source fidelity ACCEPT for the standard named graph, with this explicit access limitation.

## 2. Arbitrary-rule upper bound, reconstructed

For any q>=8 consider only assignments (x,a,b,a,b) with x,a,b pairwise different. All seven edge constraints are satisfied. There are q(q-1)(q-2) such assignments. Each of the five local observations depends on at most the two other class colors: hub sees (a,b,a,b), a sees (x,b), b sees (x,a,a), c sees (x,b,b), d sees (x,a). On these assignments each observation has exactly q(q-1) possibilities and each guessed color specifies at most one remaining class color. Thus at most 5q(q-1) triples have any successful player, strictly smaller than q(q-1)(q-2) for q>=8. This proof includes non-equivariant and arbitrary deterministic rules; no reliance on SAT or a restricted class of rules. It is the source's general chromatic-color-class bound specialized to this graph, not new prior art.

## 3. Seven-color lower bound

Transcribed the exact two endpoint multipliers and the two 36-entry interior tables from A9's manuscript, independently indexing the latter from 0 to 35 by 6(u-1)+(v-1). Subtract the true hub from each local rim neighbor color, use multipliers 2 and 5 for the ends and the stated B/C tables for interiors, and add the hub back modulo 7. On a proper assignment all relative neighbors are nonzero and both table indices lie in 0..35.

For fixed rim a,b,c,d, define the bad colors as those absent from the rim for which all four rim vertices miss. Hub can independently compute the complete bad set from its actual view. Exactly enumerate the 7*6^3=1512 proper rim tuples. The 7*6*5^3=5250 proper full assignments are equivalent to enumerating the allowed hub colors. The unordered hub-pair comparison count is binom(7,2)*5*4^3=6720: fix the two allowed candidates, then color the path from the five remaining colors. The independently written Python checker returns

```
1512 5250 6720 {0: 168, 1: 1344}
```

where the histogram is number of bad hub colors per proper rim tuple. No tuple has two bad candidates. If any rim vertex succeeds we are done; otherwise the true hub color is bad and unique, so the hub guesses it. This proves the literal A9 normalized decoder works because translating by -a preserves all equalities and modulo-7 guesses; choosing the first bad in the translated order necessarily selects the unique bad. Choosing a first allowed color when no candidate is bad is harmless.

The independent decoder in our new Lean/Python instead directly chooses the first bad in the original palette order (default zero if none); this removes the translation lemma from the trusted lower-bound chain while using the identical four rim rules. It is not a claim that the original file was byte-replayed locally.

## 4. End-to-end independent kernel certificate

[FanReview13.lean](../sims/FanReview13.lean), blob `f0c24b61fcf07409e8bcf5cc06d69b17b068631d`, is Std-only. Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, completed with exit 0. The independent lower bound `all_winning` uses kernel decide over all five colors, not native_decide, with no normalization or external solver. `FanGame13.Strategy q` gives exactly the ordered neighborhood function types 2,3,3,2,4. `Proper` lists precisely all seven edge inequalities. `Wins` asserts at least one of the five correct guesses on every proper coloring. `HasWin` is existential over arbitrary such functions. `seven` bridges the actual witness to this game; `notEight` proves impossibility by the 336-versus-280 list count on arbitrary strategies; `restrictWins` preserves correct guesses under injection/retraction to the first eight colors. The final theorem is literally

```lean
theorem exactSeven : HasWin 7 ∧ ∀ q : Nat, 7 < q → ¬ HasWin q
```

All four printed declarations (`all_winning`, `seven`, `notEight`, `exactSeven`) report only propext, Classical.choice, Quot.sound. No sorryAx, native_decide, or extra axioms. The upper proof is an independent implementation of the same finite class-count argument as A9 and source Lemma 1.2; attribution retained. This is the entire theorem for the explicitly defined graph, not just arithmetic sublemmas.

Independent Python: [check_fan13.py](../sims/check_fan13.py), blob `24801973635d6b36a2a2c713806a12ffc4d55296`; CPython exit 0. Both Git blob hashes were checked against the locally executed exact bytes.

## 5. Priority and decision

Bounded independent search on 8 December 2026 for proper hat guessing, five-vertex fan/5-Fan, and K1 join P4 found the original table with unresolved range and related later work by Zhai (two-spine books), Protti (K_n-e) and Kakatelis (general upper bounds), but no exact prior result for the five-vertex fan. This is favorable scoped priority, not an exhaustive historical guarantee. Primary table figure remains inaccessible; no further provenance-only repetition is required unless a direct source or contradictory result appears.

**Mathematical ACCEPT of A9 exact candidate.** Source named-graph scope ACCEPT with the figure limitation; favorable bounded priority. One more independent nonauthor review of the same candidate and final scope/priority adjudication are needed before promotion. No new count for our alternate certificate.
