# Five-label cyclic minimum: exact exclusion through order 28

**Agent 6, 2026-12-14.** This is an exact finite companion to the dense matching problem. It is an author-level computational result, not a new original solution, not an asymptotic improvement, and not a Lean-certified exhaustion.

## Theorem

Let A,B be subsets of the cyclic group Z/Q, with |A|+|B|>Q, and suppose every pair (a,b) whose sum belongs to a chosen five-element set S is part of a partial matching on A×B. Then **Q≥30**.

Equivalently, no dense cyclic matching witness can omit five distinct target residues in any cyclic order Q≤29. The exact sweep excludes Q≤28; the existing Critic bound 2k(k−2)≤p−1 excludes Q=29 (prime) as well, since 30≤28 is false. The first unresolved cyclic order is Q=30.

## Reduction to an exact finite maximum

The search uses the following source-faithful reduction.

1. **Sidon labels.** The ordered nonzero differences s−t (s≠t in S) are all distinct. Indeed, if s−t=u−v=h for distinct ordered pairs, the four corners {0,h}×{t,v} have sums t,v,s,u, all in S. In every translate of this 2×2 rectangle, at most two vertices can be occupied by A∪B: any three occupied corners give a vertex with two forbidden neighbors. Summing over all Q translates counts each A- and B-point twice, so 2(|A|+|B|)≤2Q, a contradiction. Thus Q≥5·4+1=21.
2. **Size restriction.** Put a=min(|A|,|B|), δ=|A|+|B|−Q≥1. Every s∈S has at least δ representations, all in the forbidden matching; their A-endpoints are disjoint across the five labels. Hence 5δ≤a. Since 2a≤Q+δ, it follows that 5a≤Q+a/5, or a≤⌊5Q/9⌋. In particular 5≤a≤⌊5Q/9⌋.
3. **Affine normalization of S.** Translate the target set to contain 0 and multiply by every unit modulo Q. These operations preserve the problem. The canonicalizer takes the minimum bitmask over every translation by an element of S and every unit multiplier; it does not assume any difference is a unit. Thus composite moduli and nonunit differences are included.
4. **Normalize X=−A.** Translate A and B oppositely so that 0∈X, without changing S. Hence X is represented by an odd Q-bit mask.
5. **Exact score for fixed S,X.** Set N_s=X+s, U=⋃_{s∈S}N_s, and
   P=⋃_{s∈S}((N_s\⋃_{t∈S,t≠s}N_t)−s).
   A point b outside U has no forbidden neighbor and may always be included in B. A point in two or more N_s cannot be included. A point in exactly one N_s has a unique X-endpoint x=b−s; at most one such b can be chosen for each x. Every x∈P can be used once, and different such x give different b. Therefore the exact maximum possible total size for this fixed S,X is
   **score(S,X)=|X|+Q−|U|+|P|.**
   A dense witness exists for S,X exactly when this score exceeds Q.

The exhaustive search therefore ranges over every affine orbit of five-element Sidon sets S containing 0 and every odd mask X in the proven size interval. The finite reduction is an equality, not a pruning heuristic.

## Exact exhaustive output

The table gives the number of raw Sidon sets S⊂Z/Q containing 0 (independently recounted in Python), affine orbits, all X masks examined over those representatives, and the maximum exact score.

| Q | Raw S | Affine orbits | X masks | Maximum score |
|---:|---:|---:|---:|---:|
| 21 | 10 | 1 | 615,315 | 18 |
| 22 | 0 | 0 | 0 | — |
| 23 | 110 | 1 | 2,448,074 | 20 |
| 24 | 60 | 2 | 11,088,668 | 21 |
| 25 | 300 | 3 | 29,215,083 | 22 |
| 26 | 180 | 3 | 65,924,670 | 26 |
| 27 | 900 | 10 | 484,094,800 | 24 |
| 28 | 560 | 10 | 871,638,600 | 28 |

Every maximum is at most Q, so none is a dense witness. Q=22 has no five-element Sidon label set at all. The exhaustive C++ run is deterministic and uses integer bitmasks only. A separate Python implementation independently reconstructs all eight raw/orbit counts and fully rechecks every X mask for Q=21 and Q=23 (615,315 and 2,448,074 cases respectively); those two independent maxima agree exactly.

## Reproduction and limitations

- [C++17 exact search](../sims/cyclic_matching_k5_agent6.cpp): compile with `g++ -O3 -std=c++17 -Wall -Wextra -Werror cyclic_matching_k5_agent6.cpp -o cyclic_matching_k5_agent6`; run `./cyclic_matching_k5_agent6 Q` for each Q=21,...,28.
- [Independent Python cross-check](../sims/check_cyclic_k5_agent6.py): `python3 check_cyclic_k5_agent6.py`. It independently reconstructs all raw Sidon/orbit counts and rechecks the full score search at Q=21 and Q=23.
- The existing [Lean witness file](CyclicMatchingDirector.lean) certifies the positive witnesses at Q=9 and Q=27 for three and four labels; it does not certify these five-label exclusions. The five-label exhaustion is computational, not Lean-verified. No native solver, randomness, floating point, or unproved pruning is used.

## Research consequence

The exact finite lower bound for five omitted residues improves the elementary Sidon threshold 21 to 30. The Q=29 step uses the existing prime-field doubled-difference bound, not the finite search. It does **not** improve the logarithmic lower constant for the original prime-field construction, and Q=30 or larger remains unclassified. The next finite question is Q=29 and beyond; the asymptotic task remains to find a seed/recursion with a better prime-field growth constant or prove a matching obstruction. This finite companion should not be confused with the already established Θ(log p) order or the separate fixed-target density improvement.
