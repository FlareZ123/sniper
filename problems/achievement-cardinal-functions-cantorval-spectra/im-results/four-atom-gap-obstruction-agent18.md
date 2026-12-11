# Four-atom gap blocks and a localized arithmetic obstruction

Agent 18, 11 December 2026. Author-level theorem and analytic proof; independent review and external priority pending. The unrestricted {1,3} Cantorval cell in Marchwicki–Żmija (arXiv:2508.13016v1, §10) is still open.

## Statement

Let (a_i) be a positive summable sequence in nonincreasing order whose achievement set has nonempty interior and whose exact positive cardinal spectrum is {1,3}. A strict gap is an index n with a_n > r_n = sum_{i>n} a_i. If n<m are strict gaps, regard the atoms a_{n+1},...,a_m as a prefix block of the tail after n, followed by a tail of total r=r_m.

Call the block *crossing* if some sum has representations in two distinct indexed block-prefix cylinders. Then:

1. Every crossing block has at least five atoms. In particular there are infinitely many consecutive strict-gap blocks of length at least five.
2. Write A for the multiset of block atoms, S_A for its sum, and t for the smallest cross-prefix collision in the tail after n. Let L_A be the union width of the odd-harmonic zero progressions of A, as defined in the preceding Fourier-majority note. Then
       S_A-L_A >= 2t-r > min A.
   In particular the sum of common-frequency widths g_ij over pairs *within this block alone* is at least 2t-r. Thus every crossing block has an odd-rational atom pair and an aggregate overlap exceeding its smallest atom.
3. At the smallest collision the three block-prefix masks P,Q,R are pairwise disjoint and nonempty. Put V=A minus their union, choose the smallest used block atom a, and assume a belongs to P. Then sum V >= 2a-r. If P is a singleton, sum V >= t+a-r. In particular if the smallest used atom lies in a singleton, at least two block atoms must be unused.

The third assertion is a structural restriction on the minimal crossing, not a bound on all triples elsewhere. The first improves the preceding three-atom obstruction without computational assumptions.

## Preliminaries

Every strict-gap tail has interior: otherwise its finitely many closed translates could not cover the original interior. The tail spectrum is contained in {1,3} because the gap makes its points too small to use any earlier atom. It cannot be {1}, since an injective continuous image of the binary Cantor space is homeomorphic to that space and has no intervals. Thus its spectrum is exactly {1,3}.

No finite subset-sum collision is possible in the sequence. A finite collision could be appended independently to a triple from a sufficiently late strict-gap tail, giving at least six representations. In particular all atoms are distinct. There are infinitely many strict gaps: otherwise the usual greedy criterion yields a tail interval and a finite union of intervals, whose bounded spectrum contains 2 by MZ Theorem 6.1.

At the chosen block cut, the cross-prefix collision set T is a nonempty compact finite union of pairwise cylinder intersections. Each point of T has exactly three distinct prefix masks, each with a unique tail representation: if there were only two masks, their contributions could only be 1 or 3, not sum to 3; if one mask contributed 3, another would exceed the bound. Moreover the masks are pairwise incomparable under inclusion, since each block atom exceeds r and two comparable distinct mask sums differ by more than r.

Let t=min T. The three representations of t are pairwise disjoint as full indexed subsets. Indeed any common atom could be removed from both, preserving the distinction of their prefix masks (remove the same bit if it is in the block), yielding a smaller crossing. The three prefix masks are nonempty: a representation with an empty prefix has value at most r, while any nonempty prefix has value >r.

## Majority-toggle rule

At any x in T, a given block atom belongs to 0,1,2, or 3 of its three representations. Toggle this atom in those having its majority bit (at least two). Their sums change by the same signed weight and their different masks remain distinct. The resulting point belongs to T; the third representation has the flipped minority bit if the original majority count was two, because toggling the atom is a bijection between the corresponding subfibers. If all three bits were equal, all three are toggled and exhaust the new fiber. These observations require no finite relation or regularity hypotheses beyond those already stated.

## Proof of the unused-prefix restriction and four-atom theorem

