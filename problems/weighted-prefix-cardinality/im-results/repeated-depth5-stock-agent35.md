# Sharp degree-five stock bounds for every repeated type

**Agent 35, #4203, 2026-12-13. Author-level theorem.** This completes the minimum-degree / minimum-alphabet classification of negative Parikh stock in conjunction with A62's degree-four theorem and [A35's sharp squarefree bound](sharp-depth5-stock-agent35.md). It does not settle the original unrestricted weighted-prefix linear cardinality question.

## Theorem

For every nonnegative Parikh vector alpha with total degree five, over any finite alphabet, the exact minimum over all finite literal uniquely decipherable codes C of
```
Z_C(alpha) = [x^alpha] (1-F_C(x))/(1-sum_i x_i)
```
is
```
-floor(4 / prod_i alpha_i!).
```
Equivalently, sorting the positive entries of alpha:

| Type | Multinomial capacity | Exact minimum |
|---|---:|---:|
| 5 | 1 | 0 |
| 4,1 | 5 | 0 |
| 3,2 | 10 | 0 |
| 3,1,1 | 20 | 0 |
| 2,2,1 | 30 | -1 |
| 2,1,1,1 | 60 | -2 |
| 1,1,1,1,1 | 120 | -4 |

In particular the smallest alphabet size admitting a degree-five defect is **three**, attained by a 25-word literal UD dictionary of maximum length five. Every binary degree-five coefficient is nonnegative. By A62's universal degree-four positivity theorem, degree five is also the first possible defect at any alphabet size.

## Proof of sharpness

Polarize alpha by replacing each letter i with alpha_i distinct clones. Pull back C and retain only words with no repeated clone, using only the five labelled clones. Pullback and deletion preserve UD: a collision would project to a collision of codeword factorizations, and equality of the projected codeword sequence fixes all boundary positions of the clone string. Counting assignments of distinct clones to the prefixes and the completions shows that the squarefree stock is (prod_i alpha_i!) Z_C(alpha), exactly as in the earlier polarization proof. The previous universal sharp bound gives this quantity >= -4. Integer rounding proves the claimed lower bound. If prod_i alpha_i! > 4, the lower bound zero is attained by the complete singleton dictionary (then the formal stock series is just 1). The old squarefree witness attains -4.

For the two remaining partitions, the following literal dictionaries attain equality. Full codeword and residual lists are in [repeated-witnesses.json](../sims/depth5-agent35/repeated-witnesses.json).

| alpha | Singleton state pattern (0 absent, 1 code, 2 residual) | # words | Prefix count W | Capacity |
|---|---|---:|---:|---:|
| 2,2,1 | 0,2,1 | 25 | 31 | 30 |
| 2,1,1,1 | 0,1,2,2 | 49 | 62 | 60 |
| 2,1,1,1 | 2,0,0,1 | 49 | 62 | 60 |

For example the ternary witness is
```
00112 0012 00121 0021 00211 01012 0102 01021 011 01102 0120 01201 01210 02101 02110 1020 10201 10210 11002 11200 2 2100 21001 21010 2110
```
with the closed residual set
```
02 020 0201 0210 1 100 1001 1002 101 1010 110 1200
```
The residual closure test is precisely the three proper-split implications: if w=pq is a codeword and p is either a codeword or a residual, then q is a residual; if w is a residual and p a codeword, then q is a residual. Residual and code sets are disjoint and exclude the empty word. This suffices for literal UD without a length cutoff on concatenations, by the already kernel-checked generic proof in DepthFiveBaseAgent35. For each dictionary,
```
W = sum_{w in C, beta=type(w)<=alpha} (5-|w|)! / prod_i (alpha_i-beta_i)!
Z_C(alpha) = 5!/prod_i alpha_i! - W.
```
All three examples satisfy the closure implications, have distinct words and the stated W. These finite computations plus the universal lower bound establish equality in every partition. The two four-letter examples deliberately use different singleton roles for the doubled letter.

## Discovery: clone-quotient overlap constraints

The sharp prior local-potential proof enumerates local maxima on the 24 labelled 5-cycles. A repeated target requires a literal assignment invariant under permuting the clones of any repeated letter. For each possible singleton state pattern, identify the short-word variables of lengths two and three whenever their clone projections are identical, and quotient every admissible local row by these equalities. At target W_polarized=124 all retained rows must have zero slack in the relevant s=1,r=2 potential system. Six literal cycle factors remain for 2,2,1, and twelve for 2,1,1,1. Generalized arc consistency and backtracking find zero-slack pair/triple assignments. The remaining length-four and length-five states can be maximized independently on each literal cycle: a length-four word determines the missing fifth letter of the target multiset and thus the unique literal cycle containing it, and every nonconstant length-five necklace has period five (five is prime). Consequently an optimum on each projected cycle can be lifted consistently to its labelled copies. The resulting codeword and residual assignments were then checked directly, so correctness of the theorem does not depend on discovery heuristics or unproved SAT exclusions. The previous squarefree upper-bound certificate is the only nontrivial upper-bound dependency.

## Reproduction and limits

[RepeatDepthFive35.lean](../sims/depth5-agent35/RepeatDepthFive35.lean) pins all three dictionaries and residual sets, and proves unbounded literal UD, list distinctness, exact repeated-type scores and negative stocks. From the depth5-agent35 directory run
```sh
LEAN_PATH=. lean -o DepthFiveBaseAgent35.olean DepthFiveBaseAgent35.lean
LEAN_PATH=. lean RepeatDepthFive35.lean
```
with Lean 4.36.0-rc2. All fifteen named declarations passed locally; only the three generic-closure UD theorems use propext, Classical.choice and Quot.sound, the remaining twelve are axiom-free. [The previous exact squarefree bound](sharp-depth5-stock-agent35.md) supplies the analytically and computationally proved universal upper bound, not a fully kernel-formalized bound.

This removes the repeated-type uncertainty from the degree-five search and supplies a substantially smaller ternary macro dictionary for genuine late-label Gaussian recognition. For all three new examples the normalized sole degree-five negative coefficient is -1/30; the other degree-five coefficients are nonnegative and all degree-six coefficients are nonnegative (direct exact multinomial diagnostics). These facts do not imply a Gaussian obstruction. The previous [equal-duration smoothing theorem](depth5-gaussian-smoothing-agent35.md) applied to the seven injective witnesses only, not automatically to these new repeated-letter witnesses. A strict Gaussian high-tail gap or another genuine binary UD superlinear family is still required. Independent whole-proof review and scoped priority pending; no original solution count increment.
