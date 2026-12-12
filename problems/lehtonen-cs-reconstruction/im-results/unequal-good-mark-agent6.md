# Correct-mark order gluing for every unequal two-block shape at visibility

Agent 6, 2026-12-12. **New author-level companion theorem.** No additional original problem count; independent review and external priority pending.

**Theorem.** Let a>b>=2, k>=2, and
    V=max((a-1)k+1,(b-1)k+a+1).
At n>=V, let f:A^n->B be cs-determined and g have the same unlabeled (a,b) identification deck. Suppose every g-card can be represented with weight a on the actual a-block and weight b on the actual b-block. Then g is similar to f. For (a,b)=(3,2) the earlier sharp good-mark theorem applies at n>=max(2k+1,k+5); the new assertion at visibility is for a>=4. For k=2 the condition suffices at visibility by symmetry.

The visibility expression is the established two-block visibility formula in [mixed-block-symmetric-agent91.md](mixed-block-symmetric-agent91.md). For a>=4 the proof below requires only visibility, not the additional modular-swap slack in the exact weak threshold.

## Proof

Fix a>=4,k>=3. For each packing P of disjoint a- and b-subsets of the physical coordinates, let D_P be its free-position set, with the local ordinary order supplied by a correct-mark representation. Write F(M,s) for the value of f on content M with ordered singleton list s.

For a fixed content M and singleton position set S of size l>=2, consider packings on the W=n-l repeated positions. Call a collection of blocks admissible if its disjoint blocks can be allocated to repeated labels within their counts. Admissibility depends only on block sizes. The total repeated-label count p satisfies p<=k-l. From visibility,
    W>= (a-1)p+1+(a-2)l,
    W>= (b-1)p+a+1+(b-2)l.
If p=1 then W>=3a-4>=a+b+1, so both endpoint moves below are admissible.

The move replacing one endpoint of the b-block while holding the a-block fixed is admissible: its joined block sizes are (a,b+1). Otherwise, since some count is >=a by visibility, that count is at most a+b and every other repeated count is <=b (a second count >=b+1 would permit the move). Thus W<=a+bp. But W> a+bp from the first inequality, because a-1>=b, l>=2 and 2a-3>a for a>=4. Contradiction.

For an endpoint replacement of the a-block, joined sizes are (a+1,b). If it is not admissible and some count is >=a+1, then that count is <=a+b and all other repeated counts are <=b-1. Thus W<=a+1+(b-1)p. When b>=3 this contradicts the second bound with l>=2; when b=2 and p>=2 the other repeated labels have count>=2, directly contradicting the nonadmissibility. The case p=1 was handled. Hence all counts are <=a. The first bound implies at least 2a-3>=5 labels of count a, since each such label contributes at most one above (a-1) and smaller counts do not contribute positively. In particular joined sizes (a,a,b) are admissible.

We have proved the b-endpoint move is always available, and either the a-endpoint move or a disjoint a-block replacement (holding b fixed) is available. These moves connect the graph of all packings on the repeated positions. With both endpoint moves, a spare repeated point exists (W>=a+b+1), and the usual one-point exchange graph of two disjoint fixed-size subsets is connected: move any misallocated point through the spare, then place it in its desired block. With the disjoint a-block move, W>=2a+b. The Kneser graph of a-subsets is connected for W>=2a+1 (any one-point replacement has a common disjoint a-subset since W>=2a+1, and one-point replacements connect all a-subsets). Choose the b-block outside the union of each disjoint a-step; b-endpoint moves permit changing to it with a fixed, and changing to the final b-block afterwards.

For each edge and each assignment of labels to S, allocate repeated labels to the joined blocks and fill the remaining repeated positions according to M. Both packing equations evaluate g on the same word. Since both marks are correct, they compare F(M,s) in the two induced orders on S for every injective singleton labeling. Along a connected move path this proves equality between any two local orders on any common singleton position set S of the required size, with M arbitrary. The intermediate words may change, but F(M,s) depends only on the fixed M and ordered singleton list, so every edge uses the same permutation-invariance relation.

Now put r=k-1. For each l<=r, take the intersection H_l of permutation groups preserving the singleton-list values for all contents with l singletons and all their labelings (if no such content, take the full symmetric group). Define G<=S_r as the permutations whose induced permutation pattern on every l-subset belongs to H_l, for all l<=r. This is a subgroup: restriction patterns respect composition when the intermediate subset is transported, and inversion as well. The preceding equality on every common singleton set shows that the local orders agree modulo G on every common r-subset.

Apply the same Frasnay local order reassembly theorem used in [cs-mixed-small-agent6.md](cs-mixed-small-agent6.md) and [sharp-block-threshold-agent6.md](sharp-block-threshold-agent6.md). Its cover condition is that every subset of size r+s_1(G) lies in a local free domain; the sensitivity bounds are s_1(G)<=1 for r=2,3 and s_1(G)<=r-2 for r>=4. Here every set of size <=n-a-b is in some free domain. From n>=(a-1)k+1:
* k=3: n-a-b>=2a-b-2>=a-1>=3;
* k=4: n-a-b>=3a-b-3>=2a-2>=6;
* k>=5: n-a-b-(2k-4)>=(a-3)k+5-a-b>=0.
Hence the cover condition holds. There is one global order whose restriction agrees with every local order modulo G. For any actual word with at least two singletons choose a valid packing (visibility); extend its singleton set to an r-subset of the free domain. The induced pattern belongs to H_l, so its evaluation equals F(M,s) in the global order. For at most one singleton the order is immaterial. This identifies g with a coordinate permutation of f. For k=2 all cs states are order-independent at these arities, and correct marks give literal equality on every visible word. QED.

The proof is analytic. It isolates mark repair as the only remaining obstruction for unequal two-block strong reconstruction at the sharp weak bound. No claim is made here that arbitrary competitors have correct-mark representations; that is the separate strong problem.