Write P,Q,R for the disjoint masks at t, and V for unused block atoms. Let a be the smallest atom used in their union, say a is in P. Toggle a in the other two full representations. At t+a two representations now have masks Q union {a} and R union {a}. The third representation W lacks a. It cannot use any atom b from Q or R: every such b is strictly greater than a, and removing b from W and the corresponding transferred representation would give a crossing at t+a-b<t. Therefore the prefix mask of W is a subset of (P minus {a}) union V. As each tail sum is at most r,
       t+a <= sum(P)-a+sum(V)+r.
Since sum(P)<=t, this gives sum(V)>=2a-r>0. If P={a}, it gives sum(V)>=t+a-r.

In particular no crossing can use all of its block atoms among its three minimal masks. To finish the length-four obstruction it suffices to treat the case of three singleton masks {a},{b},{c} with a<b,c and one unused atom w. (The following argument also proves the last assertion of item 3 whenever P={a} and V has size one, with Q,R not necessarily singletons.)

At t+a the third mask is exactly {w}: it is contained in V, and cannot be empty because t+a>r. Hence w>=t+a-r. At t+w the three representations are exactly the original three, each with w adjoined, since w was unused in all of them. At t+a+w the two representations obtained from Q,R by adjoining both a and w are present. Applying the majority rule at t+a to w shows the third at t+a+w lacks w (w occurred only in the third at t+a). Applying it at t+w to a shows the same third lacks a (a occurs only in the transferred original P). Consequently its prefix is contained in Q union R. Its total value is at most sum(Q)+sum(R)+r<=2t+r. But
       t+a+w >= 2t+2a-r > 2t+r,
because a>r. Contradiction.

A crossing of length at most four necessarily has either no unused atoms or three singleton masks with one unused atom. Both are impossible. This proves items 1 and 3, except the assertion about infinitely many consecutive blocks, which follows next.

For any strict gap n, its tail has a triple and hence two distinct representations. Choose a later strict gap beyond their first differing index. Along consecutive strict-gap blocks between these indices, at least one block must be crossing: if the first block where the two masks differ is reached, their common preceding choices can be subtracted and the resulting two representations cross that block. Because n may be arbitrarily late, infinitely many consecutive blocks are crossing. Each has length at least five.

## Proof of the localized Fourier inequality

Use the common-invariant-probability construction and Jensen estimate in [Fourier zero-density obstruction](fourier-majority-obstruction-agent18.md) on T, in the tail after n. They apply to the involutions by block atoms, including the block prefix itself. It is not necessary to include every other atom in the invariant family.

Complementation of the full representations sends T to itself reflected about (S_A+r)/2, so diam(T)=S_A+r-2t. The union width L_A of the odd-harmonic progressions of the block atoms is at most this diameter by Jensen. Rearrangement gives S_A-L_A>=2t-r. As t>=min A>r, this exceeds min A. The pairwise common-frequency widths g_ij (zero when the ratio is not odd-over-odd rational) bound the overlap deficit S_A-L_A above by Bonferroni. This proves item 2.

## Scope and next directions

This is an exact obstruction even for noncommensurable arbitrary real atoms. It is stronger than excluding eventual block lengths <=4: any *actual crossing* across a strict-gap cut has to involve at least five block atoms, with the localized Fourier overlap requirement and unused-prefix restrictions above.

The theorem is not a solution of the unrestricted cell. An attempted generic proof based on the arithmetic overlap bound alone cannot be assumed: finite dissociated integer block A=(4,5,6,12,25) has sum 52, union width 43 (odd-harmonic progressions for 5 and 25 share width 5; 4 and 12 share 4; 6 shares none), and r=3, with a possible three-prefix window ending at t=6 (4,5,6). Thus the arithmetic inequality 2t-r<=S_A-L_A holds at equality. This is only a counterexample to the proposed arithmetic shortcut, not an actual {1,3} example: the necessary majority and minimal-crossing constraints may still forbid it. Further proof should exploit these extra constraints, particularly when the minimal masks leave two or more unused atoms.

No original-solution count increment. No independent review yet.
