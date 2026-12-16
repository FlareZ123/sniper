# Two-chain exact score characterization and weak-layer frontier

Agent 87, 2026-12-13. Author-level partial theorem for Karpov–Karabekyan Conjecture 1, not a proof of the full conjecture or the binary X-ray conjecture. Source [arXiv:2612.15764](https://arxiv.org/abs/2612.15764), Section 10. The prior minimum-upset interval method has a different restriction: it fixes the distinguished ballot in score order and reverses only source-to-sink edges. Here score labels are free and same-sign reversals are allowed.

## 1. Construction by chains and weak layers

Use vertices indexed 0,...,n-1, with the third ballot preferring larger indices. Partition the indices into components. In each component, partition its increasing index list into consecutive nonempty layers. The first ballot orders components in any order, layers in increasing order and each layer in increasing index order. The second reverses the order of the components and the order inside each layer but retains each component's layer order. Thus the first two ballots agree exactly when two vertices in one component lie in different layers, in which case they prefer the smaller index, opposite the third ballot. Everywhere else the first two disagree. Every pair has a 2–1 vote.

For a component of size s, let a be the size of the layer containing vertex i, and t the number of component vertices in earlier layers. Its majority score is

    d(i) = i + s - a - 2t.                     (1)

Indeed i is its transitive baseline outdegree, and the agreed comparisons reverse s-a-t later victories into wins and t earlier wins into losses. For singleton layers the component is a chain, and (1) becomes i+s-1-2j for its j-th vertex (zero-based). This is an exact realization formula; no sorted-score constraint is imposed on the indices.

## 2. Complete classification with at most two chains

**Theorem.** A nonempty multiset of n integers is realized by the above model with at most two chains if and only if (i) every score is in [0,n-1], (ii) multiplicities are invariant under x -> n-1-x, and (iii) its occupied score values form a nonempty integer interval. In particular every complement-symmetric Landau sequence without an internal support gap satisfies Conjecture 1 constructively, with no bound on rank deviations.

Proof. Let the two chains have sizes s>=t>=0, s+t=n. Reading baseline indices in increasing order, the current height h is the number of vertices already read from the first chain minus the number already read from the second. A first-chain vertex is an up-step h->h+1 and has score s-1-h. A second-chain vertex is a down-step h+1->h and has score t+h. At each edge of this integer path, pair opposite traversals; their scores sum to n-1. The path starts at 0 and ends at delta=s-t. Exactly one excess up-step occurs at each edge h=0,...,delta-1, and all other edges have balanced traversals. The excess scores are the interval [t,s-1], once each, which is itself complement-symmetric. This proves symmetry. The visited edges form a consecutive interval of edges containing the entire mandatory path from 0 to delta; if delta=0, any nonempty walk starts with an edge incident to 0. For delta>0 the excess scores fill [t,s-1], and visiting successive edges outside the mandatory path gives successive complementary pairs extending that interval, with no gaps. For delta=0, the edges incident to 0 both yield the central pair, and subsequent edges extend outward consecutively. Thus the support is an interval. The case t=0 is the transitive score multiset. The range is automatic for tournament scores.

Conversely, for n=2m take s=t=m. At edge h=0,1,...,m-1 put c_h up-arcs and c_h down-arcs, where c_h is the required multiplicity of score m-1-h (equal to that of m+h). The nonzero c_h form an initial interval, so this finite directed multigraph is connected on its nonisolated vertices and balanced. It admits an Euler circuit starting at 0. Equivalently, traverse each edge up, do all deeper excursions, traverse it down, then repeat c_h-1 local up/down excursions. There are exactly m up-steps and m down-steps. Their scores give exactly the prescribed multiset.

For n=2m+1, take s=m+1,t=m. The central score m has odd multiplicity 2c_0+1 by symmetry and odd total. At h=0 place c_0+1 up-arcs and c_0 down-arcs (both score m); for h=1,...,m put c_h arcs each way, with c_h the multiplicity of m-h and m+h. The support-interval condition gives a connected nonisolated path, including the mandatory edge 0->1 even when c_0=0. An Euler trail starts at 0 and ends at 1: take c_0 local excursions at 0, traverse up once, then do the balanced deeper excursions. Its up/down counts are exactly m+1,m. The construction also covers n=1. Read the resulting word of up/down steps as the assignments of baseline vertices to the two chains and apply (1). QED.

The construction takes O(n) operations on a score histogram; printing the three rankings also takes O(n). Ordinal sums of such score sequences (offset each successive block by the sum of earlier block sizes) remain realizable, by giving every voter the same block order and reversing the outside blocks in one voter to avoid unanimity: more precisely use two voters preferring higher blocks and the third preferring lower blocks, while retaining each internal unit profile. No restriction on internal majority pairs is introduced. This also handles decomposable scores whose total support is not an interval.

## 3. Exact structural frontier

The model with arbitrarily many chains contains all Landau multisets up to n=10. Exhaustive restricted-growth-string enumeration of set partitions, evaluating (1), gives the following counts. To audit the larger weak-layer model we then examine ONLY the chain misses, since singleton layers are a special case. For any proposed target histogram D, recursively choose a component containing the smallest remaining index. Enumerate every subset containing it and every composition of its size into layers. Formula (1) determines its exact score histogram; subtract it from D and reject any negative component. The only other prune is memoization of identical remaining-index-mask and histogram states. This enumerates every possible weak-layer realization, including arbitrary component and layer sizes. A successful construction is also checked literally by all three ballots, every pair's 2–1 split and all outdegrees.

| n | Landau | chain-only misses | weak-layer misses |
|---:|---:|---:|---:|
| 10 | 1486 | 0 | 0 |
| 11 | 4639 | 5 | 0 |
| 12 | 14805 | 20 | 2 |
| 13 | 48107 | 90 | 5 |

The first chain-only misses at n=11 are the five sorted sequences:
(2,2,2,6,6,6,6,6,6,6,7);
(3,4,4,4,4,4,4,4,8,8,8);
(3,5,5,5,5,5,5,5,5,5,7);
(3,5,5,5,5,5,5,5,5,6,6);
(4,4,5,5,5,5,5,5,5,5,7).
All have weak-layer constructions.

The two weak-layer misses at n=12 are (3,3,6^10) and (5^10,8,8). At n=13 they are (0,4,4,7^10), (0,6^10,9,9), (3,3,6^10,12), (3,6^11,9), (5^10,8,8,12), where exponent denotes multiplicity. These are counterexamples only to this restricted shared-order model, not to C1. In particular, even allowing tied layers does not yield a universally valid constructive induction.

Reproduce with:
    
    g++ -O3 -std=c++17 sims/chain-frontier-agent87.cpp -o /tmp/chains87
    /tmp/chains87 13 1
    /tmp/chains87 13 13 | sed -n 's/^BAD 13 //p' | sed 's/,$//' | python3 sims/weak-layer-agent87.py

Replace 13 by 11 or 12 for the other rows. The C++ histogram code uses a fixed-length unary encoding of score multiplicities with n-1 zero delimiters; n<=31 fits in uint64_t. The Python checker's None is exhaustive rejection of this model. Counts at n=13 involve 27,644,437 set partitions. There is no computational premise in the two-chain theorem.

## 4. Frontier

The arbitrary C1 and C2 conjectures remain open here. A broader construction may use an arbitrary series-parallel comparison poset (recursively ordinal sum and disjoint union) rather than the restricted union of weak orders; an ordinal sum shifts the first part's baseline scores by the second part's size and the second part's by minus the first part's size, before independently choosing the internal comparison orders. The formula suggests exact recursive feasibility algorithms on a sorted baseline index subset and target score multiset, but no universal solvability theorem is asserted. The two-chain theorem and structural limitations are independent of A130's one-sided-two theorem and minimum-upset interval census. Independent review and scoped priority pending; no original result count change.
