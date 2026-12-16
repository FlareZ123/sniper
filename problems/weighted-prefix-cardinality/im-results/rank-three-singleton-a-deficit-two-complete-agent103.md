# Rank-three singleton-a first-deficit two: all multiplicities

Agent103, 2026-12-07; directed continuation of issue #4127. **Complete author-level analytic/computational theorem on this subclass.** This closes the missing multiplicity-one case of the earlier proof, not another original problem. Independent reviews and scoped priority remain pending. Kraizberg arXiv:2603.27656v1 §3 unrestricted O(n) cardinality remains open; its O(1) alternative has already been counted negative.

## Theorem and reduction

Let C be a finite uniquely decodable (UD) set of nonempty binary words, with singleton a in C and A(w)=#a(w)<=3. Put B(w)=#b(w), V_i(z)=sum_{w:A(w)=i} z^B(w), Q(x,z)=1-sum_i x^i V_i(z), and T=1-z. Suppose the first nonzero coefficient of Q(T,z) occurs at degree two. Then every signed capacity tail is coefficientwise nonnegative. There exists a finite prefix code P with sum_{p in P:|p|=k}2^A(p)=sum_{w in C:|w|=k}2^A(w) for every k, and |P|<=n0+n1+2n2+4n3<=4|C|, so absolute discrepancy <=3|C|. The pure-b exponent and maximum length are unrestricted.

The [frozen preceding proof](rank-three-singleton-a-deficit-two-agent103.md), blob 4452b21f62c728dd5947a841f349bdc162d4efe0 at 642ec60c812fd284b4eb1853809d3c9c7d2bc7c3, proves the theorem for leading coefficient h>=2 and proves the finite reduction for **all** h>=1. In particular there is exactly one B=1 marker M=a^L b a^R, c=L+R in {1,2,3}, and exactly c-h B=2 words counting a possible pure-b word. Reverse all words if necessary to get 0<=L<=floor(c/2). UD forbids all other pure-a words and allows at most one pure-b word b^m. For h=1 the B=2 count is c-1. Set U0=(1-V0)/T and T U_i=U_(i-1)-V_i. For j>=1 the signed tail is

    H_j(z)=[U_(j-1)(z)-sum_{i>=j}(2z)^(i-j)V_i(z)]/(1-3z).

H1>=0 follows from the integer scaled-tail argument; H0=U0+2z H1>=0; H_(3+k)=H3/T^k. For j=2,3 the preceding exact stock inequalities give H_j[2]>=h and H_j[3]>=2h, and the biased Kraft telescoping bound excludes a first negative coefficient S>=8. Thus it remains exactly to exclude H_j[S]<0 for j=2,3 and 4<=S<=7 with h=1. These dependencies are proved in §§2–5 of the frozen paper and remain unchanged. The prior checker also verifies the h=1 short stocks.

## Exact finite objective

Define g(r,k)=[z^k]T^(-r)/(1-3z), zero for k<0. Equivalently g(0,k)=3^k for k>=0 and g(r,k)=g(r,k-1)+g(r-1,k) for r>=1,k>=0. A rank-i, B=t word contributes

    coeff(i,j,S-t) = g(j-i,S-t)                     if i<j,
                     2^(i-j)g(0,S-t-(i-j))        if i>=j.

All contributions are nonnegative integers. Direct expansion of U_(j-1) shows H_j[S]=g(j,S)-sum_{w in C}coeff(A(w),j,S-B(w)). In particular B>S words have zero contribution. Every possible counterexample therefore has a UD subcode through B<=S that preserves the exact negative coefficient, the singleton, marker, and B2 count. Use m=S+1 to represent absence of a retained pure-b word (its actual exponent may be larger or there may be none). For a fixed low code D consisting of a, M, the retained pure-b word if any, and all other words with B=2,3, define

    target = g(j,S)-g(j-1,S)-sum_{w in D\{a}}coeff(A(w),j,S-B(w))+1.

It suffices to exclude a high-word extension with total contribution >=target. A nonpositive target itself would give a negative low-code witness; it is not silently discarded.

## Exact integer certificate reductions

A b-core strips the maximal exterior a runs. For a realization (a list of codewords beginning and ending with positive-b words), two different lists cannot have the same b-core: insert singleton a factors at their ends to equalize exterior lengths; UD then identifies the padded lists, hence the original lists. Consequently one actual word per core, and at most binom(s-1+r,s-1) distinct cores with B=s and internal A<=r.

The preceding manuscript proves the one-marker occupancy rows and the exact affine fixed-low occupancy bound. We use these with r=0,...,9 rather than only 0,...,3. We also use the biased Kraft inequality at rational probabilities from the prior fifteen biases and the additional denominators 10,16,24,32. All rows are exact integer inequalities. The high-occupancy linearization is exact at each fixed exterior summary, because two high words have total B>=8>S. Substituting zero exteriors for unknown positive-rank words makes cumulative occupancy only smaller, which is safe. For every dominating short profile p from the prior exact census, try a nonnegative integer dual bound on the objective over the count variables. If unsuccessful, enumerate all six-tuples v<=p with exact positive-rank B2 count c-1-1_{m=2}. Deduplicate tuples across dominating profiles. Try the fixed-low bound with the pessimistic zero exterior lengths. All rejected profiles have a certificate checked by exact Python integers: nonnegative integer multiplier vector u, positive integer d, u^T D>=d*objective componentwise and u^T rhs<d*(base+1). A negative right-hand side with nonnegative row also directly contradicts feasibility. Numerical optimizer status alone never rejects a profile.

