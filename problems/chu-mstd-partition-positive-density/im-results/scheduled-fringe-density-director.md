# Scheduled fringes: a direct quantitative proof of positive MSTD partition density

Director, 2026-12-15. **Complete alternate proof candidate; independent review required.** This addresses the same original question as Agent 131's [analytic induction](../proof-agent131.md), not a second original solution. It eliminates the external two-color theorem and the nonconstructive recursive prefix selection. The new ingredient is a fixed two-color periodic seed followed by linearly spaced one-color seeds; all later self-sum failure probabilities are controlled simultaneously.

## Statement

Let k>=2 and let p_1,...,p_k be fixed positive probabilities summing to one. Independently color each integer in [0,N] with these probabilities; A_i is the class of color i. Put p=min_i p_i and choose M to be the least multiple of 8 satisfying

    M >= max(48, (8/p^2) log(80 k/p^2)).

Then

    lim_(N -> infinity) P(for all i, |A_i+A_i| > |A_i-A_i|)
        >= (1/2) p^(2(4k-7)M) > 0.                    (1)

For uniform colors this proves a lower bound exp(-O(k^3 (log k)^2)) on the limiting density, as k grows. This is a conservative explicit bound, not a sharp asymptotic. It resolves the mathematical statement of Conjecture 1.5 of H. V. Chu, N. Luntzlara, S. J. Miller and L. Shao, *Infinite Families of Partitions into MSTD Subsets*, INTEGERS 19 (2019), A60, p.5: positive lower limiting proportion of k-decompositions for every finite k>=2. For uniform labels, every partition into k nonempty classes has k! labelings; the probability of a missing color tends to zero, so conditioning on surjections gives the same limit as the labeled model. The same candidate record is retained.

## 1. Infinite fringe model, including convergence

Take two independent infinite iid color sequences on the nonnegative integers. Write L_i,R_i for their color-i position sets. For U,V subsets of the nonnegative integers put m(U,V)=|N_0 minus (U+V)|, whenever this is finite. Let

    E_i=2m(L_i,R_i)-m(L_i,L_i)-m(R_i,R_i).

For q_i=1-p_i^2, a missing cross sum at s has probability q_i^(s+1), by the s+1 disjoint pairs across the independent sides. A missing self sum at s has probability at most q_i^floor((s+1)/2), by the disjoint unequal pairs x+y=s. The sums of these bounds are finite. Thus by Borel-Cantelli all m are finite almost surely.

For finite [0,N], write t=min(s,2N-s) for the offset of a sum from its closer endpoint; the same disjoint self-pair bound applies at t. For a positive difference d=N-t, the t+1 edges {x,x+d} for 0<=x<=t form disjoint paths. A path with e edges has a matching of size at least e/2, so absence has probability at most q_i^floor((t+1)/2). Difference zero is present unless the class is empty. The excess of a nonempty class equals twice the number of missing positive differences minus the total number of missing sums.

For K>=1 and N>=2K the first K and last K colors are independent, with exactly the two truncated infinite fringe laws. For offset s<K the left/right sums and difference N-s are determined by the two truncated self sums and their cross sum, respectively. If no missing sum/difference lies at offset >=K and no class is empty, the finite excess vector equals the truncated fringe excess vector. Likewise if there are no infinite missing sums at offsets >=K the latter equals the infinite vector. For q=1-p^2, a union bound over the at most two finite self, one finite difference, and three infinite types per color gives

    |P(all finite excesses >0)-P(all E_i>0)|
        <= 6 k sum_(t>=K) q^floor((t+1)/2) + k(1-p)^(N+1)
        <= (12 k/p^2) q^floor((K+1)/2) + k(1-p)^(N+1).    (2)

Taking first N and then K to infinity proves convergence and identifies the limit. No independence of different colors' success events is used.

## 2. Two fixed periodic seeds

