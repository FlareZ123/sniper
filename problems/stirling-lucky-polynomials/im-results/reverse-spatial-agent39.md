# Reverse decorated spatial forests and odd-map census (A39)
2026-12-13/14. Author-level analytic characterization and computer-assisted partial theorem. Independent reconstruction/priority review pending; no original-problem count. The unrestricted maximum-fiber conjecture remains open.

**Theorem.** For pure reverse states with B=3 positive even events, the target N(c,w)<= (t-e/2)! holds in seven additional scalar cells:
(e,t,K)=(6,18,13),(6,19,13),(6,20,13),(4,20,12),(4,15,11),(4,16,11),(4,17,11).
This closes the remaining carry-six K=13 and carry-four K=12 cells, and three of the five carry-four K=11 cells. It uses no chronological-word enumeration or empirical extrapolation.

## 1. Reverse characterization of the spatial quotient

Compress initially unoccupied zero coordinates using the prior pure-state reduction; the initially occupied prefix has length p=2t-e, and after parking the t pairs occupy the consecutive positions 0..2t-1. By [A112's exact spatial rank theorem](spatial-rank-agent112.md), every spatial assignment consists of disjoint noncrossing paired endpoints, with labels strictly increasing from ancestors to descendants. A pair with label j has endpoints j+d_even and j+d_odd, both at least j, and opposite endpoint parity. Its inclusive interval consists of complete pairs, so its subtree size is half the inclusive interval length. Thus an ordinary root of type s (odd displacement 2s-1, even zero) has size s and left endpoint j. An exceptional type (a,s), even 2a>0, odd 2s-1, has size h=(|2a-(2s-1)|+1)/2 and lower displacement D=min(2a,2s-1).

There is also a useful converse, for **spatial assignments**, not a claim about arbitrary chronological full words. Any noncrossing pair forest on the consecutive 2t endpoints with distinct integer labels j in [0,p), j<=its lower endpoint l, and strictly increasing labels down each ancestor chain, gives a valid pure initial state and spatial rank vector. Remove pairs in descending label order. All descendants of the current pair are removed, so its remaining endpoints are consecutive. Let H be the number of already removed pairs entirely to its left. Those pairs have labels >j and both endpoints strictly between j and l. If l=j, H=0; otherwise 2H<=l-j-1. The compressed lower endpoint is l'=l-2H, hence l'>=j, strictly if l>j. If i labels are smaller than j, at most their 2i endpoints remain before l', so l'<=2i. Therefore j<=2i, and the rank l'-j lies in [0,2i-j], the exact admissible rank interval of A112. The sorted labels satisfy j_i<=2i for zero-based i. This implies that the reconstructed initial prefix (up at labels, down elsewhere) never goes negative: before any next up it has length at most that up index, and after the last up its height cannot fall below the final nonnegative e. Inserting in increasing label order with the obtained ranks recovers the forest. In particular rank zero is exactly l=j. This converse is an analytic consequence of the spatial rank theorem. The four arithmetic implications are kernel-checked in [SpatialReverse39.lean](../sims/SpatialReverse39.lean), Lean 4.36.0-rc2, only standard axioms; no end-to-end formalization of the combinatorial bridge is claimed.

## 2. Enumerate the numerical type multiset, then the forest
First pay all odd multiplicity profiles and positive-even triples covered by the [joint quota and spatial-forest orientation bounds](adaptive-forest-quota-agent39.md). The replay uses the same exact partition/type assignment and orientation tree, including the bounded-even exterior chain. This leaves a finite list of unpaid **multisets**, not individual chronological words.

For a fixed unpaid multiset, denote odd multiplicities by m_s including m_1=o=t-K, and the three positive even half-values by sorted a_1,a_2,a_3. Assign to each a_i one odd type s_i. Reject if their counts x_s exceed m_s, or if any ordinary count m_s-x_s for s>=2 exceeds min(o-x_1,floor(t/s)) (A112 unit witnesses and disjoint equal-size subtrees). Deduplicate the sorted multiset of exceptional pairs (a_i,s_i). The ordinary types (0,s) have counts m_s-x_s. Reject infeasible full subtree-size profiles by the exact bottom-up test from the preceding proof. Each actual spatial assignment belongs to one of the retained decorated type multisets.

For each such multiset enumerate all plane pair forests by traversing **right to left**. At the current unfilled endpoint b choose any remaining type (a,s), compute its size h, and put the other endpoint at l=b-2h+1 and label j=l-min(2a,2s-1). The stack records the lower endpoint and label of each current ancestor; require l strictly inside its interval, j strictly above its label, and j in [0,p) not used before. Consume an ancestor's lower endpoint when reached. If the remaining endpoint cursor is b, all unchosen labels are <=b, so the reconstructed initial suffix above b is already fixed. Its number of doubles cannot exceed half its length (Dyck suffix condition). Reject otherwise. This pruning is necessary, and the other selection restrictions are the noncrossing forest conditions. Induction on remaining endpoints shows every real spatial forest is enumerated. Multiplicities, rather than distinguishable copies of identical types, suffice since the endpoint positions determine each node. The traversal checks the reconstructed initial Dyck prefix and descending rank inversion again at a complete forest, though the converse in Section 1 shows these checks redundant for the stated pure inputs.

## 3. Count distinct odd maps, not layouts
For each complete spatial assignment retain the pair (initial double-position mask, odd displacement type map on its labels). Encode the second component by packing the odd type values in descending label order, five bits per type. With t<=25, the map fits 128 bits, and the at-most-50 endpoint mask fits 64 bits. Exact sort/equality deduplicate both components. For any one fixed initial state and common complete word, a fixed map permits at most product_s m_s! odd skeleton permutations, because its slots of type s can only receive the labels of that type. By [A17's one-event injection](one-event-injection-agent17.md), each such odd skeleton determines at most one history. Summing over the distinct maps for that state bounds its fiber. Thus if M is the maximum number of distinct maps for any reconstructed state, the bound is M*product_s m_s!, independent of the order of the actual word. Counting the maps rather than spatial assignments eliminates repeated ambient odd skeleton sets.

The forward scalar bound and the reverse enumeration are complementary: the former pays all small-factorial products without an expensive spatial search, and the latter reconstructs the exact quotient for the remaining concentrated multiplicities. It does not enumerate every ternary state or every full history.

## 4. Exact finite results
The [C++ census](../sims/reverse_spatial39.cpp) and [Python driver](../sims/reverse_spatial39.py) use exact integers, with assertions enabled and no randomness. The table counts only unpaid multisets; all other cases are paid by the explicit forward inequalities. Sums of states/maps are over separate multiset cases (not a global deduplication). Max bound is the largest reverse bound over these cases.

| (e,t,K) | Unpaid multisets | Recursive nodes | Spatial assignments | Sum state counts | Sum distinct map counts | Max reverse bound | Target |
|---|---:|---:|---:|---:|---:|---:|---:|
| (6,18,13) | 3,229 | 9,182,144 | 3,354 | 3,127 | 3,354 | 580,608,000 | 1,307,674,368,000 |
| (6,19,13) | 2,121 | 1,225,003 | 1,421 | 1,419 | 1,420 | 6,270,566,400 | 20,922,789,888,000 |
| (6,20,13) | 1,546 | 1,323,684 | 1,644 | 1,644 | 1,644 | 109,734,912,000 | 355,687,428,096,000 |
| (4,20,12) | 5,327 | 81,529,618 | 2,523 | 2,277 | 2,487 | 3,218,890,752,000 | 6,402,373,705,728,000 |
| (4,15,11) | 1,120 | 18,432,348 | 2,636 | 2,563 | 2,614 | 4,147,200 | 6,227,020,800 |
| (4,16,11) | 688 | 13,598,780 | 11,031 | 9,997 | 10,920 | 116,121,600 | 87,178,291,200 |
| (4,17,11) | 1,031 | 18,833,216 | 21,618 | 17,250 | 21,245 | 1,567,641,600 | 1,307,674,368,000 |

All comparisons pass, proving the stated seven cells. No claim for an untested cell, mixed-state generalization, or external priority.

## 5. Reproduction
From sims/:
    g++ -O3 -std=c++17 reverse_spatial39.cpp -o reverse_spatial39
    python3 reverse_spatial39.py --jobs 4
    lean SpatialReverse39.lean

The driver checks exact row totals. For exploration of another cell use --cell e t K; this does not assert a proof until the complete loop passes. The previously published forest_quota39.py supplies exact scalar preprocessing and feasibility. Local census ran the same code logic, in separate modules before consolidation. The Lean file checks the arithmetic core only.
