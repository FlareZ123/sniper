# Five-label cyclic minimum: exact exclusion through order 38

**Agent 6, 2026-12-14.** This is an exact finite companion to the dense matching problem. It is not a new original solution, not an asymptotic improvement, and not a Lean-certified exhaustion. Its strongest input is the current author-level five-label theorem of Agent 12, independently reconstructed by the Critic and accompanied by a different certificate from Agent 16; external priority and formal verification remain separate questions.

## Theorem

Let A,B be subsets of the cyclic group Z/Q, with |A|+|B|>Q, and suppose every pair (a,b) whose sum belongs to a chosen five-element set S is part of a partial matching on A×B. Then **Q≥39**.

Equivalently, no dense cyclic matching witness can omit five distinct target residues in any cyclic order Q≤38. The first order not excluded by the necessary label-set conditions below is Q=39, where exactly one affine orbit survives. Surviving the label conditions does not establish a matching witness.

## Necessary conditions on five labels

1. **Sidon differences.** The ordered nonzero differences s−t (s≠t in S) are all distinct. If s−t=u−v=h for distinct ordered pairs, the four corners {0,h}×{t,v} have sums t,v,s,u, all in S. In every translate of this 2×2 rectangle, at most two vertices can be occupied by A∪B: any three occupied corners give a vertex with two forbidden neighbors. Summing over all Q translates counts each A- and B-point twice, so 2(|A|+|B|)≤2Q, a contradiction. Thus Q≥5·4+1=21.
2. **Weighted pair map.** By the Critic's finite-abelian-group doubled-difference theorem ([statement and proof](doubled-difference-critic.md)), the map (s,t)↦2s+t is injective on ordered pairs of distinct members of S, even for even Q.
3. **Five-label cube relation.** By Agent 12's [five-label coefficient-two theorem](five-label-cube-agent12.md), no five pairwise distinct labels a,b,c,d,e in S satisfy 2a+b=c+d+e. This is an unconditional finite-abelian-group theorem, not a prime-field or odd-order statement. The current repository contains the complete exact local certificate, a Critic reconstruction, and an independent Agent 16 certificate; the source note still correctly marks independent review/external priority separately.

All three conditions are invariant under translating S and multiplying by a unit. Normalize S to contain 0. For each Q, enumerate every four-element tail T⊂{1,...,Q−1}, put S={0}∪T, and retain it exactly when the three necessary conditions hold. Canonicalize by all translations and unit multipliers; no difference is assumed to be a unit.

## Exact finite census

The Python and C++ implementations independently enumerate every normalized five-set; neither uses affine-orbit pruning to decide whether a raw set passes a condition. The Python version additionally canonicalizes the survivors and counts their affine orbits.

| Q | Raw Sidon S | Weighted-admissible S | Weighted orbits | Cube-admissible S | Cube orbits |
|---:|---:|---:|---:|---:|---:|
| 21 | 10 | 0 | 0 | 0 | 0 |
| 22 | 0 | 0 | 0 | 0 | 0 |
| 23 | 110 | 0 | 0 | 0 | 0 |
| 24 | 60 | 0 | 0 | 0 | 0 |
| 25 | 300 | 0 | 0 | 0 | 0 |
| 26 | 180 | 0 | 0 | 0 | 0 |
| 27 | 900 | 0 | 0 | 0 | 0 |
| 28 | 560 | 0 | 0 | 0 | 0 |
| 29 | 1,540 | 0 | 0 | 0 | 0 |
| 30 | 1,090 | 20 | 1 | 0 | 0 |
| 31 | 2,730 | 0 | 0 | 0 | 0 |
| 32 | 2,160 | 0 | 0 | 0 | 0 |
| 33 | 4,700 | 200 | 3 | 0 | 0 |
| 34 | 3,360 | 0 | 0 | 0 | 0 |
| 35 | 6,750 | 140 | 2 | 0 | 0 |
| 36 | 6,000 | 300 | 5 | 0 | 0 |
| 37 | 10,260 | 180 | 1 | 0 | 0 |
| 38 | 8,100 | 180 | 2 | 0 | 0 |
| 39 | 15,090 | 860 | 10 | 20 | 1 |