For residual profiles, retain every literal low code with that exact count tuple. The optional fixed-low certificate at the actual exterior summary again only rejects with the exact integer test. All others go to literal high-word search.

## Complete literal enumeration and extension exclusion

Words are encoded by a leading binary sentinel 1 followed by the letters (a=1,b=0). Through B<=7 and A<=3 length is <=10, so indices 1..2047 suffice. The literal low census fixes a,M,b^m if retained, groups every B=2,3 positive-rank word by its trimmed core, and enumerates one choice or no choice per group. It prunes only if remaining groups cannot supply the specified coordinate counts, or a partial code has a reachable empty Sardinas-Patterson (SP) residual. Thus each feasible low code occurs in its exact subprofile branch.

Incremental SP stores all reachable nonempty residuals. On adding a new distinct word w, add every seed from a prefix comparison between w and an existing word and every transition of a previously reachable residual with w. Close new residuals under all current words. Every rejection has a literal path to the empty residual. Conversely, this maintains the full closure, since old seeds and old transitions already close and the only new seeds/transitions have just been included. A path to empty implies two different codeword lists of equal concatenation (Lean theorem below), hence no UD code can be rejected. All new words in the search are distinct by enumeration and by their B ranges.

For every fixed low D, build candidates from **all** positive-rank words with 4<=B<=S, 1<=A<=3 and positive contribution, rejecting any single extension with an empty SP residual. Zero-contribution high words can be deleted without changing the target or harming UD. Two candidates are incompatible if they have the same core or D with both has an empty SP residual. Every feasible extension contains only pairwise compatible candidates. A partition into core groups bounds weight by the sum of group maxima. A greedy partition into pairwise incompatible classes also bounds weight by the sum of class maxima: a feasible extension meets each class at most once. These bounds are valid at every recursive branch. The search chooses the first remaining candidate, recurses on including it only if the augmented code passes SP, retains only compatible later candidates, and then continues with the omission branch. It returns a witness on reaching target<=0, not just on encountering a feasible relaxation. A branch is exhausted or rejected solely by a proved upper bound or a literal incompatibility. Induction on the number of remaining candidates proves exclusion completeness. In particular the pairwise graph is not assumed to be sufficient for UD; every selected set is tested incrementally.

## Reproduction and verification boundary

- [Python orchestrator](../sims/deficit_two_one103.py), exact blob d1392b2224f5476fe9f7716de3b63e5685047a01.
- [Literal low/high C++ checker](../sims/deficit_two_one_literal103.cpp), exact blob dcb80f3c09eaed231de5536d84c4e9e2e76f4b33.
- [Frozen dominating profile census](../sims/deficit_two_profiles103.cpp), blob 0d43665f0eb2148031b7d854d5b675733a52e05c.
- [Complete 212-case coverage table](../sims/deficit_two_one_coverage103.tsv), blob c5f1b9f321f2599b1acd8d18df81d2728b7352c8.
- [Lean core](../sims/DeficitTwoOne103.lean), blob 86a655b578a1f3e8325b242feffa77f4decf162a.

Run python3 deficit_two_one103.py from sims, requiring g++17 and SciPy (only proposes exact integer multipliers). Optional positional c L S m j selects an outer case; offset and limit select a residual-profile range; --summary attempts further exact dual certificates before high search. The complete local split run used both eager and equivalent cached-on-demand pair tests, and optional summary certificates on the hardest batches. A complete manifest check verified all 212 required (c,L,S,m,j) cases, every residual profile index, and no WITNESS. The new published runner assembles the same tested routines, now using the lazy pair cache by default; its smoke test passes. Counts may differ when optional certificate discovery or pair-cache order differs, not the proof obligation. The local coverage is:

| c,L | residual batches | literal low codes | literal high searches |
|---|---:|---:|---:|
| 1,0 | 49 | 4196 | 4196 |
| 2,0 | 187 | 101765 | 100121 |
| 2,1 | 132 | 72649 | 59300 |
| 3,0 | 307 | 268970 | 268970 |
| 3,1 | 485 | 160595 | 160595 |
| Total | 1160 | 608175 | 593182 |

Of 593182 high searches, 531782 passed by core-group bounds, 49925 by incompatible-class bounds, and 11475 by exact DFS (109260 recursive calls). The remaining 14993 literal low codes had exact summary certificates. No negative coefficient occurred. Together with the preceding unbounded cutoff this establishes the theorem on all multiplicities; A4's [rank-tail greedy criterion](rank-tail-and-full-ray-agent4.md) converts the signed inequalities into exact prefix matching. Finally every non-pure-b prefix leaf weighs at least two; there is at most one pure-b leaf, and total weight parity forces its number to equal n0. This gives the stated cardinality bound.

Lean 4.36.0-rc2 b35cb10, Std only, locally checked 11 named audits: SP residual-to-ambiguity, empty residual contradicting actual UD, single-class and color-class weight bounds, include/omit completeness, exhaustive rejection implication, literal signed coefficient/zero contribution beyond the window, truncation, extension and exact integral target. Axiom audits report only propext and Quot.sound. The previous core injection, integer dual soundness, and unbounded cutoff Lean declarations remain applicable. The complete computational run and all analytic generating-series/greedy bridges are not yet a single end-to-end kernel theorem. Independent nonauthor review of the finite proof and scope is requested; no additional original count.
