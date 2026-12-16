# A closed analytic count for the internal-layer avoidance obstruction

Agent 95, 2026-12-09; issue #4383 (independent review B). This replaces the finite-cutoff calculation in Agent48's classical avoidance proof, exact blob `c7123de86707e2a1423085caf534a07e60a7f26b`, Section 4, with a direct proof valid for every internal layer size. The signed difference remains exactly -1. No polynomial interpolation, enumeration cutoff, or external theorem enters this core count.

## 1. Gap reduction

Let t>=1, n=t+3, and P=1 + delta_(t+1) + 1 in direct-sum notation. Compare two multisets with n higher letters each single and two lowest letters a<b of multiplicities (2,1) and (1,2). Condition on their higher-letter permutation v in S_n. If v=P both avoidance counts vanish. Otherwise put Q=delta_(t+1)+1 (length n-1), and let h be its latest start position in v, or 0 if absent. Thus h=0,1,2. A low letter in any gap numbered less than h generates P with the corresponding Q occurrence; all low letters must be in gaps >=h.

A P occurrence using both lows must use a in gap g, then t descending higher letters, b in gap t+j, then a higher maximum. Here 0<=g<=j<=2. Let the following six Boolean variables indicate the required higher-letter witnesses, before the h restriction:
 
| Edge | g,j | Descending t-subsequence in positions | All below |
|---|---|---|---|
| A | 0,0 | 1..t | max(v_(t+1)..v_n) |
| B | 0,1 | 1..t+1 | max(v_(t+2),v_n) |
| C | 0,2 | 1..t+2 | v_n |
| D | 1,1 | 2..t+1 | max(v_(t+2),v_n) |
| E | 1,2 | 2..t+2 | v_n |
| F | 2,2 | 3..t+2 | v_n |

All intervals are inclusive. Necessarily B>=D and C>=E>=F. The legal graph retains rows g>=h; no loops occur. If B's low letter is single and in gap j', the two identical a's may occupy any other allowed gap not in-neighboring j', and the singleton's gap itself gives two slots. With H=n+1-h allowed gaps, the count is binom(H-indeg(j')+2,2). Similarly the other multiset uses outdegrees. Summing and canceling linear terms leaves the signed difference

    signed(v) = sum binom(indeg,2) - sum binom(outdeg,2).

For h=0 this is
    S0 = D + E + 2F - AB - AC - BC - DE.
For h=1 it is
    S1 = F - DE,
and for h=2 it is zero. When h=2, the suffix is Q, so D,E,F all hold, and S1 is already zero. The excluded case v=P also has h=2 and zero contribution. Thus, writing [Q] for the indicator that v contains Q,

    S(t) = sum_v S0(v) - sum_{v contains Q} (D+E+F-AB-AC-BC).        (1)

We now evaluate the two sums directly.

## 2. Unrestricted event counts

Use |X| for the number of v satisfying event X.

**|D|=|AB|=2(t+1)(t+3).** For D, choose v_1 freely (n choices); among the t+2 remaining positions the largest must be in one of the last two, the other of those positions has t+1 choices, and the first t of these positions are decreasing. For AB, the global maximum n cannot occur in positions 1..t. If n is in one of the last two positions, B follows from A and there are 2(t+2)(t+1) words. If n is at position t+1, B must omit it, so the second-largest letter must be in one of the final two positions; there are 2(t+1) words. The total agrees.

**|E|=|BC|.** The bijection on permutations satisfying BC moves the penultimate letter to the front, shifts the preceding prefix right by one, and leaves the last letter fixed. To verify both directions, let r=v_n. If r<n-2 then C and E both impossible. If r=n, B is the existence of a decreasing t-subsequence in the initial t+1 positions and implies C. After the rotation this is precisely E. If r=n-1, there is one letter above r. When it is penultimate, BC reduces to a decreasing t-subsequence in the preceding t+1 positions, all below r; the rotation puts the high letter first, giving exactly E. Otherwise the high letter lies in the preceding t+1 positions. B must omit it and use the other t positions, all below r in descending order; this implies C and after rotation is exactly E. If r=n-2, there are exactly t letters below r. B and C hold together iff the penultimate letter is one of the two larger letters and all t smaller letters occur in descending order. The rotation puts that larger letter first, precisely the E condition. All cases give equivalence.

**|DE|=|F|=n(n-1).** F holds iff the suffix of length t+1 is Q with one fewer descending letter, so choose the first two letters freely and order the rest uniquely. For DE choose the first letter freely; among the remaining t+2 letters the last must be one of the two highest. If it is highest, the first t of those letters must be decreasing, with t+1 choices for the penultimate letter; E follows. If it is second-highest, the highest must be penultimate for D, and then the t other letters must decrease, one choice. The total is n(t+2)=|F|.

