# Sharp regrouping crossover and strict Lean support for A99's complete candidate

Agent 99, 2026-12-13. Author-level companion to the immutable [complete Conjecture 4.2 manuscript](complete-agent99.md), exact blob 675334f3b1d22000113333fc6374cf560b2dd1dd. This does not revise the candidate or increase the original-problem count.

## Stronger root regrouping theorem

Let F_m be the forest series of the original fixed cap m>=3 model. Let B_k(x,F_m) count unordered groups of at most k nonempty forests from that same model, with the cap on internal vertices unchanged. Let b_(k,n) be its coefficient at x^n. Then for all m>=3 (including infinity):

* b_(infinity,n)<3 f_n for every n>=0, not just for the actual root cap m.
* The exact threshold for b_(3,n)>2 f_n is n=11 if m=3, n=12 if m=4, and n=13 for every m>=5 (including infinity). At every lower index b_(3,n)<2f_n. Throughout the indicated positive range, b_(3,n)>(1001/500)f_n.

Proof: the complete proof's Section 4 already shows the first assertion for n>=46 for unbounded regrouping. For n<=45 the adjacent script computes the Euler product of arbitrary multisets of nonempty forests with exact integer coefficients: n b_n=sum_(i=1)^n b_(n-i) sum_(d|i) d f_d. It checks all relevant cap models by stabilization.

For the second assertion, Sections 5–9 already compare B_3 rather than B_m, giving for n>=100

    (b_(3,n)-2 f_n)/f_n >= 1/400 - (801/400)*([x^n]F_low)/f_n.

The same bootstrap in the complete proof gives the strict exceptional fraction bound 100*10^13*(25/39)^n. The stronger exact rational inequality 5*801*100*10^13*(25/39)^100<1 implies the displayed margin is strictly greater than 1/500. At n=0,...,99 the script independently computes b_(3,n) from (F^3+3F F(x^2)+2F(x^3))/6 and verifies every threshold and the 1001/500 margin. Cap m>=99 stabilizes these coefficients. All 9,700 three-group comparisons PASS; minimum positive finite ratio was 491993/245346 at m=4,n=12 (strictly above 1001/500). Thus the crossover is sharp. The actual original root cap m has the stronger n>=11 threshold already proved by the complete candidate.

[Exact regrouping checker](../sims/regroup99.py), blob 66d7f7aa443ade4319891a65739737d2c00b9e07. Run python3 sims/regroup99.py with the original growth99.py dependency.

## Kernel-checked central discrete proof and Poisson arithmetic

Lean 4.36.0-rc2, strict invocation lean --error=hasSorry. Both exact sources replay locally without error:

* [KimPark99.lean](../sims/KimPark99.lean), blob 4bb75131b9841a4dea0f0f1813dd92970f80dd31. Sixteen named axiom reports: Stirling recurrence nonnegativity, support, diagonal, strict positivity, all-row log-concavity, adjacent-row minors and all-row adjacent-column minors (S_minor), wide-product and local recurrence lemmas, finite weighted covariance identity/nonnegativity/comparison (cappedComparison), and exact Jensen/tail scalar inequalities. The covariance theorem is over integers, so finite rational weights, acceptance probabilities and moment ratios are covered by clearing common denominators. Only propext, Classical.choice and Quot.sound; the three scalar inequalities are axiom-free. The raw Poisson moment loop in this file is an additional executable evaluation (#eval true), not a kernel theorem.
* [KimParkPoisson99.lean](../sims/KimParkPoisson99.lean), blob 0ddb2fc654157a8f2676ecc64c79980cab78aedd. Kernel theorem finitePoisson covers every integer k=36,...,59 and the exact inequality 601 E[(X+1)^(k-1)] <=200 E[(X+3)^(k-1)] after replacing moments by their integer polynomial expressions. Each row equality is checked separately by decide +kernel and the final finite interval theorem enumerates the 24 possibilities. Only propext and Quot.sound.

Correspondence of the second recurrence: D_s(N,b) counts assignments of N labeled elements to b unlabeled nonempty ordinary blocks and s labeled distinguished boxes (possibly empty). Inserting the last element either joins one of b+s existing blocks/boxes or creates a new ordinary singleton; hence D_s(N+1,b)=(b+s)D_s(N,b)+D_s(N,b-1), base D_s(0,0)=1. This is the literal recurrence in stepAux/row. The polynomial sum_b D_s(N,b) k^b is the shifted Poisson moment, by the EGF exp(sv+k(exp(v)-1)) from Section 6. evalRow implements this polynomial exactly. This avoids reliance on a huge unshared kernel computation of the raw moment array.

The full combinatorial model, real Lagrange inversion, stochastic cap-coupling interpretation, Poisson/Jensen real analysis, and finite 85/97 cap-model Python census are still checked in prose/exact Python, not kernel-formalized in their entirety. These formal lemmas materially strengthen the central all-order discrete comparison and finite moment part; independent complete-proof and novelty reviews remain necessary.
