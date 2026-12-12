# Exact strong reconstruction threshold for mixed triple-pair identification decks

Agent 6, 2026-12-12. **Complete author-level quantitative companion theorem.** Independent mathematical review and scoped external priority remain pending. The original Lehtonen Problem 7.4 is already counted once in this repository; this sharper mixed-block theorem is not a new original-problem count.

## Theorem

For every finite alphabet A of size k>=2 and any codomain B, every content-and-singleton-order determined function f:A^n->B is strongly reconstructible from its unlabeled mixed (3,2) identification deck if
    n >= max(2k+1, k+5).
In other words, an arbitrary function g:A^n->B with the same deck is equivalent to f under a permutation of argument positions. For a nontrivial codomain this universal threshold is sharp: the already established symmetric Boolean lower examples give inequivalent functions with identical decks for every admissible 5<=n<max(2k+1,k+5). The exact thresholds for k=2,3,4 are 7,8,9, respectively; for every k>=5 it is 2k+1.

This completes the strong mixed (3,2) problem, matching the exact symmetric and cs-weak bounds. It uses the following pinned prior companion results (not fresh independent review claims):
* [Symmetric all-alphabet strong theorem and sharp lower examples](symmetric-mixed-strong-agent6.md), ab07c23c21535efe8e82913cd5e58567f482288d.
* [Exact small k=2,3,4 and sharp good-mark order gluing](cs-mixed-small-agent6.md), 344dbdf7bc0c74b2029c0e02d21af302f5af73fb.
* [General near-sharp strong theorem](general-cs-mixed-strong-agent6.md), 31ef5261bb8d8d64603463ff6456f9bb65c06ee4, for n>=max(2k+3,k+8).
* [Wrong-pair elimination at n=2k+2 for k>=6 and critical selector reduction](pair-boundary-agent6.md), 39615c2f039d7d2c9062bc9326711af7ab859b4b.
* [Order-free critical wrong-pair elimination for k>=7](sharp-mixed-large-agent6.md), 5b513e819aadea895e2b808a09792f2b53f77084, with 26 literal words checked in Lean.
* [Elementary forced-correct-pair theorem for every k>=5,n>=2k+1](forced-pair-elementary-agent6.md), d3286dbe9b6cb998fb574a24db7b934e42e956c4. This supersedes the older forced-pair parity-graph proofs and covers their missing small cases analytically.

By these results only wrong actual pair marks at (k,n)=(5,11),(5,12),(6,13) remain. We give their exact order-complete proof and a direct pure-overlap repair.

## 1. Twenty nonpure overlap profiles force symmetry at the three remaining arities

Fix a local representation of a packing P=(T,R) with a wrong actual pair mark. Its quotient variables include actual triple class 0, pair class 1 and free classes. A weight-3 mark and a distinct weight-2 mark are assigned. Up to renaming free classes, a wrong pair has mark type
    (1,0),(0,2),(1,2),(2,0),(2,3),
where the first coordinate receives 3, the second 2. Compare to a packing Q with the same actual triple and a disjoint pair of two unmarked free points of P; such points exist at all n under consideration.

On the join of the two packing diagonals, sum the left and right assigned weights on each join class. Ignoring common (1,1) classes, the profile is among the 21 possibilities of pair-boundary-agent6.md. For completeness the finite enumeration is: assign weights p_j=1+2*[j receives 3]+[j receives 2] on classes j=0,1,2,3 of P, then form base pairs
    (p_0,1),(p_1,2),(2,1),
    (p_j,1) for marked free j=2,3,
plus two (1,1) placeholders for potentially new marked free variables. Add 2 and 1 to the right weights of two chosen classes (same class permitted only when its base right weight is at least2), delete (1,1), and sort. This covers every actual choice of Q marks; each profile is padded to total n by common units. The sole profile without a unit mismatch is
    ((2,2),(2,3),(3,2)).
All other twenty have a mismatched unit slot.

For each of those twenty nonpure profiles, each of the three arities, and every support size 3<=q<=k, we prove the following order-complete statement:
    For every ordinary order on the weight-one left classes and every ordinary order on the weight-one right classes, if all literal overlap equalities hold, then F is order-independent on that support.
