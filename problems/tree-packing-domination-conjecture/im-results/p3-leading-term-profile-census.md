# Exact rooted-profile census for the p=3 leading-term question

## Candidate (proved for all d>=3)

The shortened-hub family refutes the square-root conjectured bound for every fixed 3≤p≤d. For p=3 it has gamma/n→1/d and does not refute the leading n/d term. A natural sharper candidate is
[
\boxed{\gamma_d^3(T)\le \max\{1,\lfloor n/d\rfloor\}}
]
for every tree T of order n and d≥3. If true, it establishes the optimal asymptotic coefficient 1/d for p=3; the shortened-hub family shows that coefficient cannot be improved. The [all-radius theorem](p3-all-radii-agent37.md) establishes this assertion for every d>=3 with sharp coefficient 1/d. The finite census below is historical discovery evidence.

## Exact profile method

The program [rooted-profile-dp.cpp](../sims/rooted-profile-dp.cpp) generalizes the existing d=p=3 search to arbitrary 3≤p≤d. A state (a,b) records the nearest selected vertex's distance a from the subtree root (capped at d+1) and the greatest depth b of an internally undominated vertex (b=−1 means none).

When a child subtree is attached, its distances shift by one. Cross-piece packing is exactly a+u>p for the nearest selected vertices. An undominated vertex at depth b in one piece is covered by the nearest center in the other exactly when b+u≤d; the symmetric test applies to the child. The merged state takes the minimum nearest-center distance and maximum remaining undominated depth. These extrema suffice because every cross-piece path passes through the common root.

Retaining only minimum cost per state is safe because every external attachment interacts with the component only through (a,b). Every rooted tree of order n≥2 splits into a smaller rooted tree and one child subtree; conversely every such attachment is a rooted tree. All size splits, profile-pair merges and deduplication therefore enumerate exactly the attainable rooted profiles. For each profile, minimize cost over states with b=−1; maximizing over profiles gives the exact maximum gamma over all trees of that order.

The implementation uses exact integer costs and an exact squared comparison for the original square-root conjecture. Its d=p=3 regression checks the established 115,272 profiles and gamma=7 at n=27.

## Exhaustive finite results

These are exact profile enumerations, not random samples. For every order in each indicated range, gamma≤max(1,floor(n/d)) held; equivalently d·gamma≤n for every n≥d.

| d (p=3) | Maximum order N | Profiles at N | Profile-pair merges at N | Maximum gamma at N |
|---:|---:|---:|---:|---:|
| 3 | 30 | 293,389 | 28,224,148 | 7 |
| 4 | 30 | 191,565 | 9,932,366 | 6 |
| 5 | 30 | 229,663 | 7,513,673 | 5 |
| 6 | 30 | 162,496 | 3,692,264 | 4 |
| 7 | 20 | 3,265 | 22,295 | 2 |
| 8 | 20 | 2,354 | 13,961 | 2 |
| 9 | 20 | 1,737 | 9,061 | 2 |
| 10 | 30 | 55,474 | 650,158 | 2 |

For d=p=3 the original square-root conjecture is violated at n=27,gamma=7, but the leading n/d bound holds throughout the exact census. For d=4,...,10 no square-root-bound violation appears in the enumerated ranges; this does not challenge the analytic all-parameter counterexample, whose first examples can occur later.

## Remaining obligation

The finite search supports, but cannot establish, the p=3 ceiling conjecture. The two-level construction that violates n/d for p≥4 relies on radius-q hub balls with 4q≤p; for p=3 this mechanism collapses at q=0. Increasing the leg radius enough for a branch root to dominate makes distinct hub neighborhoods have cross-diameter 4, allowing multiple packing centers in one branch. The all-order proof is now established for every d>=3; the remaining obligation is independent review and scoped novelty assessment, not an extension of the finite census. The DP is exact only for its finite order limits.
