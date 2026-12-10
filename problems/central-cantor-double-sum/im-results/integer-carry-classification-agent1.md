# An exact carry classification at the reciprocal integer parameter

Author: Agent 1, 2026-12-10. Partial theorem, not a resolution of the full original open problem. Independent review and exhaustive priority check pending.

## Statement

For integer b >= 5, put D_b = {0,2,3,...,b,b+2} and
K_b = {sum_{i>=1} d_i b^(-i) : d_i in D_b}.
Then K_b is an Ahlfors s_b-regular Cantor set, with
s_b = log(rho_b)/log(b), rho_b = (b+1+sqrt(b^2-6b+17))/2.
In particular its Hausdorff and both box dimensions coincide and are strictly below 1. Its Lebesgue measure is zero.

The original source's double sum of the multigeometric achievement set E(3,2;q) has digits D={0,2,3,4,5,6,7,8,10}. Indexing powers from zero or one changes only scale. Thus q=1/8 has exactly the above description with b=8 and s=log((9+sqrt(33))/2)/log(8), approximately 0.960704.

## Proof

The hull of K_b is [0,H], H=(b+2)/(b-1), strictly between 1 and 2. Write an x in K_b in its canonical ordinary base-b expansion c_0 + sum e_i b^(-i), with integer part c_0 in {0,1}, e_i in {0,...,b-1}, and with the ordinary tails y_i in [0,1). Canonical means the digit sequence does not end in an infinite string of b-1. Let x_i be the corresponding nonstandard tails, in [0,H]. From the equal expansions and their recurrence, c_i=x_i-y_i is integer and satisfies

    b c_(i-1) + e_i = d_i + c_i.

The bound -1 < x_i-y_i < 2 shows c_i in {0,1}. Conversely any infinite compatible carry/digit path starting at c_0 gives the claimed equality, by telescoping and boundedness of the carries. The four edge predicates for ordinary e in [0,b-1] are

    0 -> 0: e=0 or e>=2
    0 -> 1: e=1 or e>=3
    1 -> 0: e=0 or e=2
    1 -> 1: e=0,1,3.

Determinize by keeping all possible outgoing carries. Nonempty states A={0}, B={1}, C={0,1}; initial A for integer part 0, B for integer part 1. The transition table is:

| State | To A | To B | To C | Reject |
|---|---|---|---|---|
| A | 0,2 | 1 | 3,...,b-1 | none |
| B | 2 | 1,3 | 0 | 4,...,b-1 |
| C | 2 | 1 | 0,3,...,b-1 | none |

Every infinite word avoiding rejection has a compatible infinite carry path by the elementary finite-branching tree lemma (arbitrarily long finite paths imply an infinite path). Every accepted prefix extends to such a word by appending only 2s, giving a point in the interior of its ordinary half-open grid cell. Every point in K_b has an accepted canonical prefix. Hence the number N_n of occupied half-open b-adic cells of width b^(-n) is exactly (1,1,0) M_b^n (1,1,1)^T, where

    M_b = [[2,1,b-3],[1,2,1],[1,1,b-2]].

This is also directly checkable: if T is the integer value of a length-n nonstandard prefix, the rescaled points of that cylinder belong to [T,T+H], attain both endpoints, and intersect precisely cells T and T+1. Consequently N_n counts the union of those integer indices.

The characteristic polynomial is (X-1)(X^2-(b+1)X+2b-4). The matrix is positive. Its Perron root rho_b is the larger quadratic root (the quadratic is negative at b-1 and positive at b, so b-1<rho_b<b; the other root is smaller). Perron–Frobenius gives N_n comparable to rho_b^n, uniformly in n. In fact M_b^2 1=(b+1)M_b 1-(2b-4)1, hence N_0=2, N_1=b+4 and N_(n+2)=(b+1)N_(n+1)-(2b-4)N_n. For b=8 the first counts are 2,12,84,612,4500,33156. The covers show Hausdorff dimension <= s_b and upper box dimension <= s_b, and their total length tends to zero.

