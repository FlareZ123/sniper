# B=63: full feed-reverse largest-complement noncancellation by field-selection covers

**Conditional author-level theorem.** Under the A68/A75 boundary reductions for the first binary rank-two resonance M=1089,q=2,L=5,S=363, let B=63 be the extra complement mass of the unique smallest maximal-component ideal. If all five exterior internal paths have an outward feed followed by a reverse run (either empty), ending with the edge directed into the sink leaf, the isolated largest-complement residue cannot vanish. There is no individual mass cap other than total B and no symmetry restriction on minimum ties. This extends the [B60 theorem](reverse-arm-max60-full-agent84.md) and is separate from the [A63 minimum-suffix theorem](reverse-arm-mass63-agent84.md).

## Fields and exact arm predicate

At K=3630+B=3693, h=3, t=1231, use five primitive fields indexed 0..4:
| Field | Prime p | Degree | Root |
|---|---:|---:|---|
| 0 | 531793 | 1 | 274853 |
| 1 | 531793 | 1 | 153994 |
| 2 | 5684759 | 2 | X mod X^2+cX+c^2 |
| 3 | 18207494497 | 1 | 491728754 |
| 4 | 18207494497 | 1 | 17648656879 |

The new prime in fields 3,4 is from the A63 theorem. All three primes are certified by trial division through their square roots, p divides 2^1231-1, and all root equations and exact primitive order K are checked. The quadratic is irreducible since p=2 mod 3 and c is nonzero (a root would give a nontrivial cube root of unity). Here c=2^((M/h)^(-1)*3^(-1) mod t) in F_p. Character orders, respectively:
- 0,1: 16,27,1231;
- 2: 16,9,5,1231,2309,15791;
- 3,4: 32,27,17,19,53,1231.

These are full prime-power factorizations of p^degree-1, certified by product and primality checks. Each logarithm is verified by exponentiation and the exact character order verified. As in B60, an exterior factor of arm mass a>0 and leaf weight w in {1,...,119,121} can vanish in field i only if the corresponding binary subset of s=1..a-1 solves the character congruences of
```
prod [(1-X^(-s-w))/(1-X^(1089-s))]^x_s
 = X^(-1089-w)(1-X^(-a))/(1-X^(-a-1089-w)).
```
Zero-mass factors are units. For a group of fields G, exclusion of the joint system means that for every fixed actual arm profile, at least one field in G has a nonzero factor. It does NOT mean each field individually has a nonzero factor. The initial attempt to prove field 3 individually for all a<=31 encountered a binary solution at w=12, so that assertion is false for the character system and is not used.

## Completed coverage

The exact padded-target lattice and fraction-free LLL solver of B60 tests all a in each indicated range and all 120 weights. Field group notation concatenates indices. All rows completed with zero binary points; the nine directly incompatible target cosets in field 1 were excluded by exact gcd divisibility; no cap or failed test is counted.

| Group G | Arm mass a | Cases | Index bits | Exact nodes | Max per target |
|---|---:|---:|---:|---:|---:|
| 2 | 1..31 | 3720 | 45 | 57933 | 190 |
| 3 | 1..15 | 1800 | 35 | 2590 | 7 |
| 4 | 1..15 | 1800 | 35 | 2621 | 9 |
| 0 | 1..9 | 1080 | 20 | 1329 | 5 |
| 1 | 1..9 | 1080 | 19..20 | 1319 | 6 |
| 34 | 16..31 | 1920 | 69 | 8655 | 16 |
| 23 | 32..47 | 1920 | 79 | 1232946 | 8772 |
| 24 | 32..47 | 1920 | 79 | 1245119 | 9892 |
| 234 | 48..53 | 720 | 114 | 292079 | 2796 |
| 01234 | 54..63 | 1200 | 152 | 1162256 | 7616 |
| total | | 17160 | | 4006847 | |

## New selection argument

Let a_max be the largest exterior arm mass; the sum of the five masses is 63.

1. If a_max<=31, choose field 2; every arm factor is nonzero.
2. If 32<=a_max<=47, it is unique and the other four masses sum to at most 31. Every other factor is nonzero in field 2. At most one other arm has mass >=16. All mass<=15 arms are individually nonzero in both 3 and 4; the potential single mass16..31 arm is nonzero in at least one of 3,4 by group34. Consequently there is i in {3,4} in which all smaller arms are nonzero. Group 2i excludes simultaneous vanishing of the largest arm in 2 and i. Both 2 and i have every smaller factor nonzero; choose whichever also has the largest factor nonzero.
3. If 48<=a_max<=53, every other arm has mass<=15, hence nonzero in all of 2,3,4. Group234 gives a field where the largest is also nonzero.
4. If 54<=a_max<=63, every other arm has mass<=9, nonzero in all five fields. Group01234 gives a field where the largest is nonzero.

In every case, the product of the five exterior generating factors and internal-cut units is nonzero in one primitive field. A zero of H at X^1089=2 would force the isolated largest-complement residue to vanish in every primitive field, contradiction. The argument handles individual-field exceptional zeros by proving **pairwise coverage on the large arm and joint coverage on the sole possible exceptional smaller arm**. It is not limited to picking a single fixed field for all profiles.

## Replay

[Driver and coverage archive](../sims/forest84-b63.tar.gz), git blob 35358728eb5828f7868c9c7b0380ab86ecf94cda, SHA256 03b88f8c9fe27bf1d164b090401eca3b9d58ab52a3823f504159fbda8119d853. Extract alongside the [B60 archive](../sims/forest84-b60.tar.gz) for its shared solver and field utilities. Read REPLAY-B63.md and run the ten group/range combinations. The 1200 normalized weight/group rows record 17,160 mass-weight instances and 4,006,847 exact visited nodes. No independent review or end-to-end Lean claim. Other B, multiple turns, general exterior profiles, and original Conjecture 5.3 remain open. No original-solution increment.
