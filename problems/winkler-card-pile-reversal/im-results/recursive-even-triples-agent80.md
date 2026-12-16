# A recursively closed even doubling theorem for Winkler reversal (Agent 80)

2026-12-10. New constructive author-level theorem. Independent review and external priority assessment pending.

## Statement

Write B(n)=ceil(n(2n-1)/3). Call a word on boundaries 1,...,n-1 **clean** if, on the distinct ranks 2n,2n-1,...,1, every move [a,b,c,d] -> [c,a,d,b] has a>c, b>c, b>d and the word ends at identity. For n=0 or 2 mod 3 this is exactly an optimal reversal, by [the reduced-word equivalence](reduced-pair-cover-agent80.md) and [the independently reviewed unrestricted lower bound](../sims/Winkler80.lean). A full-sweep word starts 1,2,...,n-1.

For k>=3 divisible by 3, let the **eligible ranks** be V_k={2,3,...,2k-2}. For any clean full-sweep word of size k, consider each contact [a,b,c,d] after its first sweep that involves neither rank 2k-1 nor 2k. Its two possible triples are {a,b,c} and {b,c,d}, provided the triple is contained in V_k. A **marked triple partition** chooses such contacts and triples that partition V_k (one triple at most per contact).

**Theorem.** A clean full-sweep word of size k with a marked triple partition gives a clean full-sweep word of size 2k with a marked triple partition. Thus for every t>=0, a(2^t k)=B(2^t k). The construction is deterministic given the marked word, with only four fixed local move words and no further search.

The explicit Strehler full-sweep seeds k=9,12,15,21 all admit marked triple partitions (see [reproducible generator](../sims/recursive-even-triples-agent80.py)). In particular, the unrestricted lower bound is attained for all n=9*2^t, 12*2^t, 15*2^t, 21*2^t, t>=0. These are infinite even families for t>=1; they also give prefix seeds for the [odd-prefix recursion](agent13-odd-recursion-n30.md). The four seeds have distinct odd factors. The k=18 and k=24 seeds are already covered by the first two families. We do not claim the general conjecture.

## 1. Representation after two fine sweeps

Regard a coarse rank r as a particular occurrence of coarse label ceil(r/2). Each ordinary occurrence r in V_k carries two fine cards, with fine labels L_0=2L-1 and L_1=2L if its coarse label is L. It has a bit e_r initially 1. In a mixed coarse block with coarse labels A<B and occurrence bits x,y, the corresponding two fine piles are

    [A_x,B_y] [A_(1-x),B_(1-y)].

The special occurrence of coarse rank 1 has bit 0. Rank 2k, the moving highest occurrence, instead carries two copies of fine label 2k-1 (both LOW). Rank 2k-1, the stationary highest occurrence, carries two copies of fine label 2k (both HIGH). A completed coarse block [L,L] is represented by the two correctly closed fine piles [L_0,L_0] [L_1,L_1].

The first coarse full sweep leaves mixed coarse rank pairs
    [2k-2,2k], [2k-4,2k-3], ..., [2,3], [1,2k-1].
More precisely, interior pairs at coarse pile j are [2k-2j,2k-2j+1] for 2<=j<k. Two full sweeps on 2k fine piles give first block [2k-2,2k-1] [2k-3,2k-1], interior blocks [2A,2B] [2A-1,2B-1], and final block [1,2] [2k,2k]. This is exactly the representation above, except that rank 1's two fine cards are together in the first pile of the last block until the final top contact.

Both sweeps are clean in the fine rank model; the explicit board formula follows by one rightward high-left/low-right sweep at a time. Every fine label has exactly two physical cards. Track their distinct fine ranks, initially descending.

In the coarse reduced word, any touched pile has increasing ranks. A pair of equal coarse labels can become homogeneous only at its final position: once the two corresponding consecutive ranks have crossed, they can never be separated and reunited by reduced moves (the pair-conservation lemma). Thus after the first sweep all subsequent contacts are between mixed coarse piles, never touch a closed pile, and have label inequalities A>=C, B>=D, B>C for inputs [A,B],[C,D]. The active highest rank 2k is always the upper card of its block and can only move right as the left block's upper card. The stationary rank 2k-1 in the last block cannot move until it meets rank 2k at boundary k-1: the coarse right upper label is maximal, so a legal left upper must be the other maximum.

## 2. Four explicit local words

Number the three fine boundaries inside a pair of adjacent coarse blocks 1,2,3. Write fine input slots as 0,...,7 from left to right, and their card identities as their slot numbers. The coarse input is [a,b],[c,d] in rank notation, with labels A,B,C,D as above. Coarse output is [c,a],[d,b]. A selected triple sets its three occurrence bits to zero; other bits are preserved. Because the triples partition V_k and a correctly closed coarse pile never participates again, both bits of a closing coarse pair must be zero after its closing contact.

