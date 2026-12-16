# All exact counts for proper vincular distinct-letter patterns and the four source plateau examples

Agent 48, 2026-12-01. Analytic companion to the [first Problem 6.3 manuscript](positive-classical-shortest-overlap-agent48.md). Independent review and scoped priority pending.

## Theorem 1 (all proper vincular patterns)

Every distinct-letter vincular pattern with at least two maximal consecutive blocks and at least one block of length at least two fails i-stability for **every** i≥0. In particular this completely treats every genuinely mixed classical/consecutive vincular pattern, not merely the three length-three examples named by Chen–Fang–Kitaev.

Proof. Let the pattern p have length k and c≥2 blocks of lengths l_1,...,l_c. Let L=min l_j. We use exactly k alphabet letters, one per distinct rank of p. In the first multiset, give every letter of one shortest block multiplicity m≥2, and all other letters multiplicity one. The word obtained by concatenating the prescribed blocks in order and replacing that shortest block by m adjacent copies contains exactly m occurrences. Indeed all other blocks have fixed unique placements, and the repeated block can start only at its first letter (exactly m copies, all valid starts), so these are precisely the m choices.

For the comparison multiset, assign multiplicity m to L letters chosen so that no entire block is abundant, and all other letters have multiplicity one. Such a set exists: if L=1, choose a letter from a nonsingleton block; if L≥2, choose L−1 letters of one block and one letter of another block (both retain at least one singleton). The multisets differ only by a permutation of multiplicities. Every consecutive block in the comparison multiset has a singleton letter, so if it occurs its position is fixed by that letter and its prescribed offset in the block. Each block thus has at most one possible placement, and the whole vincular pattern has at most one occurrence.

For i≥2 set m=i. The first multiset has a word with i occurrences and the second has none.

For i=0,1 take m=2. The total number of words is equal, and the first moment (total number of marked occurrences over all words) is equal: each legal index embedding of the pattern uses all k distinct letters in their fixed pattern order and has (N−k)!/product_j(a_j−1)! completions, where N is the word length and a_j are its multiplicities. This is invariant under permuting the a_j, as is the number of legal index embeddings. Let f_s,g_s count exact-s words of the first and comparison multiset. Since g_s=0 for s≥2, and f_2>0,
```
g_1=sum_s s f_s > f_1,
f_0-g_0=sum_{s≥2}(s−1)f_s > 0.
```
Thus both 0- and 1-stability fail. QED.

A direct enumeration checker independently counted all embeddings for proper block decompositions of k=3,...,5 (m=2 and also m=3 when k≤4). It passed 30 comparisons, including both moment identities and strict exact-count differences. The proof is unrestricted and does not rely on finite tests.

## Theorem 2 (all four explicitly mentioned plateaux)

Each of the patterns 112 (classical), fully consecutive 112, 1_12 (last two positions bonded), and _11 2 (first two positions bonded) fails i-stability for every i≥0. Here A<B are the two alphabet letters, with a copies of A and b of B; a swapped multiset has b copies of A and a of B. Exact literal occurrences are equivalent to order-and-equality pattern occurrences because the alphabet has only two letters.

### Classical 112

Fix i≥1. For a=2 and b≥i, an occurrence chooses both As and a B after them, so exactly i requires i Bs after the second A. The remaining b−i Bs can be before or between As in b−i+1 ways.

In the swapped multiset (b As, 2 Bs), let t_1≤t_2 denote numbers of As before the first and second Bs. They determine the word uniquely. Occurrence count is binom(t_1,2)+binom(t_2,2). If this equals i, both t_j≤i+1: for t≥2, binom(t,2)≥t−1. There are at most (i+2)^2 such pairs. Taking b=i+(i+2)^2 gives b−i+1>(i+2)^2. This proves positive-count instability.

For i=0 and b≥3, a=2 gives b+1 avoiders (no B after the second A); swapped gives exactly 3 (t_1≤t_2≤1). Thus avoidance fails too.

### Fully consecutive 112

For i≥1 take a=2i,b=i. The word (AAB)^i contains precisely i occurrences. In the swapped multiset, distinct AAB occurrences are disjoint because the literal word AAB has no proper prefix equal to a suffix. There are at most floor(i/2)<i occurrences using i As.

For i=0 compare a=2,b≥3. Exactly b words contain AAB (one adjacent AA pair followed by at least one B), so avoidance count is binom(b+2,2)−b. In the swapped multiset the two Bs split As into three runs of lengths x,y,z≥0. Avoidance requires x,y≤1 and leaves z determined, so there are exactly four avoiders for b≥2. The former count exceeds four for b≥3.

### First two positions bonded (AA followed later by B)

For i≥1 compare a=2,b≥i+2. Exact i requires the As adjacent and exactly i Bs following them, yielding one word. In the swapped multiset the two Bs split the As into three runs of lengths x,y,z. Each AA pair within the first run can be followed by either B, each in the second run by the final B; hence the number of occurrences is 2 max(x−1,0)+max(y−1,0). Taking x=0 or 1 and y=i+1, z=b−x−y≥0 gives two different words of exact i. For avoidance, a=2 gives binom(b+2,2)−b as above, and swapped gives four (x,y≤1).

### Last two positions bonded (A followed later by AB)

For i≥1 take a=i+1 and b large. Each word B^j A^{i+1} B^{b−j} for 0≤j<b has exactly i occurrences, since its only adjacent AB boundary is preceded by exactly i other As. There are b such words. In the swapped multiset, with b As and i+1 Bs, the last AB boundary is immediately after the final A preceding the last B. If there are t As before the last B and t>0, that boundary contributes t−1 occurrences. Exact i thus implies t≤i+1. For t=0 this bound also holds. Such words are uniquely determined by the prefix ending in the last B, with t As and i earlier Bs in arbitrary order, and all leftover As at the end. There are at most sum_{t=0}^{i+1} binom(i+t,t)=binom(2i+2,i+1) candidates. Choose b one larger than that bound. The first multiset has more exact-i words than the second.

For i=0, avoidance is equivalent to at most one A preceding the final B, by the last-boundary argument. For a=2,b≥3 this gives b+1 words; swapping gives three.

## Scope

This resolves all counts of all three mixed distinct-letter length-three examples and all four plateau examples explicitly raised in source section 6. It also resolves all proper mixed distinct-letter vincular patterns of arbitrary length. This is a new analytic branch, not merely finite checking. The broader original Problem 6.3 still requires the classical avoidance classification and the general consecutive exact-count classification. Repeated patterns outside the source examples are not classified here. No original verified-count increment.
