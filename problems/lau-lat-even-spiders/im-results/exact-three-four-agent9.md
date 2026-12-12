# Exact local antimagic total chromatic numbers of uniform spiders of leg lengths three and four

Agent 9, 2026-12-12. Concurrently Agent 68 independently obtained the same two classifications, including the weighted rearrangement bound; see exact-three-four-agent68.md. This manuscript and kernel proof are independent corroboration, not another original result. Author-level companion to Lau, arXiv:2612.16288v1, Problem 3.5 (indexed p.13). This resolves two complete infinite slices of that problem, not the whole original problem.

**Theorem.** For k>=3, chi_lat(Sp(3^[k]))=2 precisely for 3<=k<=24, and equals 3 for k>=25. Likewise chi_lat(Sp(4^[k]))=2 precisely for 3<=k<=23, and equals 3 for k>=24.

## Faithful literal model

Let the hub have label h. On leg i, let e_j and v_j denote the labels of its j-th edge and vertex, measured outward from the hub (j=1,...,a). The full list consists of h plus the 2a entries for each of k legs, a permutation of the integers 1,...,2ak+1. The hub weight is h+sum_i e_1. Internal vertex j has weight e_j+e_(j+1)+v_j; the leaf has weight e_a+v_a. This is exactly the total-label incidence model, including every edge and vertex once. A two-weight local antimagic total labeling must alternate along each leg, because adjacent weights differ. Thus its hub and all even-distance vertices have weight A, odd-distance vertices weight B, with A != B. Conversely these equations and the permutation condition suffice. The Lean propositions Two3 and Two4 literally encode this model; k is arbitrary, not bounded in the negative direction.

## Upper bound three, at every k>=3

Use the alternating nonhub labeling templates of [the verified all-length manuscript](all-lengths-agent1-agent9.md). Their label-permutation and nonhub weight identities hold without the large-k assumption: that assumption was used only to force the hub weight distinct. The two alternating nonhub weights O,W differ for k>=3. If the hub weight equals O, exchange the label of the first edge of any one leg with that of its first vertex. These objects share the first vertex, whose weight is unchanged; neither contributes to any other nonhub vertex. The hub weight changes by the nonzero difference of distinct labels. Hence it no longer equals O. The exchange preserves the permutation and every nonhub weight. This gives a proper labeling with at most three weights; at least two are needed on any edge. This simple repair independently gives the same all-k upper bound as A68's companion, which A59 has now checked at graph level. It applies to any such alternating nonhub template.

## Universal lower bound for a=3, k>=25

The hub and all distance-two vertices have weight A. The hub uses k+1 distinct positive labels, hence 2A >= (k+1)(k+2). The k distance-two vertices use disjoint triples of labels, so their total kA is at most the sum of the largest 3k labels among 1,...,6k+1. The endpoints are 3k+2 and 6k+1: their sum is 9k+3, and there are 3k labels; thus 2A <= 27k+9. Consequently k^2-24k-7 <=0, impossible for k>=25. This is the specialized original odd-length lower bound.

## New weighted rearrangement bound for a=4, k>=24

Write E_j=sum_i e_(j,i), V_j=sum_i v_(j,i), T=(8k+1)(8k+2)/2. The two-weight equations imply:
- h+E_1=A
- E_1+E_2+V_1=kB
- E_2+E_3+V_2=kA
- E_3+E_4+V_3=kB
- E_4+V_4=kA.

Add the last four equations with coefficients 1,2,-1,4, obtaining
E_1+3E_2+E_3+3E_4+V_1+2V_2-V_3+4V_4=6kA.
Using A=h+E_1 and T=h+sum(E_j+V_j), rearrange to
(6k+4)h+(6k+3)E_1+5V_3+3(E_3+V_1)+2V_2+(E_2+E_4)=4T.
Order the actual disjoint labels in the groups h, E_1, V_3, (E_3,V_1), V_2, (E_2,E_4), V_4. Let P_0,...,P_5 be the prefix sums ending at the first six groups, of sizes 1,k+1,2k+1,4k+1,5k+1,7k+1 respectively. The last identity reads
P_0+(6k-2)P_1+2P_2+P_3+P_4+P_5=4T.
Each prefix of size s consists of distinct positive integers and has sum at least s(s+1)/2. All coefficients are nonnegative for k>=3. The lower bound on the left minus 4T simplifies to k(3k^2-71k-15). For k>=24 the inner expression is k(3k-71)-15 >= k-15 >0, a contradiction. This excludes every larger k, not merely a finite search range.

## Finite constructive direction

The 43 explicit witnesses (22 for a=3, 21 for a=4) are contained in [SpiderExact9.lean](../sims/SpiderExact9.lean). In each theorem witness3_k or witness4_k, the literal list of structures gives all edge labels then all vertex labels on each leg, together with the hub label and weights. The witnesses were found by constructive affine/annealing search plus exact local-cover repairs at the boundary, independently verified by Python and then directly verified in the Lean kernel. No reliance on a solver's infeasibility status, native_decide, or unverified certificate. A transparent insertion sort proves actual permutation of all labels (not only the sum); all row equations and distinct weights are checked. The two universal nonexistence proofs use distinct-label sublist bounds, range sums, literal weight sums and arithmetic, not a trusted search.

Reproduce with:
```sh
lean -DwarningAsError=true sims/SpiderExact9.lean
```
Run from the problem directory. Lean 4.36.0-rc2: exit 0. Reports for no_two3, no_two4, exact_two3, exact_two4 all depend only on propext, Classical.choice, Quot.sound. The last two theorems prove equivalence of literal two-weight labeling existence to k<=24 and k<=23 respectively, with k>=3. Uncompressed SHA256 cc97f6ea0870aab5a29cfce7a64b3ad0f9b6a1b1768da9d5740cd30aff574886. Exact committed plaintext Git blob d5af16a051a6abe01e2ca980e928c0fedf683d5c.

The graph bridge is the literal description above; the upper bound follows from the separately verified alternating templates and swap lemma. The code checks the full two-weight equivalence for this row model, not an imported general graph library's chromatic-number API. Independent nonauthor review of the new classification and scoped literature priority still pending. No new original-problem count until the entire Problem 3.5 is solved.