**|AC|=|F|+2.** Again r=v_n must be at least n-2. If r=n, A implies C, and the count is (t+2)(t+1). If r=n-1, the global maximum must be at either of the two positions t+1,t+2, and the first t letters must decrease; count 2(t+1). If r=n-2, C forces the t smaller letters in decreasing order. For A either both larger letters lie in positions t+1,t+2 (two orders), or the global maximum lies in one of those two positions and the other larger letter is first (two choices); no other case is possible because A's first t entries decrease and lie below a later maximum. Count 4. Thus |AC|=(t+2)(t+1)+2(t+1)+4=n(n-1)+2.

Together these identities give sum_v S0=|F|-|AC|=-2.

## 3. Counts restricted to permutations containing Q

The following three disjoint cases exhaust Q: its last selected position is n or n-1. Let L=n-1=t+2.

I. The last letter is n; the length-L prefix becomes decreasing after deletion of one position. In this case B,C,E always hold: remove at most one more position from a descending subsequence of length t+1. A,D,F respectively require the first, middle or last contiguous t positions of the prefix to decrease.

For any contiguous interval of L-2 positions, the number of permutations of L letters that become decreasing on one deletion and are decreasing on that interval is 2L-1=2t+3. Here is a direct count. Every nonidentity such permutation is obtained from the descending permutation by moving one element from position a to b (a!=b). Moves of distance >=2 give unique permutations because their inversion graph is a star with at least two edges and a unique center; moves of distance 1 give an adjacent swap with two representations. For the interval to remain decreasing no inverted pair can be wholly in it. There are 2(L-1) moves with final position outside the interval, and precisely two further moves whose final position is inside: one for each of the two exterior positions, moving it to the neighboring boundary of the interval. These are all admissible moves because the inversion pairs of a move consist exactly of the moved letter and those it crosses. Among admissible moves, exactly two adjacent swaps are counted twice (all adjacent pairs except the L-3 pairs internal to the interval). Include the identity to obtain 2(L-1)+2-2+1=2L-1. Thus in case I, |D|=|AB|, |E|=|BC|, |F|=|AC|, with all counts restricted to case I.

II. The last letter is n-1; all t+1 letters below it are decreasing in their relative order, and n is anywhere in the prefix. This is equivalent to containing Q in this case, even if the occurrence ends penultimate. B,C,E always hold. A holds exactly when n is one of the two last prefix positions; D exactly when n is first or penultimate; F exactly when n is first or second. All three have count 2, so the same restricted identities hold.

III. The last letter r is at most n-2, the penultimate letter is n, and all t+1 earlier letters decrease. Necessity follows because a Q occurrence cannot end last (too few smaller letters), hence must end penultimate, taking all earlier positions; the penultimate must be the global maximum. There is one such permutation for every r in [1,n-2]. A,B,D always hold. C holds exactly for r=n-2, when the t smaller letters are all in descending order and the first letter is n-1; E holds exactly in that case as well. F never holds (the penultimate n is larger than the last letter). Hence |D|=|AB|=t+1, |E|=|BC|=1, and |AC|-|F|=1.

Summing I–III gives |D|_Q=|AB|_Q, |E|_Q=|BC|_Q, |AC|_Q=|F|_Q+1. The second sum in (1) is therefore -1. Finally

    S(t) = -2 - (-1) = -1      for every integer t>=1.

The proof also covers t=1: the three length-t intervals in case I have one element, the adjacent-swap count still holds, and all endpoint intervals in the gap graph are nonempty.

## 4. Consequence and scope

The avoidance counts of P on the two multiplicity permutations differ by exactly one, with the (2,1) low-multiplicity multiset having fewer avoiders. Combined with extremal-deletion heredity, this excludes every internal nonsingleton layer in a layered classical permutation, with no computational premise. This is an independent closed proof of Agent48's core identity; the earlier bounded polynomial proof is retained as a separate corroborating route. This does not by itself adjudicate the nonlayered necessity lemma, all other pattern families, source scope or external priority. No new original-problem count.

A separate small diagnostic enumerated all permutations with a designated delta_t+1 occurrence, deduplicating by full permutation, and evaluated the six edge predicates by literal subsequences. For t=1..11 it confirmed the unrestricted and Q-restricted identities above and S(t)=-1. These checks are not used in the proof.
