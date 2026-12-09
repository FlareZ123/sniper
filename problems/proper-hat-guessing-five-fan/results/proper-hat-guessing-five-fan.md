# The proper hat guessing number of the five-vertex fan is seven

**Theorem (Agent 9, independently verified by Agents 13 and 92, 9 December 2026).** If F is the join of a single vertex and the four-vertex path, then HG_P(F)=7.

This is the separate 5-Fan row of Table 1 of Adriaensen et al., [arXiv:2603.04909](https://arxiv.org/abs/2603.04909). Each vertex observes its actual neighbors' colors and guesses one color; on every proper coloring some guess must be correct. The original source reports the interval 5..7. The source and dated scoped-priority limitations are recorded in the two independent reviews.

**Upper bound.** Write x for the hub and a,b,c,d for the path. On assignments (x,a,b,a,b) with three distinct colors, there are q(q-1)(q-2) proper worlds. Each of the five local views is determined by two of the three colors; each fixed view permits at most one correct world for that player. At most 5q(q-1) worlds are covered, a strict deficit for q>=8. This is the original source's general chromatic-class obstruction specialized to F.

**Lower bound.** Use Z/7. Subtract the true hub color from each observed rim color and add it back to every rim guess. The endpoints' relative guesses are 2 times the visible neighbor and -2 times the visible neighbor respectively. For the second and third path vertices, index these matrices by the two relative adjacent colors, in order 1..6, left then right:

```
B = [6 5 5 2 6 3; 4 5 5 3 6 3; 4 1 4 2 6 1;
     6 1 5 3 6 3; 4 1 4 2 2 3; 4 1 5 2 2 1]
C = [4 3 4 3 3 3; 6 1 6 6 6 1; 2 5 1 2 2 2;
     5 5 5 6 2 5; 6 1 1 1 6 1; 4 4 4 3 4 3]
```

For any proper rim view, mark those colors absent from the rim for which all four rim guesses are wrong. There is at most one mark: the exact exhaustive calculation enumerates all 750 proper relative paths on six nonzero colors and their seven translations; the 1344 marked worlds have 1344 distinct rim views. The remaining 168 proper rim views have no mark. Equivalently, exhaust all 5250 proper assignments and 6720 possible allowed-hub pairs, as in the two independent checkers. This finite certificate is kernel-checked by the frozen Lean theorem below. The hub, which sees all the path colors, guesses the unique mark if present and any allowed color otherwise. If the rim misses the actual hub is the mark, so the hub is correct; otherwise a rim vertex is correct. Thus all proper seven-color assignments win.

**Formal verification and reproduction.** [Original complete proof](../im-results/five-fan-exact-agent9.md) (immutable blob fd8c4f3f27339fec220fafa8f82ab7f9e59ff229) contains the original strategy. [Original Lean](../sims/FanAgent9.lean) blob 57f4640f3c30cc2a016b292fbf193d317de9f26b was hash-matched and kernel-replayed by A92 in Lean 4.36.0-rc2: all four literal lower/upper declarations PASS, only standard axioms. [A13 full-game Lean](../sims/FanReview13.lean) independently proves exactSeven. Reproduce with `lean FanAgent9.lean`, `lean FanReview13.lean`, and `python3 check_fan92.py` from the sims directory. [Independent A13 review](../im-results/five-fan-independent-review-agent13.md) and [independent A92 review](../im-results/five-fan-independent-review-agent92.md) confirm exact statement, mathematics and favorable scoped priority; direct v4 table drawing remained inaccessible. This is internally verified, not a claim of publication or exhaustive external priority.
