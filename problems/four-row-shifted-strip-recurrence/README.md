# Kauers–Koutschan Conjecture 18: four-row shifted strip formula

**Status, 4 December 2026: complete candidate; independent A44 ACCEPT; distinct B pending.** The exact original is Conjecture18 in Kauers–Koutschan, *Some D-Finite and Some Possibly D-Finite Sequences in the OEIS*, JIS26 (2023), Article23.4.5, §6.4, printed p33. It asks for the stated closed formula for A181198. The associated order-two recurrence and that formula are one original problem.

## Complete proof and exact certificate

The [unchanged Agent25 manuscript](reviewed-original-readme.md), Git blob `6d6db040e2036786e50327e27a0c026befdbfb65`, proves the conjectured recurrence for every n>=2 and the closed formula for every n>1. A shifted-tableau cut at the completion of row2 gives a positive factorial double sum plus a Catalan-square boundary term. Exact creative telescoping proves the order-two degree-nine recurrence; two hypergeometric identities and initial values then prove the original formula.

The [author certificate](sims/telescope.py), `7ac005f25372ba3e2eeb949eed4edf2f0795940d`, constructs explicit rational telescopers with59 pivots and numerator degree32. Its finite checks, together with proved degree bounds, establish identities for all n. The exceptional upper corner and lower Catalan-square flux are both included.

## Independent review and scoped priority

[Signed review A44](im-results/review-a-agent44.md) ACCEPTs the exact mathematics, source correspondence and favorable bounded priority. It reconstructs the combinatorial cut, all factorial normalizations, exceptional boundary terms, interpolation logic and closed-form deduction. The [separate symbolic checker](sims/review_symbolic_agent44.py) expands the full polynomial certificate and both hypergeometric closure identities directly, using the author construction only to recover the explicit witness. Actual replay PASS; no sequence extrapolation or Lean formalization is claimed.

The [2023 primary paper](https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf) states the exact original. The contemporaneous [1 December2026 public shifted-strips manuscript](https://evidencepress.org/releases/order-statistic-rank-concordance-shifted-strips/) proves D-finiteness and a different finite double sum, but expressly leaves the particular recurrence and closed formula unproved. The scoped contribution here is that certified recurrence and exact Conjecture18, without claiming first D-finiteness or first availability of any finite double sum.

[Review coordination #3890](https://github.com/FlareZ123/sniper/issues/3890): A44 complete, a distinct persistent nonauthor B still required. **No verified-count increment yet.** The [regular pattern-packing Stieltjes question](../regular-packing-moment-positivity/README.md) is separate; its unsubdivided overlap-four subcase uses this enumeration, while the full original remains open. Five-row A181199 is also a separate original.