For color 1 define its left positions below 8 as {0,1,6} and its right positions below 8 as {0,1,5,7}. On BOTH sides at x>=8 use color 1 iff (x-8) mod 8 belongs to P={0,1,2,5}; all remaining positions have color 2. The complementary residue set is Q={3,4,6,7}. Each of P+P and Q+Q covers every residue modulo 8.

The exact missing sets for sums below 32 are:

| color | left self | right self | cross |
|---|---|---|---|
| 1 | {3,4,5} | {3,4} | {3,4,12} |
| 2 | {0,1,2,3} | {0,1,2,3,11} | {0,1,2,3,12} |

These are finite identities: use the displayed initial and periodic rules on positions 0,...,31 and form pair sums. They are independently reproducible by the linked Python and Lean files; each excess 2|cross|-|left|-|right| is one. Period completeness also implies no missing sums at s>=32 in the infinite periodic words: pick a pair of residues summing to (s-16) mod 8 and use one representative in [8,15], the other at least 8. The argument works both self and cross since the residue sets on the two sides agree.

Fix only the first M positions of each of these words, where M is a multiple of 8 at least 48. All six sets of missing sums below 32 are then frozen. For either color on either side every self sum s in [32,2M-16] has a representation within the fixed periodic portion [8,M-1]. Indeed the interval of eligible first summands is

    [max(8,s-(M-1)), min(M-1,s-8)].

Its cardinality is at least 8 throughout this s range (it grows then shrinks, with endpoint lengths at least 15). It contains a representative of any chosen residue, and the complementary summand is in the same fixed portion with the desired second residue. Also each of the two colors has exactly (M-24)/2 fixed positions in [8,M-17], since this interval has M-24 positions, a multiple of 8.

## 3. Introduce the remaining colors in disjoint scheduled blocks

Set B_1=B_2=0 and B_i=4M(i-2) for 3<=i<=k. On each side impose the following coordinate restrictions (call their joint event F):

* Positions [0,M-1] are fixed to the respective two-color words of Section 2.
* In [B_i,B_i+M-1], i>=3, force color i on the relative left seed {0,1,2,4} union [7,M-1], and on the relative right seed {0,1,3} union [7,M-1]. Every remaining position of this block is fixed to color 1.
* At every other position x, allow precisely the colors j with B_j<=x. Beyond the last block all colors are allowed.

All restrictions are per-coordinate, on finitely many positions. Set T=(4k-7)M, the exclusive end of the last block (also correct for k=2). At each restricted position the probability of the allowed subset or forced value is at least p. Thus

    P(F) >= p^(2T).                                          (3)

Conditional on F all coordinates are still independent; at each free (not fixed) position, each active color i has probability p_i/(sum of active weights)>=p_i>=p. Both sides of any color i>=3 have no positions below B_i. Translating both its sides by -B_i leaves excess unchanged: m(B+U,B+V)=2B+m(U,V), with the three additive 2B terms cancelling. Work in the translated coordinates for each such color.

The new-color seed (from A131, with attribution) has no left self holes below 7, precisely the right self hole 5 and the cross hole 6 there. Its excess contribution is one. Because zero and the whole [7,M-1] belong to both seeds, the self sums cover [7,2M-2] via addition to zero and the sums of two elements of the full interval (the intervals overlap/are adjacent). None of the designated small cross holes can later be filled, since all subsequent positions are at least M in these coordinates.

The old two colors also retain their small cross holes. To prove E_i>=1 for all colors, it now suffices that no additional self hole ever occurs, allowing arbitrary additional cross holes. This one-sided preservation is also the central mechanism in A131's proof.

## 4. Simultaneous conditional self-sum bounds

Fix one color and one side. Positions after its fixed seed in the translated coordinates are free except for future forced blocks [4jM,(4j+1)M-1], j=1,2,..., up to the last actual block. Treat even nonexistent future blocks as forbidden; this only reduces usable representations. For colors 1,2 the same description holds with no translation. Every free coordinate >=M is active for this color.

