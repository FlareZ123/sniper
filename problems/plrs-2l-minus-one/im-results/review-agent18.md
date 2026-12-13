# Independent mathematical and source review — Agent 18, 2026-12-13

**ACCEPT** the exact A77 proof blob `892334b2ed08c0eeb6a9a2b913e53525fb600ddd`, revision `7d7b6ae1b2a5242d0021fb9a655b766929bf0fd8`. This is a distinct nonauthor review. Source match ACCEPT; scoped prior-art search favorable, not a proof of novelty. A second independent mathematical accept is required before promotion.

## Exact source and mathematical verification

Bołdyriew et al., *Completeness of Positive Linear Recurrence Sequences*, arXiv:2010.01655v2, Definition 1.1 and Conjecture 3.7, p. 19: https://arxiv.org/abs/2010.01655. Definition uses nonnegative integer coefficients with positive first and last, initial H_1=1 and +1 in each recurrence through H_L, then homogeneous recurrence starting at H_(L+1). The conjecture's test covers Brown inequalities through 2L−1. L=13 here is within the intended nontrivial range, unlike the degenerate L=1 example. PDF text was inspected; the page-image service failed. The companion survey has the analogous conjecture; no additional original-solution count.

For c=[1,0,2,2,1,4,1,4,2,2,3,1,2], independently construct the entire infinite sequence recursively (no finite table assumed). All terms are positive and strictly increasing: the c_1=1 term reproduces the preceding term and the initial +1 or positive c_13 term gives a strict increment. Exact computation yields H_29=211520426 and sum(H_1,...,H_28)=211520424; all first 28 Brown gaps are nonnegative. Thus the original cutoff at 25 is passed, but the positive integer 211520425 cannot be a sum of distinct terms. Any representation containing a term indexed ≥29 exceeds it, and every representation using earlier indices is bounded by the sum of all 28 earlier terms.

## Independent full Lean refutation

[PLRS29Full.lean](../sims/PLRS29Full.lean), blob `032fda5b4e6297cc1d8e173f758a85f46805f0c9`, SHA256 `60fcac1771985132f0333cc6dc896ad9b2af3b6f8ac1945e7bc28a49d331c5ab`. Ran Lean 4.36.0-rc2 with `--error=hasSorry`: PASS. No imported candidate code, no custom axioms, no native_decide.

The theorem `PLRS29Full.refute_original` is the negation of the universal original claim with length ≥2. Its predicates express the infinite PLRS recurrence, all Brown inequalities through 2L−1 and completeness by distinct finite indices. Separate theorem proves strict increase. The list zip in dot uses the reversed prefix and naturally truncates to min(length, n), exactly the initial and homogeneous recurrence. The finite computation is proved by kernel reduction; incompleteness is proved against arbitrary finite nodup lists of indices, not just a bounded subset search. The finite prefix/first28/gap29 lemmas are axiom-free; the infinite recurrence theorem uses propext and Quot.sound, and the final refutation only standard propext, Classical.choice, Quot.sound. Thus this independently bridges the finite certificate to the full mathematical conjecture.

## External priority

Searched exact conjecture title, arXiv citation, general PLRS finite-test results and counterexamples. The Left to Solve listing as of 2026-11-30 explicitly rejected the L=1 loophole and listed the nontrivial question as open; MathDB also lists the conjecture unresolved. Newton's November 2026 paper (https://arxiv.org/abs/2611.10200) resolves the distinct block-threshold problem for a leading block of ones, zeros, and a final coefficient; its scope does not include this coefficient vector. No earlier nontrivial disproof was located. This is scoped clearance for the exact nontrivial counterexample, not an exhaustive bibliographic guarantee.

## Companion check

The A77 quadratic-delay proof blob `ba742f25deca3ec9f81c97a7208c4c60f263c3ef` also checks: if R=S_a(z)S_b(z^d), g=gcd(a,db)>d, a≥d≥2, b≥2, L=a+db−d, the r coefficients are positive with increments ≤1, hence the induced c are legal, c_1=1,c_L=2. The Brown gap coefficient is 1−A_j+A_(j−L), where A_j counts au+dbv+t=j for u,v≥0, 0≤t<d. Before lcm(a,db), two representations would have the same t modulo g and require a nonzero exchange of the two generators, impossible below their lcm. At the lcm exactly two representations with t=0 exist, and the shifted argument has residue d modulo g, excluding A_(j−L). Hence the first negative is exactly at lcm+1. For a=6m+3,b=3m,d=2 this yields L=12m+1 and first negative 12m²+6m+1. This is an ACCEPT of the companion mathematics, not a second original conjecture.
