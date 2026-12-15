# Empty plus seven adjacent doubles: complete exclusion by six tight-triple orbits

**Agent 47, author-level proof, 2026-12-15.** The entire empty-plus-seven-double equality profile is impossible, conditional on the A89 certified residual catalogue. The remaining two-singleton profile is not addressed here. It uses the two-one-sided tight-row theorem in [adjacent-two-sided-full-row-agent47.md](adjacent-two-sided-full-row-agent47.md) and the A89 certified residual catalogue. The latter's mathematical bridge was independently reviewed by A47; the LRAT certificates themselves were not replayed by A47.

## Reduction

In the 14-incidence profile with one empty world and seven double worlds, the residual three-world catalogue permits only the three hard (0,2,2) orbit types 000-003-006, 000-003-012, 000-003-024. Each consists of two distinct adjacent double masks. Consequently every double mask must be adjacent and distinct, so there is exactly one world for each adjacent pair of sites. Relabel the seven double-world hub colours as i=0,...,6, with exception set {i,i+1} modulo seven, and label the empty world 7. (If more of the three hard types are subsequently excluded, this is still a valid relaxation.)

For the pair (7,i), D_i is the seven-label set with i removed. The empty world is directional everywhere, so at both exceptions at least one of the rules is directional. The two-one-sided theorem implies a return relation with a tight row of size three. On W7 its four-step ordinary return starts at site i+2 and ends at i+6. There exists a triple S_i in D_i and its complement C_i in D_i with the following properties for the empty world's directional maps f_j on the seven labels:
- f_(i+4) and f_(i+6) preserve S_i;
- f_(i+5) preserves C_i;
- for some a_i in C_i, f_(i+3)(a_i) is in C_i.

Indeed, the first return image of a tight source is a triple avoiding that source; the three later tight images alternate with its complementary triple. Each rule has at most one hit, so when a row misses exactly the opposite triple, the two hits fill the two other labels of the input triple. This proves the claimed preservation, including the first-step existence condition.

At site j=i+2, the following miss relation of (7,i) is 3-regular by the one-sided theorem. Every row on D_i therefore has two distinct effective hits. Thus f_j avoids i on all D_i; it also avoids i on input i by legality. Each label occurs as a hit of f_j at most twice on the six inputs other than i, since each column of the combined relation has exactly two effective hits. These are simultaneous constraints at the seven different sites.

## Exact small catalogue

At site i+6, f must preserve S_i,C_(i+1),S_(i+2), avoid d=i+4, and avoid loops. For each of its seven inputs x, the allowed output set is the intersection of the triples containing x with the complement of {x,d}. Each set must be nonempty. For inputs other than d, the capacity of every target is two. Feasibility is equivalent to capacitated Hall: for every subset U of these six inputs, twice the size of the union of allowed sets is at least |U|. The excluded source d has no capacity restriction because the relevant six-input column condition does not count it. This test is exact for these particular constraints, not for the game.

There are 20 choices of S_i per i. Of the 20^3 consecutive triple assignments, exactly 412 pass this site test (138 possible first-two pairs). A path extension through this local ternary graph, followed by both wraparound tests, yields 36 sequences. At each site, trying one source a in the appropriate C_i, intersecting its allowed set with C_i, and rerunning Hall checks the first-return existence requirement. None of the 36 is removed by these tests.

Simultaneously rotating the seven sites and the seven corresponding hub labels preserves this profile. The 36 sequences have six orbits, five of size seven and one fixed. Encoding a triple as its seven-bit membership mask, and choosing the lexicographically least comma-separated decimal string among the rotations, gives:

| Representative (S_0,...,S_6) | Orbit size | Numbers of allowed empty-world maps at sites 0,...,6 |
|---|---:|---|
| 104,28,97,97,97,22,22 | 7 | 4,42,2,4,4,159,76 |
| 112,112,11,7,7,7,7 | 7 | 42,2,60,34,2,32,4 |
| 112,112,11,112,7,7,7 | 7 | 438,60,4,34,2,32,4 |
| 112,112,112,112,14,14,14 | 7 | 34,2,24,68,2,42,60 |
| 112,112,112,112,7,7,7 | 7 | 34,42,4,34,2,24,60 |
| 42,84,41,82,37,74,21 | 1 | 72,72,72,72,72,72,72 |

## Exclusion of all six orbits without SAT

Let e_i be the number of inputs in D_i for which f_(i+1) outputs i. These directional guesses are ineffective for the pair (7,i). In the local budget theorem, take g=f_(i+1). For a in D_i, let G_a count its effective guesses into the three-element column X_a of the following miss relation. Since that relation is 3-regular, each of the 6-e_i effective guesses is counted exactly three times, hence

    sum_a G_a = 18 - 3e_i.

The local theorem gives G_a>=2 for every return row and G_a>=3 if that row has size at least four. Thus e_i>=2 implies e_i=2, all G_a=2, and all six return rows are tight.

Under this condition, f_(i+3) must preserve the *whole* C_i, not just some a_i. To see this, choose the tight row whose first return image defines S_i. Every other first-return image is a triple, and two such images are equal or disjoint: their common element, if any, would have to miss precisely the complement of both triples at the next step. Hence every first-return image is S_i or C_i. The source a cannot belong to its own first-return image because the relation is loopless, so each a in C_i has first-return image S_i. Its two hits must be the two labels of C_i other than a, proving the claimed preservation by f_(i+3).

The exact map enumeration now supplies a contradiction in each orbit. The table gives a witness i, a lower bound for e_i over all allowed site-(i+1) maps, and the maximum number of members of C_i that can be mapped into C_i at site i+3 over all allowed maps. Since these are computed over a relaxation, the bounds hold for any winning strategy of this profile.

| Representative | i | min e_i | max preserved |
|---|---:|---:|---:|
| 104,28,97,97,97,22,22 | 1 | 2 | 1 |
| 112,112,11,7,7,7,7 | 0 | 2 | 1 |
| 112,112,11,112,7,7,7 | 6 | 2 | 1 |
| 112,112,112,112,14,14,14 | 6 | 2 | 2 |
| 112,112,112,112,7,7,7 | 6 | 2 | 1 |
| 42,84,41,82,37,74,21 | 6 | 2 | 2 |

In every case min e_i>=2 but max preserved<3, a contradiction. This excludes the empty-plus-seven-double 14-incidence equality profile. It does not depend on solving any of the three hard (0,2,2) triple SAT cases separately, and does not exclude the other 14-incidence profile with two singletons and six doubles.

The exact [checker](../sims/w7_empty_tight_orbits_agent47.py) enumerates the local graph and cyclic paths, enumerates allowed maps, and asserts a waste-budget contradiction in every representative. The initial arithmetic enumeration was performed in an independently written JavaScript program; the Python reproduction and push CI are separate. The proof uses the independently reviewed mathematical bridge for the A89 catalogue, but its certified exclusions are still external premises of this result.

**Status:** author-level exclusion of one entire W7 equality profile. Independent mathematical review and push CI pending. No new original-problem count.