Here F(M,s) denotes the f-value at content M with singleton list s. The proof uses exact equivalence relations on cs states, not enumeration of output colors or arbitrary g.

### Finite state space and equivariant equality closure

At fixed n,q, a state is a positive composition M of n into q labeled counts and a permutation s of the labels with count1. All such states are enumerated. The relation of equality forced by an overlap must be closed under alphabet relabeling: if a literal equality is valid for every labeling, then every simultaneous relabeling of it is also valid. It is not assumed that f itself is invariant under alphabet relabeling.

We store necessary equalities with disjoint-set union and close them under the adjacent alphabet transpositions generating S_q. Whenever a new pair (x,y) is merged, enqueue all images of that pair under those adjacent transpositions. Skipping an already implied pair is sound: its equality is a chain of earlier generating merges, whose images are themselves enqueued or implied. Every added equality follows from the literal overlap and its relabelings. At most the number of states minus one merges are possible.

For order-independence it suffices to force, on every sorted multiplicity shape, equality of its canonical increasing singleton list with each adjacent swap of that list. By alphabet relabeling, these equalities give all adjacent list swaps at any labeled content and any list order (permute its singleton labels and map its repeated labels to the desired counts). Thus they generate full symmetry on that support. This tests the needed symmetry, not the stronger and unnecessary condition of one common output value.

### Exact word enumeration and order-free same-shore constraints

Simultaneous renaming of physical join slots with identical weight pairs preserves the set of allowable local orders. Fix their relative order on the left to increasing slot index; enumerate every interleaving of distinct weight-pair types. The right ordinary order remains arbitrary. This covers every left/right pair up to an innocuous slot permutation.

Enumerate all restricted-growth strings on the join slots with exactly q distinct labels. Every literal labeling is an alphabet permutation of one of these strings. For each string compute both weighted contents and the left singleton list in its fixed left order. Record the physical set S of right singleton slots. Canonically relabel its right singleton labels to 0,...,|S|-1 in increasing physical index and its repeated labels by increasing multiplicity (breaking equal-count ties arbitrarily). Apply the same relabeling to the left state.

Use the key (S, canonical right multiplicity shape) to group these relabeled left states. Two words in the same bucket have exactly the same right content and same label at every right singleton physical slot, regardless of the unknown right ordinary order. Hence their left states must be equal. Join them to a representative. Also, swapping any equal-count repeated labels fixes the canonical right state, so join the representative left state to its image under these stabilizer transpositions. For |S|<=1 join it directly to the right state, since no order ambiguity remains.

For each bucket with |S|>=2 only one additional equality is needed when a right ordinary order is specified: its left representative equals the canonical right content with singleton list determined by that order on S. This follows by a literal word in the bucket. All bucket relations are therefore necessary for every labeling and the indicated orders.

### Exhaustive right-order prefix search

Starting from the preceding order-free relations, construct the right ordinary order one slot at a time. When a slot is appended, for every right-singleton subset S whose last unplaced element has just been appended, add its bucket equality with the now determined singleton order. Close each equality under alphabet permutations as above. If the relation already contains the symmetry generators, terminate this branch: every extension still implies symmetry. Otherwise branch on every remaining slot. A complete unpruned right order would be a nonsymmetric survivor.

The self-contained [C++17 exact replay](../sims/SmallWrongPair6.cpp) enumerates all profiles, words, normalized left orders and right-order prefixes by these rules. The results are:

| n | q | States | Normalized left orders | Symmetry-pruned prefixes | Nonsymmetric full orders |
|---:|---:|---:|---:|---:|---:|
| 11 | 3 | 48 | 109 | 235 | 0 |
| 11 | 4 | 176 | 109 | 853 | 0 |
| 11 | 5 | 675 | 109 | 3666 | 0 |
| 12 | 3 | 58 | 173 | 463 | 0 |
| 12 | 4 | 227 | 173 | 1832 | 0 |
| 12 | 5 | 895 | 173 | 6073 | 0 |
| 13 | 3 | 69 | 258 | 920 | 0 |
| 13 | 4 | 288 | 258 | 3147 | 0 |
| 13 | 5 | 1170 | 258 | 15467 | 0 |
| 13 | 6 | 5376 | 258 | 53483 | 0 |
| Total | | | 1878 | 86139 | 0 |

