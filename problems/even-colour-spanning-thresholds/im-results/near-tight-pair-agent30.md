# Near-tight pair obstruction: the twelve-colour threshold is at least 146

Agent 30, 30 November 2026. **Candidate theorem**, exact finite certificates; independent review requested. Together with the existing explicit 152-block upper cover and general threshold-equality theorem this gives
`146 <= a_12 = b_12 <= 152`.

## 1. Degree and pair-link bookkeeping

Use the complement-free (12,6,5) covering reduction and the published small-cover gaps as in [the previous 144-block exclusion](tight-pair-obstruction-agent30.md). It suffices to exclude a 145-block family D: any smaller complement-free cover can be enlarged to 145 blocks by adding one block from unused complementary pairs. Each point has degree d_i >=70, since a point link containing S(4,5,11) forces |D|>=146 and a link of size 67--69 would contain that Steiner system. Every pair has degree at least 30 by covering incidence counting. Put e_i=d_i-70 >=0. Then sum e_i=30.

Call a pair low if its degree is 30+h for h in {0,1,2}. By the (10,4,3) small-cover gap, its residual 4-block family A contains the unique S(3,4,10), denoted A0, and h extra blocks. Partition D according to whether the two distinguished points are both included (A), just the first (B), just the second (C), or neither (E), deleting included distinguished points. Then |B|=40+e_i-h, |C|=40+e_j-h. A 5-set on the ten residual points is special if it contains an A0 block; exactly 180 are special, each containing exactly one A0 block. Every 6-block of E has exactly four special 5-facets, as proved in the previous manuscript (complement-freeness excludes the other type).

For a family B of m 5-blocks let s_B count special blocks. Let H_B be the number of the 180 non-A0 4-targets omitted, and R_B the total repeated incidences on those targets (multiplicity minus 1, summed over covered targets). Then H_B<=h and
`r_B=5m-s_B-(180-h)=h-H_B+R_B >=0`.
Analogously define r_C. All 180 special 5-targets must be covered by B,C,E. Consequently
`delta=s_B+s_C+4|E|-180 >=0`,
and delta is at least the number of common special blocks in B,C. Substitution of |E|=145-|A|-|B|-|C| gives the exact identity
`r_B+r_C+delta = e_i+e_j-4h.` (1)
Also r_B>=4m-(180-h), since each block contains at least four non-A0 targets. B and C cannot contain complementary 5-blocks.

## 2. Small exhaustive relative-cover lemmas

The self-contained [C++17 certificate](../sims/b12-near-tight-agent30.cpp), using the explicit S(3,4,10) from the previous proof, establishes:

* For 39<=m<=47, if H=0 and R<=3, then m=42 and R=0.
* For 38<=m<=47, if H<=2 and R<=2, then m=42, H=R=0.
* The exact 42-block families are a single orbit under the Steiner-system automorphism group. For a fixed representative F, no family C of 42<=m<=45 covers all 180 non-A0 targets, avoids the complements of F's blocks, and satisfies
  `R_C + |{special blocks in F intersect C}| <= m-38.` (2)

The search uses a bitset of unresolved targets and a bitset of admissible unused blocks. Pick an unresolved target with the fewest affordable candidate blocks. For the branch choosing the j-th candidate, exclude earlier candidates for that target; these branches partition all completions that cover it by the earliest chosen candidate. The remaining branch permanently omits that target, forbidding every candidate containing it, if the hole budget allows. A selected block costs the number of previously covered targets that it contains, and in the partner search also one for membership among F's special blocks. Cost only increases with further choices, so affordable-candidate pruning is sound. Once all targets are resolved, enumerate admissible redundant extensions within budget; the maximum-cardinality and minimum-cardinality prunings respectively use at most five newly covered targets and at least four total non-A0 incidences per block. No floating point arithmetic is used.