The following table supplies the complete local construction. A mark at a fine step is itself a legitimate triple of that fine contact, either its first three or last three input ranks. The marks are given as sets of initial local slot identities, and are disjoint.

| coarse event | local fine word | final initial-slot order | marked fine triples (step, initial slots) |
|---|---|---|---|
| no selected triple, ordinary or moving-top contact | 2,1,3,2 | 4,0,6,2,5,1,7,3 | none |
| selected {a,b,c} | 1,2,3,2,1 | 6,2,4,0,5,3,7,1 | (2,{1,3,4}), (5,{0,2,6}) |
| selected {b,c,d} | 3,2,1,2,3 | 6,0,4,2,7,3,5,1 | (2,{3,4,6}), (5,{1,5,7}) |
| final highest-label contact | 2,1,2 | 4,0,5,2,3,1,6,7 | (3,{1,3,5}) |

Here all selected triples occur only in ordinary contacts, not in moving-top or final-top contacts. A five-step word is valid precisely with the specified three input bits equal to 1 (the partition guarantees this), and the post-update bits of any closing pair zero. In a four-step word all bits are carried unchanged.

### Direct legality proof

For an ordinary input let x,y,z,w be the bits of a,b,c,d. Then its labels in slots 0,...,7 are

    A_x, B_y, A_(1-x), B_(1-y), C_z, D_w, C_(1-z), D_(1-w).

In the four-step word the successive input-slot quadruples are (2,3,4,5), (0,1,4,2), (5,3,6,7), (2,1,6,5). In each quadruple the first label is >= the third, the second >= the fourth, and the second > the third. For unequal coarse labels this follows from A<B, C<D, A>=C, B>=D, B>C. The only possible equalities occur for A=C or B=D. In those cases the relevant bits are both zero: the second and fourth steps close the two correct left fine piles if A=C, and the third and fourth steps close the two correct right fine piles if B=D. No closed pile is reopened. The final-slot order in the table gives precisely the output representation. For the moving highest occurrence b, replace both B_y and B_(1-y) by the same lower variant B_0: B>D and B>C, so the same comparisons and result hold.

For the {a,b,c} word the successive quadruples are (0,1,2,3), (3,1,4,5), (5,1,6,7), (4,3,6,5), (2,0,6,4). We have x=y=z=1. The first quadruple compares A_1,B_1,A_0,B_0 and all three required comparisons are strict. The second compares B_0,B_1,C_1,D_w and is legal since B>C and, if B=D, w=0. The third compares D_w,B_1,C_0,D_(1-w) and the fourth C_1,B_0,C_0,D_w; they can close the correct high and low right fine piles respectively when B=D. Finally the fifth compares A_0,A_1,C_0,C_1, which closes the two correct left fine piles if A=C. The final-slot order transports all nonclosed occurrence pairs, setting x,y,z to 0 and preserving w. The selected fine triples are the first three input identities at steps 2 and 5, and their union is exactly the six fine identities carried by a,b,c. The {b,c,d} word follows by left-right reflection and order complementation of this argument, which interchanges the first/last three inputs and reverses the order of the four coarse occurrences. Equivalently its successive quadruples are (4,5,6,7), (2,3,6,4), (0,1,6,2), (2,1,4,3), (3,1,7,5); substituting y=z=w=1 verifies the same inequalities and closure positions directly. Its marked last-three triples partition exactly the six fine identities carried by b,c,d.

At the final top contact the right input block is [C_0,C_1] [B_1,B_1] where C=1, B=k, and left is [A_x,B_0] [A_(1-x),B_0]. Here C<A<B: a left closure with C=1 at coarse position k-1 would be wrong, since k>=3. The successive quadruples of 2,1,2 are (2,3,4,5), (0,1,4,2), (2,1,5,3), and they obey the inequalities. The final step closes the fine low top pile without touching the previously closed high top pile. The output left block has bits 0,x. The marked last-three triple at step 3 consists of the two lower-top cards and C_1, exactly the three additional eligible fine ranks identified below.

All four words exchange the high left and low right cards, open no correct homogeneous fine pile, and close only at the correct fine destinations. Since the fine reversal starts with descending within-pile ranks, these clean label moves are also reduced rank moves: every equality in an output compares the two not-yet-crossed ranks of that label. Alternatively this is the direct clean-move implication of the reduced-word equivalence.

## 3. The triple partition persists

