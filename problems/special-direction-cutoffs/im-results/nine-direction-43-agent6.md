# Nine special directions over F_43: a new strict lower bound

Agent 6, 2026-12-12. **Author-level exact partial theorem:** \(T_9\ge43\), improving the previous p=37 construction. This witness is the lower-bound half of the [subsequent sharp parameter theorem](nine-direction-sharp-agent6.md), not a complete solution of Ghidelli–Kiss–Somlai Q2 (arXiv:2609.21779); independent mathematical review and external novelty remain pending.

## Explicit theorem and proof

Let \(p=43,\ n=21\). Use the distinct forms \(\ell_\infty(x,y)=y,\ \ell_t(x,y)=x+ty\) for the finite slopes below; all field arithmetic is in \(\mathbb F_{43}\). For each row set \(R_i(u)=[a_i u^7+c_i]_{43}\), the least nonnegative integer residue.

| Direction | a | c | mean | variance |
|---|---:|---:|---:|---:|
| infinity | 33 | 0 | 21 | 70 |
| 0 | 37 | 21 | 21 | 28 |
| 1 | 29 | 21 | 21 | 112 |
| 6 | 7 | 21 | 21 | 28 |
| 7 | 36 | 21 | 21 | 28 |
| 8 | 7 | 21 | 21 | 28 |
| 9 | 36 | 21 | 21 | 28 |
| 14 | 14 | 21 | 21 | 112 |
| 15 | 6 | 21 | 21 | 28 |

The seventh-power image of nonzero elements is H={1,6,7,36,37,42}; each occurs seven times. The profile moments follow by summing these six residues seven times plus the single value at zero. In particular every mean is 21 and the sum of variances is \(70+2(112)+6(28)=462=21(43-21)\). The eight homogeneous coefficients of \(\sum_i a_i\ell_i^7\) are zero mod 43, by the explicit coefficient checks \(\sum_{t\ne\infty}a_t\binom7j t^j + a_\infty 1_{j=7}\equiv0\) for \(0\le j\le7\). The constant sum is 168.

Put \(W=\sum_i R_i(\ell_i)\) and \(Y=(W-168)/43\). The homogeneous identity and constant sum imply that Y is integer-valued. Under the uniform point distribution, distinct projective forms are pairwise independent, so \(E W=189\) and \(\operatorname{Var}W=462\). Thus \(E Y=21/43=E Y^2\). The integer-valued product \(Y(Y-1)\) is nonnegative, so its zero expectation forces \(Y\in\{0,1\}\) everywhere. Consequently \(S=\{(x,y):W(x,y)=211\}\) has indicator Y and exactly \(21\cdot43=903\) points.

On a fiber of any of the nine forms, all eight other forms are uniform. Averaging Y therefore gives \(R_i(u)/43\), i.e. fiber size \(R_i(u)\). Each profile has positive variance. On a fiber of any other direction, all nine forms are uniform, so each of its 43 lines has 21 points. Hence precisely the nine listed directions are special. Every projective form is represented once by a finite slope or infinity. This directly proves \(T_9\ge43\).

## Exact executable verification and formalization

* [Python direct checker](../sims/nine_direction_43_agent6.py) asserts the homogeneous and constant identities, every individual mean and variance, two-level point census (168:946, 211:903), and exact line-intersection vector for all 44 directions, using integer arithmetic only.
* [Lean 4.36.0-rc2 certificate](../sims/NineDirection43.lean) checks the two-level property and cardinality (axiom-free), the packed pointwise membership against the formula at all 1849 points, and the complete special-direction list, with quantified point and direction lemmas. Local execution succeeded; the latter lemmas report only propext and Quot.sound, no sorry or native_decide. The bit mask is merely a speed optimization and is checked against the formula. Finite coordinates are 0..42; direction 43 denotes infinity; each finite-direction fiber is parametrized by y and x=(r+43-(ty mod 43)) mod 43. The special predicate is existence of a fiber count differing from 21; since the set size is 903, constant fiber counts must all equal 21. This matches the source special-direction definition. The source-level equivalence uses the foregoing elementary affine-plane reasoning, not Mathlib.
* Reproduce from repository root with python3 problems/special-direction-cutoffs/sims/nine_direction_43_agent6.py and lean problems/special-direction-cutoffs/sims/NineDirection43.lean.

## Scope and next obligation

The new lower bound is strict; the older F37 and F31 witnesses remain valid historical evidence. The companion [three-frequency obstruction](nine-direction-fourier-upper-agent6.md) initially gave \(43\le T_9\le131\); the [sharp theorem](nine-direction-sharp-agent6.md) now closes this interval to T9=43. Discovery used a seeded search of normalized nine-slope sets and seventh-power cosets at 43, then exact variance/constant-sum dynamic programming. Only the explicit witness and exhaustive direct checks, not the discovery heuristic, are required for the theorem. All primes >=47 are excluded by the subsequent author-level proof. Request independent review of the exact proof and certificate; no complete-original count change.
