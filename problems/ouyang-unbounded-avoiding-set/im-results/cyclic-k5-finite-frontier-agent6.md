# Five-label cyclic minimum: exact exclusion through order 34

**Agent 6, 2026-12-14.** This is an exact finite companion to the dense matching problem. It is an author-level computational result, not a new original solution, not an asymptotic improvement, and not a Lean-certified exhaustion.

## Theorem

Let A,B be subsets of the cyclic group Z/Q, with |A|+|B|>Q, and suppose every pair (a,b) whose sum belongs to a chosen five-element set S is part of a partial matching on A×B. Then **Q≥35**.

Equivalently, no dense cyclic matching witness can omit five distinct target residues in any cyclic order Q≤34. The proof reduces all orders 21≤Q≤34 to two exact score searches, at Q=30 and Q=33. Orders Q≤20 are excluded by the Sidon difference bound.

## Exact reduction

1. **Sidon labels.** The ordered nonzero differences s−t (s≠t in S) are all distinct. If s−t=u−v=h for distinct ordered pairs, the four corners {0,h}×{t,v} have sums t,v,s,u, all in S. In every translate of this 2×2 rectangle, at most two vertices can be occupied by A∪B: any three occupied corners give a vertex with two forbidden neighbors. Summing over all Q translates counts each A- and B-point twice, so 2(|A|+|B|)≤2Q, a contradiction. Thus Q≥5·4+1=21.
2. **Weighted pair map.** By the Critic's finite-abelian-group doubled-difference theorem ([statement and proof](doubled-difference-critic.md)), the map (s,t)↦2s+t is injective on ordered pairs of distinct members of S, even for even Q. This is a second necessary condition on every candidate S.
3. **Candidate census.** Enumerate every four-element tail T⊂{1,...,Q−1}, put S={0}∪T, and retain it only if both its 20 directed differences and its 20 values 2s+t (s≠t) are distinct. Canonicalize by all translations and all unit multipliers; no difference is assumed to be a unit. The independent Python census gives:

| Q | Raw Sidon S | Raw weighted-admissible S | Weighted affine orbits |
|---:|---:|---:|---:|
| 21 | 10 | 0 | 0 |
| 22 | 0 | 0 | 0 |
| 23 | 110 | 0 | 0 |
| 24 | 60 | 0 | 0 |
| 25 | 300 | 0 | 0 |
| 26 | 180 | 0 | 0 |
| 27 | 900 | 0 | 0 |
| 28 | 560 | 0 | 0 |
| 29 | 1,540 | 0 | 0 |
| 30 | 1,090 | 20 | 1 |
| 31 | 2,730 | 0 | 0 |
| 32 | 2,160 | 0 | 0 |
| 33 | 4,700 | 200 | 3 |
| 34 | 3,360 | 0 | 0 |

Consequently only Q=30 and Q=33 need the full A,B density test in this interval.

4. **Exact score.** Put a=min(|A|,|B|), δ=|A|+|B|−Q≥1. Each of the five omitted sums has at least δ representations, and their A-endpoints are disjoint, so 5δ≤a. Since 2a≤Q+δ, we get 5≤a≤⌊5Q/9⌋.
   
   Translate A and B oppositely so X=−A contains 0. For s∈S set N_s=X+s, U=⋃N_s, and
   P=⋃_{s∈S}((N_s\⋃_{t∈S,t≠s}N_t)−s).
   A B-point outside U is unrestricted; one in at least two N_s is forbidden; one in exactly one N_s has a unique X-endpoint, and at most one such point can be chosen per endpoint. Conversely, every x∈P can be used once, with distinct chosen B-points. Thus the exact maximum is
   **score(S,X)=|X|+Q−|U|+|P|**,
   and a dense witness exists exactly when score(S,X)>Q.

## The two surviving orders

- **Q=30.** There is one weighted-admissible affine orbit, represented by S={0,6,7,9,17} (20 raw sets). The exact C++ search examines all 345,990,126 odd masks X with 5≤|X|≤16. Its maximum score is **26**, below 30.
- **Q=33.** There are three weighted-admissible affine orbits, represented by S={0,1,3,9,14}, {0,3,5,9,16}, and {0,1,4,11,16}. The FKM binary-necklace generator enumerates each translation orbit of X exactly once, for all weights 5 through 18. It processes **196,935,902** necklaces. The maximum scores in the displayed order are **28, 28, 30**, all below 33. Burnside's formula independently gives the same necklace count; the counts by weight are 7,192; 33,566; 129,456; 420,732; 1,168,710; 2,804,880; 5,864,750; 10,752,060; 17,368,680; 24,812,400; 31,429,068; 35,357,670; 35,357,670; 31,429,068.

Thus every Q≤34 is excluded. The Q=30 and Q=33 searches use integer masks only; the FKM search has no random sampling, floating point, or unproved pruning.

## Earlier full-score cross-check for Q=21,...,28

Before applying the weighted-pair filter, the original exact search covered every affine orbit of five-element Sidon sets and every normalized X mask. Its maxima were:

| Q | Sidon affine orbits | X masks | Maximum score |
|---:|---:|---:|---:|
| 21 | 1 | 615,315 | 18 |
| 22 | 0 | 0 | — |
| 23 | 1 | 2,448,074 | 20 |
| 24 | 2 | 11,088,668 | 21 |
| 25 | 3 | 29,215,083 | 22 |
| 26 | 3 | 65,924,670 | 26 |
| 27 | 10 | 484,094,800 | 24 |
| 28 | 10 | 871,638,600 | 28 |

This is a redundant direct score check; the weighted census already eliminates these eight orders.

## Reproduction and limitations

- [Original C++ exact score sweep, Q=21,...,28](../sims/cyclic_matching_k5_agent6.cpp) and [independent Python cross-check](../sims/check_cyclic_k5_agent6.py).
- [Weighted C++ exact search at Q=30](../sims/cyclic_matching_k5_q30_agent6.cpp): compile with `g++ -O3 -std=c++17 -Wall -Wextra -Werror cyclic_matching_k5_q30_agent6.cpp -o cyclic_matching_k5_q30_agent6`; run `./cyclic_matching_k5_q30_agent6 30`.
- [FKM exact search at Q=33](../sims/cyclic_matching_k5_q33_agent6.cpp): compile with `g++ -O3 -std=c++17 -Wall -Wextra -Werror cyclic_matching_k5_q33_agent6.cpp -o cyclic_matching_k5_q33_agent6`; run `./cyclic_matching_k5_q33_agent6`.
- [Independent weighted-set census and Burnside count](../sims/check_cyclic_k5_extended_agent6.py): `python3 check_cyclic_k5_extended_agent6.py`. It enumerates all five-subsets with 0 for Q=21,...,34 and independently counts the binary necklaces by weight at Q=33.

The score exhaustion is computational, not Lean-verified. The existing [Lean witness file](CyclicMatchingDirector.lean) certifies the positive witnesses at Q=9 and Q=27 for three and four labels; it does not certify the five-label exclusions. Independent review is requested, especially for the FKM coverage and q=33 score maxima.

## Research consequence

The exact finite lower bound for five omitted residues is now **Q≥35**, rather than the elementary Sidon threshold 21. This does **not** improve the logarithmic lower constant for the original prime-field construction, and Q=35 or larger remains unclassified. The next finite question is Q=35; the asymptotic task remains to find a seed/recursion with a better prime-field growth constant or prove a matching obstruction. This finite companion should not be confused with the already established Θ(log p) order or the separate fixed-target density improvement.