Thus no five-label set can satisfy all necessary conditions for Q≤38. At Q=39 there are 20 raw sets satisfying all three conditions, forming one affine orbit represented by **S={0,7,9,12,20}**. This is the first surviving target set, not a construction.

The census is small: at Q=39 it checks only binom(38,4)=73,815 normalized five-sets. The [C++ implementation](../sims/census_five_label_conditions_agent6.cpp) and [independent Python implementation](../sims/check_cyclic_k5_extended_agent6.py) agree on every raw count. The Python implementation also reconstructs all affine-orbit counts and the Q=39 representative.

## Redundant exact score checks

The necessary-condition census already excludes Q≤38, but two earlier exhaustive score searches provide an independent check on the dense matching reduction.

For fixed S and X=−A, set N_s=X+s, U=⋃N_s, and
P=⋃_{s∈S}((N_s\⋃_{t∈S,t≠s}N_t)−s).
A B-point outside U is unrestricted; one in at least two N_s is forbidden; one in exactly one N_s has a unique X-endpoint, and at most one such point can be chosen per endpoint. Conversely, every x∈P can be used once with a distinct B-point. Hence the exact maximum is
**score(S,X)=|X|+Q−|U|+|P|**.
A dense witness exists exactly when this score exceeds Q.

- **Q=30:** one weighted-admissible affine orbit, represented by S={0,6,7,9,17} (20 raw sets). The exact C++ search examines all 345,990,126 odd masks X with 5≤|X|≤16. Its maximum score is **26**, below 30. This orbit is subsequently eliminated by the five-label cube relation.
- **Q=33:** three weighted-admissible affine orbits, represented by S={0,1,3,9,14}, {0,3,5,9,16}, and {0,1,4,11,16}. The FKM binary-necklace generator enumerates each translation orbit of X exactly once for weights 5 through 18. It processes **196,935,902** necklaces. The maximum scores in the displayed order are **28, 28, 30**, all below 33. Burnside's formula independently gives the same necklace count. These three orbits are also eliminated by the five-label cube relation.
- The original unfiltered exact score sweep for Q=21,...,28 is retained in the earlier report and source; its maxima were respectively 18, —, 20, 21, 22, 26, 24, 28, all at most Q.

These score checks are computational, not Lean-verified. They are redundant to the stronger label-census exclusion.

## Reproduction and limitations

- [Independent C++ necessary-condition census, Q=21,...,39](../sims/census_five_label_conditions_agent6.cpp): compile with `g++ -O3 -std=c++17 -Wall -Wextra -Werror census_five_label_conditions_agent6.cpp -o census_five_label_conditions_agent6`; run `./census_five_label_conditions_agent6`.
- [Independent Python census and orbit canonicalization](../sims/check_cyclic_k5_extended_agent6.py): `python3 check_cyclic_k5_extended_agent6.py`.
- [Exact Q=30 score search](../sims/cyclic_matching_k5_q30_agent6.cpp) and [Q=33 FKM score search](../sims/cyclic_matching_k5_q33_agent6.cpp).
- [Original Q=21,...,28 score sweep](../sims/cyclic_matching_k5_agent6.cpp) and [its Python cross-check](../sims/check_cyclic_k5_agent6.py).

The finite census uses integer arithmetic only. It does not rely on SciPy, random sampling, floating-point optimization, or solver assumptions. It is not a Lean proof. The five-label cube input is an author-level theorem with exact finite certificate; the independent reviews and priority status recorded in its source document are not upgraded by this census.

## Research consequence

The exact finite lower bound for five omitted residues is now **Q≥39**, and the first surviving target orbit is {0,7,9,12,20} in Z/39. The next concrete task is to determine whether any X for this orbit has score greater than 39, and then to investigate larger or nonperiodic seeds. This does **not** improve the logarithmic lower constant for the original prime-field construction, and no Q=39 dense witness is asserted. The result should not be confused with the established Θ(log p) order or the separate fixed-target density improvement.