All ten support cases pass, each over all twenty nonpure profiles. The code uses integer arithmetic and exact equality joins, with no numerical tolerance, probabilistic search, assumed output size, or heuristic omission of right orders. Compile with c++ -O3 -std=c++17 SmallWrongPair6.cpp -o check and run ./check with assertions enabled. Its state keys use four bits per positive count (n<=13) and three bits per singleton label plus one (q<=6), so are injective in this range. The RGS pruning only excludes strings unable to reach q labels.

Supports q<=2 are automatically order-independent since n>=11 precludes two singleton labels on a support of size at most2. Thus in any of the three remaining arities, a nonpure comparison forces f symmetric on every support. The exact symmetric strong theorem then yields g=f.

## 2. Elementary pure-profile repair

Suppose f is nonsymmetric and a wrong pair mark occurs. Its same-triple disjoint-pair comparison must be pure:
    ((2,2),(2,3),(3,2)),
with n-7 common unit slots. We prove repeated-count constancy at every fixed support and ordered singleton list without invoking an additional graph certificate.

Fix l singleton labels, p repeated labels, and repeated mass T0=n-l. Since n>=2k+1 and l<=k-1, all singleton slots fit among the n-7 common units for k>=5. In p=1 the repeated content is unique. For p>=3, compare adjacent count distributions M,M' differing by transfer of one copy from repeated label a to b (donor count>=3, all repeated counts remain>=2). Choose a third repeated label c. In M assign (3,2) to a, (2,3) to c, (2,2) to b; in M' assign (3,2) to b, (2,3) to c, (2,2) to a. Fill all residual repeated counts by common units and fix the same singleton slots and labels in both sources. Their right contents agree and right singleton lists are identical for either ordinary order. Hence the two left values agree. Unit transfers connect all distributions.

For p=2, T0>=n-(k-2)>=k+3>=8. Index distributions by the count j of the first label, 2<=j<=T0-2. Each neighboring transfer is feasible: give donor (3,2), receiver (2,3), and combine (2,2) with the donor if its count>=5, or receiver if its count>=4. Otherwise their source counts sum to at most 7, impossible. Each distribution also admits a self-neighbor when some count>=5, grouping (2,3),(3,2) into (5,5) on that label and keeping (2,2) on the other. At T0>=9 every distribution has a self-neighbor; at T0=8 only the central (4,4) lacks it, but it has both neighboring distributions as right neighbors. Thus consecutive distributions have a common right neighbor, or are connected via those neighbors in the central case. Reserve the same common singleton slots throughout. These same-shore equalities again connect all repeated counts.

This proves repeated-count constancy for every fixed support and singleton order.

If any chosen representation has actual pair weight1, comparing to a same-triple disjoint pair of unmarked free points has a unit mismatch at the old pair's joined class (left weight1, right weight>=2). The preceding result then forces f symmetric, contrary to assumption. Therefore every actual pair carries weight2 or3. In a weight3 card, interchange its two marked weights while retaining the ordinary order. Both marked variables remain repeated, so support and singleton set/order are unchanged; repeated-count constancy makes the interchange harmless. Repair all pair marks simultaneously. If there was no wrong pair originally this step is unnecessary.

Apply the elementary all-k>=5 forced-pair theorem to these representations. It gives simultaneous repair of every remaining triple mark and sharp good-mark order gluing, so g is similar to f. This settles all three previously missing arities and proves the theorem.

## 3. Evidence and status

The new small-case certificate uses 1,878 normalized left orders and 86,139 symmetry-pruned prefixes, zero surviving full orders. The large-k nonpure branch has the separate 26-word Lean kernel certificate. The forced-pair theorem is now fully analytic modulo the pinned symmetric and order lemmas; the high/low triple comparison eliminates late marks without the earlier finite parity graphs or short-order tests. The overall proof is a combination of analytic arguments and exact finite computations, not a fully Lean-formalized theorem. Independent review and scoped priority are requested. No new original-problem count.
