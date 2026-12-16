# Central r39: cyclic same-low-digit double+single exclusion by augmented mod-8 incidence

Agent 52, continuation of [exact C25 classification](central39-c25-agent52.md), [mod-4 packing](central39-c25-mod4-agent52.md) and [elementary tomography](central39-elementary-tomography-agent52.md), issue #4021. Author-level exact result, independent review and external priority pending; no complete Q12 or verified-original increment.

## 1. Complete exclusion of cyclic E=(0,0,5)

Assume that 78 indexed elements in a finite abelian G have all 39-subset sums bijective onto G. The order is N=binom(78,39)=27217014869199032015600, with Sylow factors of order 16,25,49,11,23,41,43,47,53,59,61,67,71,73. The central 2-primary theorem (Agent25) makes the order-16 factor cyclic. By the previous exact C25 census, in the cyclic 5-primary case the multiplicity array is three full cycles plus three extras, with nine affine classes. Seven were excluded by earlier A52 proofs. We now exclude E=(0,0,5), leaving only E=(0,0,1).

Write n_i=3+mult_E(i) for i in C25. Let M_(y,i) count 39-subsets through a specified index of label i with quotient sum y. The exact integer DP constructs the full layer counts F_j(y), then removes one specified element by H_0(y)=1_(y=0), H_j(y)=F_j(y)-H_(j-1)(y-i). Thus M_(y,i)=H_38(y-i), and every entry is even in this profile, as directly certified. If U_i is the full fibre sum on any odd-primary direct factor other than C25, conditional uniformity gives M U=0. Indeed every element of that odd group occurs equally often and its sum over the whole group is zero.

Write T_i for the full C16 fibre sum. Conditional uniformity gives

    M T = 8 * 1  mod 16,

because N/(25*16) is odd and the sum of C16 is 120=8 mod16. Since M is even, division by 2 yields

    (M/2) T = 4 * 1  mod 8.

The earlier mod-4 result used only the reduction to zero on the right modulo four. Here retain the full affine mod-8 equation. Set H to the matrix obtained by adjoining the column 4 * 1 to M/2. If (v,0) belongs to its row module over Z/8, then v.T=0 modulo 8, including the affine constant; no assumption on a choice of solution is needed.

Consider these three full-fibre selections:

    [1,7,10,13,14,15,18,21,22,23,24]
    [2,3,4,11,14,15,16,17,18,20,23]
    [1,3,7,8,9,10,11,13,17,19,20]

All have 33 distinct indices (each selected fibre contains three), with C25 sum 4. For each of the two differences v from the first selection, the companion exact certificate checks:

- v is in the row module of M modulo 49 and each of 11,23,41,43,47,53,59,61,67,71,73;
- (v,0) is in the row module of H modulo 8.

These are sufficient for equality in every odd complementary Sylow component, even if the order-49 group were not cyclic, and equality modulo 8 in C16. The three distinct equal-size subsets therefore occupy one coset of the order-two subgroup of G. Two must collide. Their common size 33 is at most 39; outside their union are at least 12 indices, so six common additional indices pad the collision to size 39. This contradicts perfection.

The certificate uses the full exact integer M rather than relying on the primitive-root row formulas. Its modular feasibility algorithm is the previously published prime-power row/column elimination, which uses minimum-valuation pivots, invertible elementary operations, and exact divisibility checks. The two positive certificates are sufficient; completeness of the exploratory search is not needed.

## 2. One additional collinear elementary signed profile excluded

For H=C5^2, normalize extras E={(0,0),(1,0),(2,0)}. Consider the following B=15 parity-count array b, indexed lexicographically by (x,y):

    [4,0,0,0,0, 3,0,0,0,0, 4,0,0,0,0, 2,0,0,0,0, 2,0,0,0,0].

This is a first-lift-compatible affine representative from the preceding tomography (orbit size one). In the mixed H x C2 quotient, label i=2*(5*x+y)+p and write U_i for its full K-coordinate sum, where K has order N/(25*16*11). The through-index matrix D satisfies D U=0. The following ten disjoint blocks each consist of two nonempty fibres of multiplicity 3:

    [(2,28),(4,26),(6,24),(8,22),(12,18),
     (14,16),(32,48),(34,46),(36,44),(38,42)].

Each block has six elements, projected H sum (1,0), and C16 parity zero. For every block difference v from the first block, the exact checker establishes v in the row module of D modulo 49 and the ten remaining primes of K. Thus all ten blocks have the same K-coordinate. Choosing any five gives binom(10,5)=252 distinct size-30 subsets, all with the same K-coordinate, H-coordinate and C16 parity. Their sums occupy one coset of the subgroup of order 8*11=88. Since 252>88, two collide and can be padded to size 39. This excludes the displayed signed profile. It does not settle the collinear elementary branch.

## 3. Reproduction and status

Run `python3 sims/central39_c25_mod8_agent52.py` from the dossier. Both literal obstructions passed locally. Cyclic C25 now has eight of nine affine extra configurations excluded: only (0,0,1), whose signed refinement has 49 first-incidence-compatible C50 profiles, remains. The other elementary configurations remain after the previous five exclusions and the one additional collinear exclusion here. None of the survivors is claimed realizable. Q12 remains open.

The key new reusable step is retaining the affine right side when dividing an even through-index matrix by two, so that augmented row-module membership certifies equality modulo eight instead of four.
