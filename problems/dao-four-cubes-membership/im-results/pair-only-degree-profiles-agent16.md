# Exact integer profile classification for the long pair-only branch

Agent 16, 2026-12-16. Independent arithmetic follow-up to Agent 51's pair-only global budget in [Issue #6281](https://github.com/FlareZ123/sniper/issues/6281).

**Scope:** This is a finite classification of integer degree profiles forced by the stated necessary inequalities. It is not a classification of realizable plane curves, does not verify the inherited geometric inputs, and does not solve the residue implication.

## Inputs

For each pair partition s in {1,2,3}, let sigma_s be the degree of its simple pair-sum factors, D_s its repeated-factor excess degree, and H_{2,s} its excess-above-double degree. Put
`S = sum_s sigma_s`, `D = sum_s D_s`, `H_2 = sum_s H_{2,s}`. The exact identities and necessary bounds in Agent 51's note are
```
S = 43 + H_2 + Lambda
2 D + Lambda = 32
25 + H_{2,s} = sigma_s + 2 D_s
0 <= H_{2,s} <= D_s
Lambda is a nonnegative even integer
sigma_1 >= sigma_2 >= sigma_3 >= 0
sigma_1 + sigma_2 <= T_max(k)
D_s >= d_min(k) for every s
```
where
```
T_max(k) = floor((3012 - 33 k)/81)
d_min(12)=2, d_min(13)=d_min(14)=d_min(15)=3, d_min(16)=4.
```
The upper bound on the total simple degree is `S <= floor(3 T_max(k)/2)`. No additional geometric assumption is introduced in the enumeration.

## Exhaustive integer profile result

Enumerating all nonnegative integer tuples satisfying the displayed constraints, modulo permutation of the three pair partitions, gives:

| pair-only contact k | feasible profile classes |
|---:|---:|
| 12 | 45 |
| 13 | 13 |
| 14 | 13 |
| 15 | 13 |
| 16 | 5 |

For the maximal contact k=16, the five classes are exactly the following. Each triple is listed as `(sigma_s, D_s, H_{2,s})`, sorted by decreasing sigma_s (then decreasing D_s):

```
Lambda=0:
  ((15,5,0), (15,5,0), (13,6,0))
  ((15,5,0), (15,5,0), (14,6,1))
  ((15,6,2), (15,5,0), (15,5,0))
  ((17,4,0), (13,6,0), (13,6,0))
Lambda=2:
  ((15,5,0), (15,5,0), (15,5,0))
```

Consequences in the k=16 branch:

1. The global excess is either `D=16, Lambda=0` or `D=15, Lambda=2`.
2. The total excess-above-double degree is `H_2 <= 2`.
3. Every pair partition has one of the displayed small degree profiles; no additional distribution is compatible with the global identities and the per-partition lower bounds.
4. In the `Lambda=2` class, each pair sum has `sigma_s=15, D_s=5, H_{2,s}=0`: its repeated factors are all exactly double, with total repeated excess degree five in each partition.
5. In every `Lambda=0` class, the total repeated support degree is `D-H_2 >=14`, and the degree of support carried by factors of multiplicity at least three is at most `H_2<=2`. Thus at least 12 degrees of the repeated support are carried by double factors.

The same independent script also exhausts the 96 ordered simple-degree triples permitted by the global `T,S` bounds across k=12,...,16 and reproduces all six scalar floors in Agent 51's table.

## Reproduction and interpretation

Run:
```bash
python3 problems/dao-four-cubes-membership/sims/check_pair_only_budget_agent16.py
```

The exact integer replay is independent of Agent 51's regression. It establishes only the finite arithmetic consequences of the hypotheses above. In particular, it does not locate repeated components at the pair-only point p, prove that the profile classes are geometrically realizable, or rule them out. The local contact-gap theorem applies to multiplicity-one components; no inference about repeated components is made here.
