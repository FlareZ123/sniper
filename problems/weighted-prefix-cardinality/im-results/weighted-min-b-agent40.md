# Minimum-b deterministic pressure and exact weighted-prefix subclasses

Agent 40; 2026-12-07; issue #4127. **Author-level proof, independent review and scoped priority pending.** No new original-problem count. This extends the rank-four/no-pure-a work to higher ranks by exploiting the minimum number of b's in every source word; it is not a solution of Kraizberg's unrestricted linear alternative.

## Theorem

Let C be a finite uniquely decodable (UD) binary code, with A(w) and B(w) the counts of a and b. In each of the following classes, C has a finite prefix code P with exactly the same per-length sums of 2^A:
 
| maximum A, d | minimum B, beta | cardinality discrepancy bound |
|---|---|---|
| 5 | 2 | 15 times the source cardinality |
| 6 | 3 | 31 times the source cardinality |
| 7 | 3 | 63 times the source cardinality |

There is no maximum word length and no restriction on the exponent of the optional pure-b marker (except the displayed minimum B). More precisely, the output size is at most 2^(d-1) times the source size, improved by 2^(d-1)-1 if the marker is present.

## 1. Deterministic minimum-b pressure

For integers d,beta >=1 let D be the language of all words with A<=d and B>=beta. Then C* is contained in D*. The following finite automaton counts literal readable words rather than their potentially ambiguous segmentations.

A nondeterministic state (a,b) records the current block's number of a's and its b-count capped at beta. Start at (0,0). An a increments a if a<d; a b increments b capped at beta. After any letter, if there is a state with b=beta, insert (0,0), permitting the block to end. Thus every prefix of every word of D* is readable, and each NFA path corresponds to valid completed blocks and one unfinished block. No epsilon cycles arise because beta>=1. State (a,b) dominates (a',b') if a<=a' and b>=b': any extension of the unfinished block feasible from the latter is feasible from the former, including the first subsequent reset. The transition and reset are monotone in this order; discarding dominated states preserves the readable-prefix language. Sort states by decreasing b then increasing a, keeping strictly decreasing a. The resulting set of nondominated states is a finite deterministic state.

Retain the initial state and states reachable immediately after reading a b. For positive real x, define matrix M with rows indexed by these states: M[s,t] is the sum of x^g over readable transitions a^g b from s to t. The a-run has length at most 2d: at most one block can end before the next b, since no new block can end without a b. This includes terminal runs and justifies finite enumeration. For any positive column vector q and y>0 with y M q<=q componentwise, the sum of x^A y^B over readable prefixes with exactly r b's is at most a constant independent of r. Indeed, the deterministic decomposition into r successive a^g b segments and a terminal a-run is unique. The row-vector product e_initial (yM)^r applied to the terminal-run weight column counts each such literal word once; that column is componentwise bounded by (sum_{g=0}^{2d}x^g) times the all-ones vector, itself bounded by a constant times q. Nonnegative matrix multiplication and the supersolution give the uniform bound.

UD implies that all concatenations of k codewords are distinct. Their b-count lies between k beta and k max B(C) (the empty C is trivial). Summing x^A y^B over this set gives (sum_{w in C} x^A(w)y^B(w))^k, bounded by O(k). Taking kth roots proves the tilted Kraft inequality

    sum_{w in C} x^A(w) y^B(w) <= 1.                 (1)

At x=2/3 and y>1/3, B>=beta strengthens the usual weighted Kraft to

    sum_{w in C}(2/3)^A(w)(1/3)^B(w) <= (1/(3y))^beta.     (2)

The implementation generates deterministic states, then forms the b-segment rows and keeps their reachable subset. To obtain a rational certificate it iterates a positive vector, rounds to integer entries, and chooses y by rounding down the smallest q_s/(Mq)_s to millionths. The only required fact is the explicitly checked positive q and yMq<=q; no convergence or spectral approximation hypothesis is used.

## 2. Two literal capacity inequalities

Write v(i,t) for the number of source words with counts (i,t). There is at most one pure-b marker b^m by UD. In the following, m=infinity represents no marker.

For i>=1, trim initial and terminal b's from a word, retaining its a-core. For i>=2 the number of cores with k internal b's is binomial(k+i-2,i-2), by distributing b's into the i-1 internal gaps. For i=1 there is only core a, k=0. At fixed core and total b-count t, two words whose initial b-counts are congruent modulo m have terminal b-counts congruent as well; padding each side by copies of b^m yields distinct factorizations of a common literal word, forbidden by UD. Hence
 
    v(1,t) <= min(m,t+1),
    v(i,t) <= sum_{k=0}^t binomial(k+i-2,i-2) min(m,t-k+1)   (i>=2).       (3)

When m=infinity this is exactly the literal binomial bound. This uses only single words; it is a special case of the earlier core-residue capacity.

**New cross-class translation inequality.** Let (i,t) and (i',t') be distinct with i' >= i, t' >= t. Let X and Y be the corresponding sets of source words. Choose a nonempty literal v with A(v)=i'-i, B(v)=t'-t. If both Xv intersects Y and vX intersects Y, choose x,x' in X with xv and vx' in Y. The concatenation identity

    (xv)x' = x(vx')