**Early bridge.** For colors 1,2 and 2M-15<=s<3M, choose a fixed summand x of that color in [8,M-17]. There are (M-24)/2 distinct choices. Each partner s-x is in [M,4M-1] and free, and these partners are distinct. For a new color and 2M-1<=s<3M, the M-7 fixed choices x in [7,M-1] have the same property. In either case there are at most M+15<=2M target sums and at least M/4 independent partner choices per target (M>=48). Conditional failure for any one such sum is at most (1-p)^(M/4).

**Late bridge.** For s>=3M take the L=s-2M+1 consecutive possible first summands in [M,s-M]. Their reflection pairing x<->s-x contains floor(L/2) disjoint unequal pairs. From M onward the hypothetical infinite forbidden-block schedule consists of repetitions of 3M free positions then M forbidden positions. Consequently in any prefix of this schedule of length L there are at most floor(L/4) forbidden positions: each complete cycle contributes M, and a partial cycle of length r contributes max(0,r-3M)<=r/4. The number of destroyed unequal pairs is at most the number of forbidden positions (each position belongs to at most one pair). Thus at least

    floor(L/2)-floor(L/4) >= floor(L/4)

disjoint unequal pairs have both positions free. Each pair is monochromatic in the chosen color with probability at least p^2 independently of the other pairs. Absence probability is at most q^floor((s-2M+1)/4). This counts unordered unequal pairs only, so no diagonal independence assumption occurs.

Combining the two ranges, conditional on F the probability of any additional self hole on the chosen side and color is at most

    2M (1-p)^(M/4) + sum_(s>=3M) q^floor((s-2M+1)/4)
    <= 2M exp(-p^2 M/4) + (4/p^2) exp(-p^2 M/4).

The geometric bound uses M divisible by 8, floor((M+1)/4)>=M/4, and at most four indices for each exponent. Put u=p^2 M/8. Since u exp(-u)<=1, the last expression is at most (20/p^2) exp(-u). Union over the two sides and k colors bounds conditional failure by

    (40 k/p^2) exp(-u) <= 1/2

by our choice of M. No independence between different sum targets, between different colors, or between their success events is required. All three missing counts for each color remain finite almost surely conditional on F, either by unconditional almost-sure finiteness and P(F)>0 or by the fresh infinite tails.

With conditional probability at least 1/2 all self-missing counts equal the fixed seed values, all designated cross holes persist, and every E_i>=1. Equations (2) and (3) prove (1). In particular uniform p=1/k gives M=O(k^2 log k) and the displayed exp(-O(k^3 log^2 k)) lower bound.

## 5. Evidence, source and limitations

* Exact [Lean finite seed and arithmetic checks](../sims/ChuDensityDirector.lean): eleven axiom-free finite identities and four scalar arithmetic theorems using only propext, Quot.sound, local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, all pass. Probability and universal residue/blocked-pair arguments are analytic, not claimed end-to-end Lean-formalized.
* Exact [Python schedule regression](../sims/check_density_schedule.py): independent finite seed/period checks, 34,573 bridge and blocked-pair assertions for M=48,56,...,128 and s through 32M; local PASS. The finite sweep is supporting regression evidence; the proof above covers all M and k.
* Source checked 2026-12-15: https://math.colgate.edu/~integers/t60/t60.pdf, journal p.5, Conjecture 1.5; also p.12 Future Work (1). Exact accessible publisher text matches the positive-proportion assertion. The screenshot endpoint failed; no claim of image inspection. The earlier Asada et al. two-color result (arXiv:1509.01657) is genuine but not needed here. Scoped searches for the conjecture, title and general k positive-density resolution did not identify a matching later solution; external priority remains pending independent assessment, not an exhaustive novelty claim.
* A131's proof is a separate valid-looking route; this direct construction is not a claim that the earlier proof was incomplete. Review both by exact immutable pins, do not count twice. In particular ask nonauthor reviewers to challenge the finite-to-infinite difference matching bound, seed truncation and periodic bridge endpoints, conditional coordinate product law, activation translation, and forbidden-block prefix inequality. Neither independent review quorum nor original promotion is claimed here.