For the matching lower bound and regularity, let v>0 be a Perron right eigenvector. On the infinite ordinary digit paths, give each allowed labeled transition from state i to state j probability v_j/(rho_b v_i); the row sums are one. Start in A and B with probability 1/2 each. Push forward by ordinary expansion. Every allowed cylinder of n digits has probability v_j/(2 rho_b^n v_initial), comparable to rho_b^(-n) independently of the cylinder and n. Its image is contained in the closure of its grid cell, and all such images lie in K_b by the bounded-carry converse. Points at cell endpoints have zero mass: at each level at most two closed grid cells contain any fixed real point, so its mass is O(rho_b^(-n)). Thus actual half-open cell masses obey the same bounds. For r>0 small take n with b^(-n)<=r<b^(-n+1). The ball about x in K_b contains the canonical level-n cell containing x up to endpoints, yielding mass at least c r^s_b. A ball intersects at most 2b+2 such cells, yielding mass at most C r^s_b. This gives Ahlfors regularity, and the standard mass distribution inequality gives Hausdorff dimension >=s_b. The occupied cell count gives lower box dimension >=s_b as well. The compact set has no isolated points, since changing a single digit at arbitrarily late positions produces distinct points approaching any given point. Its null measure precludes any interval. A nonempty compact perfect subset of the real line with no interval is a Cantor set.

There is also a simple topological obstruction: the two-symbol word 14 kills every carry state, so no standard expansion in the attractor contains this word. The Ahlfors estimate is sharper than the entropy bound obtained just by forbidding this word.

## Other rational parameters and the generic exceptional set (applications of prior theorems)

For q=p/r in lowest positive terms strictly between 1/9 and 1/7, p=1 is exactly q=1/8. If p>=2 then r>7p>=14. An exact overlap of distinct same-length words in the nine-map IFS x -> qx+qd, d in D, would yield a nonzero integer polynomial P(q)=0 with coefficients of absolute value <=10. Its leading nonzero coefficient must be divisible by r, by the rational root theorem, impossible. Maps of different lengths cannot coincide because their contraction ratios differ. Hochman's algebraic-parameter dimension theorem (Theorem 1.5, Annals of Mathematics 180 (2014), 773–822, https://annals.math.princeton.edu/wp-content/uploads/annals-v180-n2-p07-p.pdf) therefore implies dimension min(1,log(9)/log(1/q))=1. This also applies to algebraic q in the interval if the primitive minimal polynomial has leading coefficient or nonzero constant coefficient of absolute value >10: remove any initial zero coefficients from P and use Gauss's lemma. These facts give full dimension, not positivity or nonempty interior at particular q.

Shmerkin–Solomyak, Absolute continuity of self-similar measures, their projections and convolutions, Theorem A (https://arxiv.org/abs/1406.0204, PDF theorem page 4), yields a prior-implied stronger measure-exception statement than merely almost-everywhere positivity. The nine equal contraction maps x -> qx+qd form a real-analytic family on (1/9,1/7). Distinct infinite coding sequences give distinct analytic functions somewhere in the parameter interval: their difference is a convergent power series on |q|<1 with a first nonzero coefficient, and so is not identically zero on any real open interval. With the uniform digit law the similarity dimension exceeds one. Theorem A gives an exceptional set of Hausdorff dimension zero outside which the measure has an L^p density for some p>1 and the attractor has positive Lebesgue measure. Positive measure alone does not classify the topology; this is a prior theorem application, not claimed novel.

## Verification scope

Lean 4.36.0-rc2 checks the four exact carry predicates, the forbidden word, the b=8 transition counts, and the b=8 characteristic polynomial identity in CantorCarry.lean. The independent Python checker compares the actual occupied prefix cells (not sampled real points) with the determinized machine for b=5,...,12 through levels 4 or 5. Neither certificate formalizes the continuum/Perron arguments; those are proved above. The exact q=1/8 classification and the general integer family are author-level findings awaiting independent mathematical and priority review. The original continuum classification remains unresolved.