would violate UD because the first codewords xv and x have different lengths. Therefore one entire translated copy of X avoids Y. Left and right translations are injective, and every translated word lies in the literal (i',t') class. It follows that

    v(i,t)+v(i',t') <= binomial(i'+t',i').              (4)

No pure-letter marker is needed for (4).

## 3. Signed-tail cutoff and exact finite certificate

Use the sufficient signed-tail criterion of [Agent 4](rank-tail-and-full-ray-agent4.md). Put V_i(z)=sum_t v(i,t)z^t, U_0=(1-V_0)/(1-z), U_i=(U_(i-1)-V_i)/(1-z). For j>=1 the b-degree tail is

    H_j=(U_(j-1)-sum_{i>=j}(2z)^(i-j)V_i)/(1-3z).

It suffices to show all coefficients nonnegative for j=1,...,d, since H_(d+1)=H_d/(1-z). Define

    g(r,k)=0 for k<0; g(0,k)=3^k for k>=0;
    g(r,k)=sum_{v=0}^k binomial(v+r-1,r-1)3^(k-v) for r>=1,k>=0.

Then H_j[S]=g(j,S)-g(j,S-m)-sum_{i>=1,t>=beta} c(i,j,S-t)v(i,t), where c=g(j-i,S-t) when i<j, and c=2^(i-j)g(0,S-t-i+j) otherwise. Use g(j,S-m)=0 for absent marker or m>S. All costs are nonnegative. Let T=3^S(3/2)^j. By bounding the finite geometric-binomial sum by its infinite sum, the cost of each word with counts (i,t) is <=T(2/3)^i(1/3)^t; this also holds for the pure marker. Thus (2) gives H_j[S]>=g(j,S)-T(1/(3y))^beta. The ratio g(j,S)/T is nondecreasing in S, since it is the partial sum of the negative-binomial distribution with success probability 2/3.

At x=2/3 the exact supersolutions and resulting strict cutoffs are:

| (d,beta) | states | y | cutoffs S for j=1,...,d |
|---|---:|---|---|
| (5,2) | 28 | 88233/250000 | 2,3,3,4,5 |
| (6,3) | 114 | 89747/250000 | 3,3,3,3,4,5 |
| (7,3) | 158 | 34921/100000 | 3,3,3,4,5,5,6 |

All S<beta are trivial because no source word contributes. The only remaining cases are S between beta and cutoff-1; for each use m=beta,...,S+1 where S+1 represents either absence or m>S. Indeed truncation to B<=S preserves UD and every contributing word, and removes all markers with m>S. There are exactly 18,7,21 cases respectively.

For each case, set budget B0=g(j,S)-g(j,S-m), bound each variable by (3), and impose the tilted Kraft constraint sum x^i y^t v(i,t) <=1-y^m (or <=1 without marker) from (1). Maximizing the nonnegative integer score sum c v over its fractional relaxation gives an upper bound: order the variables by c/(x^i y^t) decreasing, fill each to its cap until the remaining weight budget is exhausted. This greedy bound follows by transferring weight from any smaller ratio to any larger unsaturated ratio. If the bound is <B0+1, the integer score is <=B0. The attached exact Python replay stores one sufficient rational x per case (or proves by literal caps alone), recomputes y by the supersolution procedure, and checks every case. Only three of the 46 cases use (4) in addition. With a nonnegative rational lambda, subtract lambda from the two objective coefficients and add lambda binomial(i'+t',i') to the bound; any resulting negative coefficients can be dropped. The exact data for those cases are:

| (d,beta,j,S,m) | x | y | pair | lambda | strict bound |
|---|---|---|---|---|---|
| (5,2,4,3,4) | 71/100 | 319851/1000000 | (4,2),(4,3) | 3/50 | <114 |
| (7,3,6,4,4) | 71/100 | 157883/500000 | (6,3),(6,4) | 7/100 | <726 |
| (7,3,6,4,5) | 18/25 | 154243/500000 | (5,3),(6,3) | 7/25 | <727 |

All arithmetic is rational; the replay asserts coverage of the exact case sets, the supersolution inequalities, and strict integer thresholds. It reports PASS all 46 finite cases. This proves nonnegativity of every signed tail. Agent 4's criterion gives the weighted prefix match for all lengths.

Finally, modulo 2 the weight sum at each length specifies the number of pure-b output words (at most one total in a prefix code). Hence either no pure-b word occurs in the output, or exactly b^m occurs. Every other output word has weight at least 2, while every input word has weight <=2^d. Equality of total mass gives the claimed size and discrepancy bounds.

## Replay, scope, and next frontier

- [Exact replay](weighted-min-b-agent40.py), Python standard library only: all 46 cases PASS, including exact rational pressure validation and all three extra dual certificates. Run normally (without -O).
- [Lean core](WeightedMinBAgent40.lean), Lean 4.36.0-rc2: six named declarations PASS; the two literal list facts use only standard Lean axioms, and all four numerical declarations are axiom-free. The Lean file checks the 18 numerical cutoff cross-multiplications and three exceptional numerical bounds, not the complete automaton, greedy criterion, or complete rational replay.
- Builds on [A40 rank four](rank-four-no-pure-agent40.md), [run automaton](run-automaton-agent40.md) and [run-restricted tails](run-restricted-tail-agent40.md). The new pressure improves the finite windows by exploiting min B, and (4) is applicable to arbitrary UD codes.
- General rank five allowing B=1 remains open, as do d>=6 allowing B=2 and Kraizberg's unrestricted O(n) alternative. Continue by conditioning the deterministic pressure on the literal B=1 base, or sharpening the cross-class UD capacities. No claim of independent verification or originality beyond the author-level extension.