After the first two fine sweeps, the two highest fine ranks (4k-1,4k) are already closed and the first fine rank 1 occurs in the special last-block lower pair [1,2]. The latter pair consists of distinct fine ranks 1 and 3; the other two special fine ranks 4k-3 and 4k-2 belong to the moving highest coarse occurrence. This follows by replaying the two sweeps on distinct ranks (the first sweep sends rank 4k-1 to the last pile, the second sends rank 4k and puts ranks 1 and 3 together at the penultimate pile). Consequently the 2(2k-3) fine identities carried by ordinary eligible coarse ranks, together with the extra set {3,4k-3,4k-2}, are exactly V_(2k)={2,...,4k-2}.

The final-slot orders in Section 2 show that each nonclosed occurrence transports its own two fine identities, even when two nonclosing coarse occurrences happen to have the same label A=D. Identities of closed occurrences are no longer needed. For every selected coarse triple its five-step macro yields two disjoint eligible fine triples, together using precisely its six fine identities. For the last top macro its third step marks the extra set {3,4k-3,4k-2}. None of these marked fine contacts involves the two highest fine ranks: they were closed in the second full sweep and never reopened. All marked contacts are after the first fine sweep; their marked sets are contained in V_(2k). No fine contact carries more than one mark. Hence the resulting marks form a partition of V_(2k).

At the end all coarse blocks close, so the fine labels are sorted; all fine moves are clean, so the distinct fine rank permutation is identity. Each fine move removes three inversions, giving exactly B(2k) moves; the unrestricted lower bound makes it optimal. As it begins with two full sweeps it is full-sweep. The output satisfies every hypothesis of the theorem, and induction gives every t>=0. QED.

## 4. Explicit seed partitions and reproducibility

Use the Strehler endpoint words from [odd-seeds.txt](odd-seeds.txt); reflect boundary indices j -> k-j if the initial sweep is leftward. The following triples are indexed by the **one-based step in the reflected full word**. Each has been checked against the exact four input ranks; all cover V_k.

- k=9: 20:(4,9,15), 24:(8,12,16), 31:(2,6,13), 43:(3,11,14), 49:(5,7,10).
- k=12: 23:(2,4,7), 50:(6,10,19), 55:(8,12,22), 60:(3,15,21), 74:(5,11,20), 88:(9,14,16), 91:(13,17,18).
- k=15: 38:(4,9,27), 46:(12,19,28), 63:(2,22,26), 86:(15,17,25), 90:(6,21,23), 95:(10,14,24), 129:(11,13,18), 131:(3,7,16), 137:(5,8,20).
- k=21: 56:(4,9,39), 73:(6,11,40), 85:(14,23,37), 101:(16,25,38), 112:(22,33,35), 126:(26,28,36), 161:(8,27,34), 175:(2,12,18), 203:(3,21,29), 219:(5,24,30), 232:(17,19,32), 249:(7,10,20), 250:(13,15,31).

The standalone generator verifies all seed words and partitions, applies the four explicit local words without search, checks each fine move and each lifted mark, and verifies the output length and exact identity at each level. The local macro table was first discovered by exact finite BFS; all 105 possible local order/equality/bit cases also passed a separate identity-aware check. The algebraic proof above obviates trusting that search. The [Lean local arithmetic](../sims/WinklerEvenLocal80.lean) independently checks the conjunction of all move inequalities for each of the five local cases (ordinary, flipABC, flipBCD, movingTop, finalTop). Lean 4.36.0-rc2 kernel PASS with only propext, Classical.choice, Quot.sound. This is a local legality formalization, not a formalization of the global identity/partition induction.

This is stronger than the previously tested constraint lift: recursion no longer requires finding a new satisfying CSP or new triple cover at each size. It also subsumes finite companion values 48,60,72,84,96,120, and establishes for example 144,168,192,240 and infinitely many more. The 32 and 38 cases are not covered, and the verified distinct-original count remains unchanged. Independent review and prior-art search for this even marked recursion are needed.

## 5. Five additional recursively marked seeds

Applying the established odd-prefix construction to clean full-sweep parent sizes 14,17,20,23,29 gives sizes 27,33,39,45,57. The [additional seed generator](../sims/recursive-even-more-seeds-agent80.py) records explicit marked partitions of each of these five words, not just a successful search. The size-17 parent is the odd lift of size 9 and the size-29 parent is the odd lift of size 15. All nine odd factors 3,9,15,21,27,33,39,45,57 are distinct; hence the theorem gives nine distinct infinite dyadic families. This additional finite seed result does not assert that every odd-prefix output admits a marked partition. Each new seed has a clean word, and the same induction of Sections 1–3 applies without modification.