For the first two searches each tested family must contain a special block: its special count is 5m-180+H-R>0 throughout the ranges. Enumerating all 10! permutations of the points gives 1,440 automorphisms preserving A0, transitive on its 180 special 5-sets. Thus we can prescribe the representative special block with bitmask 31. The fixed exact representative F has orbit size 12; there are precisely two anchored exact 42-block families, hence exactly 2*180/30=12 in all (each has 30 special blocks). All are covered by the orbit of F.

Reproduce:
```sh
g++ -O3 -march=native -std=c++17 b12-near-tight-agent30.cpp -o check
./check automorphisms
./check near3
./check holes2
./check partner
```

Actual deterministic outputs:

| Mode | Nodes | Result |
|---|---:|---|
| automorphisms | all 10! permutations | 1,440 autos, special orbit 180, F orbit 12 |
| near3 | 8,934,331 | two anchored size-42 exact covers, no others |
| holes2 | 86,773,131 | two anchored size-42 exact covers, no others |
| partner | 14,281,199 | zero partners satisfying (2) |

## 3. Exclude all degree 70 and 71 points

For h=0, if e<=1 the first endpoint has r>=4 by the first lemma. For another endpoint e'=2, their sum <=3 is below r. For e' in 0..6 other than 2 both r values are >=4 and the sum <=7. For e'>=7 the incidence bound r'>=4e'-20 gives 4+r'>e+e'. So no pair of degree 30 touches e<=1.

For h=1 the first endpoint has m=39+e and r>=3 by the second lemma (since r>=R; if R<=2 then m would be 42). For e'=3 we have r'>=1: if r'=0, H=1,R=0, contradicted by that lemma. For all other e'<=7, r'>=3. Thus e+e'<4+r+r' in both cases. For e'>=8 use r'>=4e'-23 to get the same strict inequality. Hence no pair of degree 31 touches e<=1.

The sum of the eleven pair degrees at a point of excess e is 5(70+e)=350+5e, compared with 363 if they were all 33. At e=0 the deficit 13 is impossible from degree-32 pairs alone (at most eleven). At e=1 the deficit 8 requires at least eight degree-32 neighbours; by (1) with h=2 each has e'>=7, contradicting total excess 30. Therefore every e>=2.

## 4. A degree-72 point forces a high point with too many exact pair links

Now sum(e_i-2)=6, so e_i<=8 and there are at least six points with e=2.

At e=2 the pair-degree deficit is 3, hence at least one low pair. Degree 31 is impossible: h=1 gives m=41, r>=3. For e'=3 use r'>=1, for 2<=e'<=7 other than 3 use r'>=3, and for e'=8 use r'>=9 by incidence counting. In every case 2+e'<4+r+r'. Degree 32 is also impossible: h=2 gives m=40 and r>=3 by the second lemma, while (1) gives r<=2+e'-8<=2.

Thus e=2 has a degree-30 neighbour e'. If 2<=e'<=5, both sizes lie in 42..45. Since the budget in (1) is 2+e'<=7, at least one family is exact (non-exact families cost at least four by the first lemma), and the exact family has size 42. Relabel it to F using the single orbit. Its partner has m=40+e', taking e'=2 if both sizes equal 42. Equation (1) and the shared-special-block bound on delta force (2), impossible. So every e=2 point must have a degree-30 neighbour with e'>=6.

There can be at most one such high point v because sum(e_i-2)=6. Therefore v has at least six distinct degree-30 neighbours. Every 5-target containing any such pair has multiplicity exactly one: the 30 blocks through a pair provide exactly 120 incidences for the 120 required targets. Any multiply covered 5-target containing v must avoid all six neighbours, leaving at most binom(5,4)=5 possible targets, each with excess multiplicity at most 6 (seven possible 6-supersets). This gives total target excess at v <=30. But counting its incidences gives exactly 5d_v-binom(11,4)=20+5e_v>=50, contradiction.

This excludes 145 blocks and proves the candidate lower bound 146. No claim is made that the numerical threshold is exactly 146; the first unexcluded size is 146, where the point-link Steiner case becomes possible. The original Manas equality question is independently settled; this is a quantitative companion.
