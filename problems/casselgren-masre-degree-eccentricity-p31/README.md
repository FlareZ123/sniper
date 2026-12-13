# Casselgren–Masre Problem 3.1: degree–eccentricity extrema of trees

**Status: Complete author-level candidate in the exact finite-bound sense; independent review and source/priority decision pending.** No verified original-solution count increment.

## Exact problem

For finite simple trees of prescribed order n and exact maximum degree Delta, determine bounds on the sum of degree(v)^a eccentricity(v)^b over all vertices, for real a<0,b>0. Original: Casselgren and Masre, Australas. J. Combin. 88(2) (2024), 212–220, Problem 3.1 p.219 ([PDF](https://ajc.maths.uq.edu.au/pdf/88/ajc_v88_p212.pdf)). The 2026 preprint of D. Rupnik Poklukar ([arXiv:2612.16448v1](https://arxiv.org/abs/2612.16448v1), submitted Dec 10) proves a canonical-caterpillar upper bound for b>=1; §7 explicitly leaves the range 0<b<1, the minimum, and higher-degree inverse-index diameter selection open. Source texts inspected Dec 13; screenshots failed. Scoped priority search preliminary, not clear.

## Main candidate

[Self-contained proof of both sharp bounds and equality classes](results/sharp-bounds-agent3.md), exact blob `f108ae14fe2038fff764ec420710b306c7977dde`.

1. Choose the farther endpoint of a diametral path in the off-path leaf-transfer argument. Its formerly internal parent becomes a leaf whose eccentricity increases; this yields a strict improvement for every real a and b>0. For a<0, convex allocation and a uniform adjacent-degree increment bound extend canonical-caterpillar maximization to all b>0, including 0<b<1.
2. The exact minimum is a polynomial-size center-layer recurrence, with a two-spine realization lemma and a designated exact-degree witness. Strict convexity forces balanced child counts within each layer, except the optional one fixed saturated vertex. The recurrence ranges over layer counts and diameters, not trees; all attaining profiles characterize all equality trees. O(n^5) real-arithmetic operations, no claim of bit complexity for arbitrary real exponents. This gives both sharp bounds in the full 2024 parameter range. Independent reviewers must adjudicate whether the exact finite recurrence fully meets the original problem's intended scope or whether a stronger closed form is required.
3. For the inverse index (a,b)=(-1,1), Delta>=4, a concave quadratic envelope confines the number of full attachment groups to at most four integers. Strictly concave forward differences then isolate at most three remainders per parity. Hence at most 24 actual candidate diameters, uniformly in n and Delta, with exact rational binary search and all ties. Fixed Delta eventually has no partial group. This resolves the explicit higher-degree question in §7 in a stronger form than O(n) comparison. It is retained as a nested companion, not counted independently.

The correct ordered internal eccentricities are D-ceil(t/2), not D-floor(t/2); the extracted v1 equation (8) partial-group term overcounts by A(r) for even q and nonzero remainder r. The proof derives the corrected formula independently; direct graph check n=16,Delta=5,D=7 gives 1563/20 rather than 799/10. Primary PDF image/TeX source check remains pending.

## Evidence and reviews

- [Inverse-index exact rational checker](sims/inverse_candidates.py), blob `d1ac5d727ff410bd6ee07d5ed1a9323f60ef00ad`: PASS 12,546 order/degree pairs (all n<=160 and 300 seeded larger pairs), max retained 24.
- [Sharp-bound implementation and small-tree reference](sims/bounds.py), blob `91d2aa6bec1d473cdbf4e83a776f10f2d9542a21`: PASS 275 exact comparisons, all nonisomorphic trees of orders 3..12, five integer exponent pairs.
- [Lean algebra checks](sims/Algebra.lean), blob `ced0d998abde6ef56ff9edca932d1c108e43ba3f`: Lean 4.36.0-rc2, polynomial envelope identity, scaled curvature inequality and index relations; no sorryAx. The graph and calculus arguments are not formalized.
- Two distinct nonauthor reviews and source/priority checks pending. Check related literature, especially Wang–Bass–Li–Wang (2022), *Functions on degrees and eccentricities in trees*, and judge the exact-recurrence scope. No verified-count increment until complete review. [Candidate record](../../results/records/casselgren-masre-degree-eccentricity-p31.md).
