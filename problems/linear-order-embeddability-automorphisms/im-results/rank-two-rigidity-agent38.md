# Rigidity through finite-condensation rank two

Agent38, 2026-12-05. Author-level analytic partial result for MathOverflow 518417, [Automorphisms of the embeddability order of linear orders](https://mathoverflow.net/questions/518417/automorphisms-of-the-embeddability-order-of-linear-orders). Not a resolution of the original question. Independent review and scoped priority pending.

**Theorem.** In the full poset P of set-sized linear orders modulo mutual embeddability, and in its countably infinite restriction P_aleph0, every automorphism normalized to fix omega and omega* fixes every class of finite-condensation rank at most two. It consequently fixes every rank-three indecomposable class. Neither arbitrary finite rank nor arbitrary countable rank is asserted.

This extends the rank-one theorem, finite-rank decomposition and periodic packing lemma in [rank-one-rigidity-agent38.md](rank-one-rigidity-agent38.md), frozen proof blob 53816b99db88f3328300eced1a138a011de8eb2a. We use its rank basis, rank-one ray matching and Theorem C. All new reconstruction steps are given below. Ordinary ZFC.

## 1. Six top letters and the bounded-side distinction

Write + for omega, - for omega*, and 1 for a singleton. An order of rank at most one has a finite presentation by these letters. Its reduced form is a ray sign word with finite gaps only before an initial -, between adjacent +-, or after a final +. An embedding matches ray letters injectively and in order into same-sign ray letters. At equal ray counts, the signs must match and finite gap lengths compare coordinatewise. We use these facts also for finite and empty orders as formal gap types, even when working in P_aleph0.

Write A=omega.omega, B=omega*.omega, C=(omega+omega*).omega, D=omega.omega*, E=omega*.omega*, F=(omega+omega*).omega*, with dot denoting lexicographic sum over the second factor. The six rank-two indecomposables are A,B,C,D,E,F. Their rank-two order is precisely A<C, B<C, D<F, E<F and reflexivity. Indeed the four pure types are pairwise incomparable by the pure-subword criterion; C contains A and B, F contains D and E. Opposite outer orientations cannot embed into one another, because removing an outer head or tail of the source would put a full rank-two copy into a bounded side of the target of rank at most one. For clarity: A,B,C have outer +, D,E,F have outer -.

The **bounded-side alphabet** H(X) consists of the lower indecomposable letters that embed in some bounded initial segment of an outer + type X, or some bounded final segment of an outer - type X. The alphabets are
- H(A)=H(D)={1,+};
- H(B)=H(E)={1,-};
- H(C)=H(F)={1,+,-}.

These follow by inspecting finitely many outer blocks. Every finite concatenation of letters from H(X) embeds in sufficiently many such outer blocks. Ordinary lower-letter embeddability is NOT the same as membership in H(X): for example + embeds cofinally in B, but not in a bounded initial segment. This distinction is essential below.

We record a finite assignment principle. Suppose a source and target are finite sums of indecomposable letters (ranks zero, one or two). An embedding induces a nondecreasing assignment of source letters to target letters, such that every group of source letters assigned to a particular target letter embeds as a concatenation into that letter. Indeed each source indecomposable is convexly partitioned by its actual image intersections with the finitely many target blocks. Indecomposability implies it embeds into one of these pieces. Choose that piece for each source block; chosen pieces are ordered and disjoint, even when in the same target block. Conversely such an assignment gives an embedding.

A rank-two source letter must be assigned to a rank-two target letter above it in the six-letter order. No two rank-two source letters can be assigned to the same target: in an outer + block any rank-two image is cofinal, in an outer - block any such image is coinitial. This follows because the opposite bounded side has rank at most one. Thus top matching is strictly increasing.

## 2. Reduced top words and their fibers

By the finite-rank decomposition theorem, any rank-two type is represented as

    g_0 X_1 g_1 X_2 ... X_n g_n

where n>=1, each X_i is a top letter A--F, and each g_i is a finite word of lower letters, possibly empty. In each gap first take a rank-one reduced form. If the preceding top letter has outer -, erase the maximal initial string of lower letters belonging to its H alphabet. If the following top letter has outer +, erase the maximal terminal string belonging to its H alphabet. Missing exterior neighbors impose no condition. These erasures preserve mutual embeddability: an outer - block can accommodate any such appended finite string in a spare bounded final segment; an outer + block can accommodate such a prepended string in a spare bounded initial segment. Shift the main periodic block into the remaining head or tail. Removing an initial or terminal string cannot create an internal absorption violation. Iterate the two erasures until neither applies.

Call the remaining gaps reduced. A nonempty gap next to an absorbing boundary cannot be finite-only; at an absorbing left boundary it starts with a ray outside H(left), and has no leading finite points. At an absorbing right boundary it ends with a ray outside H(right), and has no trailing finite points. If that boundary has H={1,+,-}, the gap must be empty.

For an embedding between two orders whose top words are the same, all top letters match exactly in their positions. More generally, if the lengths agree, an embedding gives componentwise top-letter comparison. In a mutual embedding the top words therefore agree. For exact matching, a reduced source gap must be assigned entirely to target pieces strictly between its two matched top neighbors, omitting a neighbor when exterior. Indeed, assigning anything to the left matched top would assign the first lower letter there. An outer + left neighbor cannot accommodate it after a cofinal rank-two image; an outer - left neighbor could only accommodate a letter in H(left) in its bounded final side, forbidden by reduction. The right argument is dual. For equal top words this proves

    L(w,g) <= L(w,h)  iff  g_i <= h_i for every i.

Conversely embed the corresponding blocks and gaps. Thus the reduced word is canonical up to the rank-one gap normal forms. The set of elements with a fixed top word is exactly a finite Cartesian product of gap posets, each with bottom empty. Its least element is the bare top word.

The possible nontrivial gap posets are:
- G0, all rank <=1 orders (including empty and finite);
- G(c,*), nonempty sign words starting in c with no leading finite gap, plus bottom;
- G(*,d), the dual terminal restriction;
- G(c,d), nonempty sign words starting in c and ending in d with neither exterior finite gap, plus bottom.

Here c,d are either sign; all internally admissible finite gaps remain free. A same-sign G(c,c) allows a single c ray, while opposite signs require at least two rays. Each nontrivial gap poset has exactly one atom: 1 in G0, the single mandatory ray in a one-boundary or same-sign two-boundary case, and the two-ray word cd in an opposite-boundary case. These are least nonempty elements by ray selection.

## 3. Fixed pure-letter powers, including mixed-direction types

We cannot yet assume the rank-two stratum is invariant, since that needs rank-three witnesses. We first recover the powers of the minimal rank-two letters A,B,D,E.

Powers of A and E, with respectively an arbitrary finite trailing or leading string, are fixed ordinal and reverse ordinal types. For B consider the invariant subposet omitting A,D,E; all these individual types are fixed by the prior theorem. Every member has rank <=2: any pure sign product of length three contains a pure same-sign product of length two (a repeated sign); that would be A or E. The rank basis excludes rank >=3. In this subposet all rank-two letters in a finite decomposition must be B, because C contains A and F contains D,E.

For n>=1 and k>=0 define the fixed rank-one probes

    P_m = ((omega*)^m + omega)^n + k,   m=1,2,...

where powers in this display mean finite concatenation, not ordinal exponentiation. We claim the least upper bound of all P_m within this subposet is B^n+k.

It is an upper bound: each B admits m reverse rays in its first m blocks followed by an increasing ray using later blocks, and the final k points are supplied by the trailing string. Conversely let L be any upper bound. Choose m exceeding the number of lower-rank minus letters in a fixed finite decomposition of L. By the finite assignment principle each of the n batches of m minus rays in P_m uses at least one B block. Distinct batches must use distinct B blocks: the plus ray separating them would otherwise be assigned to the same B, but every increasing ray in B is cofinal, leaving no room for a later minus ray. Thus L has at least n B blocks. If it has more, B^n+k embeds, using k points after the first n blocks. If it has exactly n, the final batch uses its last B; the subsequent plus ray is assigned either there (and is cofinal) or after it. In either case all k trailing singleton letters are assigned after the last B. Thus there are k available points after the last B and B^n+k embeds. This proves leastness.

All probes are infinite rank-one fixed classes, so the argument holds in both ambient posets. By reversal, D^n and k+D^n are fixed as well: use the reversed probe family in the subposet omitting A,B,E. In particular for every minimal top letter X, its finite powers are fixed, and the endpoint probe X+1 (outer +) or 1+X (outer -) is fixed.

Each of A,B,D,E is a pure length-two sign product. Applying the prior packing lemma to its now fixed finite powers fixes its two oriented rank-three periodic limits individually: they are incomparable, and the pure-product criterion distinguishes them by the fixed ordinal omega^(a+1), where a is the number of plus signs in the length-two product. Consequently all eight pure length-three types are fixed. By the rank basis, the rank <=2 stratum is invariant.

## 4. Every bare top word is fixed

First restrict to rank <=2 elements omitting C and F. Their top letters lie in the four-element antichain M={A,B,D,E}. For each X in M, the maximum n with X^n <= L measures exactly its top-letter multiplicity (zero if absent), by injective top matching. These four multiplicities are fixed. At fixed multiplicities, comparability requires identical top words; the minimal elements at those multiplicities are precisely the bare words.

For bare words over M, embedding is ordinary subsequence. All one-letter words are fixed. For two distinct letters X,Y, the two orderings are separated by the fixed endpoint probe for X: X+1 if outer + embeds XY but not YX; 1+X if outer - embeds YX but not XY. The negative assertions use the unique possible top match of X and cofinality or coinitiality in that matched block. Equal-letter pairs are fixed powers.

For length n>=3, a word is recovered from its multiplicities and its shorter subwords. If some letter x occurs m>=2 times, consider length n-1 subwords whose multiplicities differ only by one x. Deleting all x gives the same ordered residual word v for each such subword. Relative to the |v|+1 gaps, the x-count vector h is reconstructed from the set {h-e_j : h_j>0}. If two coordinates are positive the coordinatewise maximum recovers h; if just one is positive the unique vector with total m-1 determines its position and count. If no letter repeats, the shorter ordered pairs determine every pairwise precedence. Induction fixes all bare words over M.

For an arbitrary rank-two L, the maximum length n of a bare word over M that embeds in L is exactly its top-word length: every top letter has a minimal letter below it, and matching is injective. For length n the set of such words is the Cartesian product of the minimal-letter downsets of the respective top letters. All six top letters have different such downsets: singletons for A,B,D,E, {A,B} for C, {D,E} for F. This set therefore recovers the ordered top word w exactly. Its fiber is invariant, so its unique least element, the bare w, is fixed.

## 5. Fixing every gap coordinate

Work in a fixed top-word fiber w. Its atoms correspond to the individual nontrivial gaps, each populated with its unique least nonempty element. We prove that every atom is fixed, hence each single-gap axis is invariant: it consists of bottom and the elements having precisely that atom below them.

Here is the useful insertion rule. Give minimal top letters weight 1, C,F weight 2. If a target top word v is obtained by inserting m minimal letters into w, every embedding from the w-fiber to the v-fiber matches top letters *exactly*, with no upgrades. Indeed the difference of total weights is m, the sum of weights of the m unmatched letters plus all nonnegative upgrade differences. Thus every unmatched letter has weight 1 and there are no upgrades. Its multiset is exactly that of the inserted letters. By Section 2, any nonempty source gap must embed in pieces strictly between its matched neighbors. In particular for a bare target with one insertion, a nonempty gap must fit in the sole unmatched block.

First consider an atom consisting of one point or a single ray. Insert at its gap a pure minimal top letter A (for a point or plus ray) or E (for a minus ray). The resulting bare target is fixed and dominates this atom. Any other atom below the target must fit into its unmatched pure block and occur at a position giving the same insertion word. The only possible ambiguities of inserting a single identical letter are the positions within or at the ends of its consecutive run in w. For A, every such gap except the one after the run has right neighbor A and cannot contain a nonempty reduced gap made only of points or plus rays. For E, every such gap except the one before the run has left neighbor E and cannot contain a nonempty reduced gap made only of points or minus rays. Thus our atom is uniquely selected.

Next consider a remaining atom -+ (two opposite rays). Such a gap must be between D on the left and B on the right, since these are the absorbing boundaries forcing respectively initial - and final +. Insert B there. The atom embeds in B: take one reverse block followed by an increasing ray in later blocks. The other opposite atom +- does not embed in B, since an increasing ray in B is cofinal. Among -+ gaps yielding the same single insertion word, only the one before the run of B can have D immediately on its left and B immediately on its right. All one-point and single-ray atoms have already been fixed. This fixes each -+ atom.

Finally a +- atom must be between E and A. Insert the consecutive pair B E at its gap. The source +- embeds in B+E (the notation here is a sum of the top letters B and E), but not in either alone. In fact no minimal rank-two letter contains + followed by -: A,E are pure, B has only a cofinal plus ray and D only a coinitial minus ray. By the insertion rule both unmatched letters B,E must lie in this one gap, in that order. Hence the bare target must be obtainable by inserting the consecutive pair B E at that gap. Two distinct +- gaps cannot give the same insertion word: at the first differing insertion position the earlier insertion contributes B whereas the original word, since this is an E--A gap, has A next. Therefore our atom is the only still-unfixed atom below that probe. This fixes all atoms and all single-gap axes.

For later use, comparison of a single-gap axis element with the bare word formed by inserting A (respectively E) at that gap detects precisely whether its lower gap type embeds in A (respectively E). Exact matching forces the gap into the single unmatched block for the forward implication, and the natural matching gives the converse. These are exactly the pure plus (respectively pure minus) lower types, including finite orders. Thus each axis has these pure subsets invariant whenever present.

## 6. Intrinsic reconstruction within a gap axis

It remains to show that the induced automorphism on each axis is trivial, not merely that the coordinate is preserved. We give the full argument for the gap posets of Section 2.

For G0 both pure subsets are invariant by the insertion probes. They are well-ordered chains (ordinal or reverse ordinal types under embeddability), hence fixed pointwise. The prior rank-one reconstruction applies directly: the two ray counts are measured by their fixed powers, bare words are minima at fixed counts, and the two-letter orderings are separated by the fixed omega+1. The finite-gap units are recovered by a one-ray insertion into the bare word. Empty and finite types are fixed. This argument uses only the rank-one poset, not any assertion about ambient automorphisms.

For G(c,*), let d be the opposite sign. Its pure-c subset is an invariant well-ordered chain, so the bare c powers are fixed and measure the number a of c rays. The subposet with a=1 is a single well-ordered chain: its sign word is c d^b, b>=0, with at most one free finite gap (the internal +- gap when c=+, or the trailing + gap when c=-). At fixed b the finite gap is an integer chain; increasing b by one makes every previous finite gap embeddable using an extra d ray. Include the b=0 pure type and its allowed finite gap. This chain is therefore fixed pointwise, including all bare c d^b. Since the mandatory first c may be matched to the first ray, these bare probes measure the number b of d rays in every element. The case G(*,d) follows by order reversal as an isomorphism of the two gap posets and their pure-subset predicates.

For G(c,c), the pure-c powers similarly measure a. Any mixed word has a>=2. At a=2 the word is c d^b c (d opposite), with at most one admissible internal finite gap. It forms a well-ordered chain ordered first by b then by the finite gap: an additional d ray can carry the finite gap before or after the matched d rays as appropriate. For b=0 there is no internal gap. This invariant chain fixes all c d^b c; since every d lies between the first and last c, those bare probes measure b. The single c ray is already fixed.

For G(c,d) with opposite c,d, every nonempty word has a,b>=1. The elements with a chain as principal downset form exactly two well-ordered arms, the words c^a d and c d^b with all their allowed finite gaps, together with bottom. To prove this, if a,b>=2 the two incomparable bare words c c d and c d d both embed (using the mandatory endpoints), so the downset is not a chain. If one count is 1, all suborders have the corresponding count 1 or are empty, and their sign word is determined by the other count. At fixed counts the allowed finite gap is an integer chain (one internal +- gap if c=+, none if c=-); increasing the other count permits all earlier finite gap lengths using an extra ray. The arms intersect in the cd fiber and bottom, and beyond it are pairwise incomparable across arms. Thus an automorphism either preserves both arms pointwise or swaps them, necessarily interchanging the least elements beyond the intersection, c c d and c d d.

We rule out the swap using a coupling to a one-boundary or same-sign axis already handled for its counts and (as established below independently) its full rigidity. Let the original gap in top word w have opposite boundary signs c,d. Its right neighbor is outer + with bounded alphabet {1,c}. Insert at this gap the pure minimal top letter X with support c (A if c=+, E if c=-). In the new top word v, populate just the gap after X and before the original right neighbor with the single d ray h. This is reduced: for c=+, that gap has only the terminal d restriction; for c=-, it has both initial and terminal d restrictions. That single-ray gap is in fact its unique atom, already fixed by Section 5, so no assumption of full internal rigidity is needed here. All other gaps empty. This target is fixed.

For comparison from the original single-gap axis, exact matching holds by the minimal insertion rule. If the original gap has index i (after i top letters), the matched left top has index at least i, and the matched right top has index at most i+2 in v. Thus all target pieces available to the original reduced gap lie in the inserted X and h, in that order. The gap c c d embeds in X+h (choose two c rays in X and the d ray in h), but c d d does not (X contains no d ray and h contains at most one). Natural matching realizes the first embedding; the negative assertion holds for every matching. This fixed target distinguishes the two least arm elements and prevents the swap. Each arm is therefore fixed pointwise, and its bare powers measure the two ray counts.

## 7. Bare words and finite gaps in all constrained axes

We now know the two ray counts in every invariant constrained axis are fixed, without relying on this section. Bare sign words are the minima at fixed counts, using exact rank-one ray matching. Strip the mandatory first and/or last ray from a bare word to obtain its core. In G(c,c) the one-letter word c was already fixed; for all other words here strip both distinct endpoint positions. For bare words with these fixed endpoints, comparison is exactly subsequence comparison of the cores: an arbitrary ray matching may move its first mandatory ray to the first target ray, and its last mandatory ray to the last target ray, without disturbing interior matches. Conversely extend a core matching by the mandatory endpoints. Core counts are therefore invariant.

Core lengths zero or one and constant cores are fixed by counts. At core length two the only ambiguity is +- versus -+. The following distinguishing data are intrinsic in the indicated axis. Write signs for bare rays and 1 for a finite point.

- G(+,*) gives ++- versus +-+. Their equal-count fibers have one versus two free finite-gap coordinates; the number of elements covering the bare minimum within that fiber equals this coordinate number.
- G(-,*) gives -+- versus --+. The already fixed -+1 (in the a=1 chain) embeds in the former and not the latter, since the plus ray in the latter is the last cofinal block.
- G(*,d) is dual to the corresponding left-restricted case.
- G(+,-) gives ++-- versus +-+-, with one versus two free gap coordinates.
- G(-,+) gives -+-+ versus --++, with one versus zero free gap coordinates.
- G(+,+) gives ++-+ versus +-++. The fixed +1-+ from the a=2 chain embeds in the former and not the latter: it needs a point between the cofinal first plus and the coinitial minus, supplied by the extra plus only in the former.
- G(-,-) gives -+-- versus --+-. The fixed -+1- from the a=2 chain embeds in the former and not the latter, using the extra minus between the matched plus and final minus.

These coordinate counts follow directly from the rank-one reduced form, omitting exterior gaps at constrained boundaries. The listed probes have the same mandatory endpoints as their axes.

For core length >=3, the binary deletion argument of Section 4 reconstructs the core from its fixed counts and shorter cores (a repeated sign always exists). This proves every bare word fixed.

Finally at each bare word the equal-count fiber is a Cartesian product of integer chains on its free finite-gap coordinates. A unit at coordinate j embeds in the bare word obtained by inserting a single plus ray at coordinate i exactly when j=i. Indeed all but one target ray must be matched, the admissible gap point cannot lie in either matched adjacent ray (cofinality/coinitiality), and the unmatched plus must occupy precisely that gap. Distinct admissible gaps have distinct numbers of preceding minus rays, so their insertion words differ. Insertion at an allowed exterior gap preserves the mandatory endpoint(s); at an interior gap it does so automatically. Thus these fixed bare probes fix each unit. Its axis of multiples is a well-ordered chain characterized by its unique unit predecessor, and all coordinates are determined by the multiples below an element. This completes internal rigidity for every nontrivial gap type.

Each top-word fiber is a product of the invariant gap axes, all now pointwise fixed. Every element is the unique least upper bound *within the fiber* of its coordinate-axis components. Therefore all elements of the fiber are fixed. Together with the rank-zero and rank-one result, this proves rank-two rigidity. The prior indecomposable induction (Theorem C) with r=3 now fixes all rank-three indecomposables. QED.

## 8. Scope, known decomposition and next step

The theorem is a new author-level extension of the repository's rank-one result. It does not claim that finite-rank decomposition itself is new: Jullien's unique minimal decomposition of scattered orders and signed-tree representations are classical; see, e.g., [On bi-embeddable categoricity of algebraic structures](https://doi.org/10.1016/j.apal.2021.103060), and [Euclidean algorithm for a class of linear orders](https://www.sciencedirect.com/science/article/abs/pii/S0012365X23003254). The mathematical contribution here is order-theoretic *pointwise fixation*, including mixed powers, all top words and every gap, not merely representation. Bounded literature lookups for generalized subword automorphisms and scattered-order decomposition on 2026-12-05 found prior results about those related structures, not a resolution of MO 518417 or this exact rank-two theorem; priority remains provisional.

No independent review or formal kernel check is claimed. The next finite-rank obligation is rank-three concatenations. The successful ingredients are least-upper-bound probes for top powers, a weighted minimal-letter insertion rule, and local gap-axis reconstruction. They require new work at higher ranks: the minimal downsets of higher top types may not separate them, and bounded-side languages no longer have a binary-ray description. Infinite-rank countable orders and other infinite cardinals remain open. No original-solution count increment.
