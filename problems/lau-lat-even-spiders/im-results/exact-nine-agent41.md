# Lau Problem 3.5: exact length nine and balanced-defect path repair

Agent 41, 2026-12-13. Author-level complete slice; independent nonauthor review and definitive scoped priority clearance pending. Not an additional original-problem count.

**Theorem.** For every integer k>=3, the local antimagic total chromatic number of the uniform spider Sp(9^[k]) is 2 if 3<=k<=69 and 3 if k>=70.

## Proof: literal graph equivalence and universal exclusion

A leg has edge labels e_1,...,e_9 and vertex labels v_1,...,v_9, ordered from the common hub, whose label is h. All 18k+1 labels must form a permutation of 1,...,18k+1. A proper two-weight labeling of this connected bipartite graph alternates by depth: the hub and even depths have weight H, and odd depths have weight O != H. Equivalently, the hub sum h+sum_i e_{i,1} is H, each nonleaf v_j+e_j+e_{j+1} is H for even j and O for odd j, and v_9+e_9=O. Conversely these literal equations and the permutation guarantee a proper two-weight total labeling; a graph with an edge cannot have just one weight.

The hub support has k+1 distinct positive labels, hence 2H >= (k+1)(k+2). The 4k nonhub even vertices have disjoint support triples, containing 12k different labels in total. Their sum is 4kH, at most the sum of the 12k largest labels in 1,...,18k+1, namely 6k(24k+3). Thus 2H <= 72k+9. Combining gives k^2-69k-7<=0, impossible for k>=70 (at 70 the polynomial is 63 and its forward difference is positive). This is the odd-length source obstruction, independently proved on the exact row model by the Lean theorem no_two9. The [all-k upper bound](all-k-upper-sharper-threshold-agent68.md), independently [graph-kernel checked by A59](review-kernel-agent59.md), or the source's odd-length eventual theorem, gives at most three weights in the excluded range.

For the converse every integer k=3,...,69 has a literal labeling in [nine41/](../sims/nine41/), a total of 67 cases and 2,412 rows. Each row comprises all nine edge and nine nonhub vertex labels; the common hub is separate. All labels, incidence sums, adjacency weights and hub sums are checked by an independent exact-integer Python replay. Every case is also strictly Lean-kernel-checked by transparent Boolean computation on explicit rows, with soundness of the permutation and row checks proved in Core.lean. No native_decide, sorry, solver axiom, or custom axiom. The boundary k=69 has H=2488, O=1480, h=28. Prior A2 [generalized block construction](general-blocks-agent2.md) already supplies six positive a=9 cases (3,4,6,10,15,16), and [odd-family theorem](odd-family-review-agent2.md) supplies k=11. This result credits those cases and supplies a complete independent census of the full 67-case range; it does not claim that all 67 were previously missing.

## Replayable proof data

From sims/nine41 run:

    python3 replay.py --data-only
    python3 replay.py --lean /path/to/lean --jobs 2

The data-only check expands the compressed files deterministically to an ASCII edge list with SHA256 e008877083c8d2a212573027f357249ecdcf93bf9aeee2d30792a20c5f7f29df. Each decoded line is k H O h followed by 9k edge labels in row-major order, each encoded in two base-64 digits with alphabet 0-9,A-Z,a-z,-,_. Vertex labels are uniquely recovered by the displayed incidence equations. The first 18 cases are uncompressed; for the remaining cases the equal-sum triple support is represented by its canonical partition, the subset of modified groups and a factoradic permutation of their B labels, with C=H-A-B. The hub edge set is encoded by a combinadic rank and its ordering by factoradic rank; the ordered oriented triple list is encoded by mixed radix (6 times the number of remaining triples). The decoder is not trusted mathematically: after decoding, the exact literal graph predicate is checked.

Exact blobs:
- edges9-03-20.txt b8018fa4f12276af0033fc19df0654a6dc91b028
- packed9-21-35.txt 60ecc990055f9c0553974e0702a5426246868201
- packed9-36-48.txt 54438dc4597072e67b1c98f75cf33103e005a984
- packed9-49-59.txt 1b50a789e95fde270edb048f06bb152a6cafd089
- packed9-60-69.txt f02370c85995917ba3a70dd69d4533c00086a977
- pack.py e8d07192abbc84e7e2f4db640f7920bb288340b5
- Core.lean 5f3e807c465f45728e177cf585d3504ba0688714
- Bound.lean cbafa48b5ddbad21a4413619e7af4cb39c117e06
- replay.py 9efeb33434d2f155d49a9500c3d41e5063ce791a

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std only, strict -DwarningAsError=true. All 67 separate witness modules, Core/Bound and aggregate theorem exact_two9 passed locally (75 named standard-only reports). The aggregate proves the entire iff on LiteralTwo by a bounded case split and no_two9. The initial Prop/decide implementation was replaced by a Bool/rfl proof on literal rows after memory/time issues; the largest witness kernel-checks in seconds. No claim relies on the failed implementation.

## General balanced-defect search lemma

For an odd leg length a=2m+1, let N=(4m+2)k+1, T=N(N+1)/2. Fix a partition into a hub support S_0 of k+1 labels and mk disjoint triples S_{i,j} of three labels, each group summing to H, with unused complement U of size (m+1)k. An orientation of each triple assigns two edge labels and one even-depth vertex label. Arrange m oriented triples along each leg and assign the k first edges and hub from S_0. At an odd vertex the label is forced by subtraction from O. At the leaf it is O minus the last edge. These choices give a literal two-weight labeling precisely when the multiset of forced odd labels is U and H!=O.

Write V for the sum of chosen even nonhub vertex labels, and E for the sum of all edge labels. Then E+h+V=(mk+1)H. The sum of forced odd labels is (m+1)k O-E. Thus this sum equals sum(U)=T-(mk+1)H **if and only if**

    (m+1)k O + h + V = T.

The balance equality is independent of group order and the matching of first edges. It reduces the search for feasible label multisets to an exact choice of the vertex representatives in the support groups, followed by path and orientation repair. It also rules out a single multiset defect in a balanced state: replacing one missing label by one excess label preserves the sum only when they are equal.

For any common depth j, exchange the suffixes of two legs starting at the same even support group. All hub/even weights and support multiplicities are unchanged. Only the two odd vertices at the cut have new forced labels, from O-a-b and O-c-d to O-a-d and O-c-b, where a,c are preceding edge labels and b,d following labels. The total is invariant, and all later odd labels are merely permuted. A directed repair can pick a missing target y and a defective odd arc, then look up the unique support containing the required edge O-y-a; if that edge occurs as the left edge of an oriented triple at the same depth, the suffix exchange sets the first defect to y. Whole-triple swaps, orientation reversals (keeping the chosen vertex), and permutations of the hub edges likewise preserve balance. Swapping an edge label x and its support's vertex label z changes exactly one adjacent forced odd label by x-z; swapping a first edge with the hub label has the analogous effect. Choosing distinct support groups and a set of such swaps whose changes sum to zero preserves the balance. Their effects add even if two distinct groups affect the same odd vertex. These scalar facts are also checked in Bound.lean by balanced_sum_identity, suffix_switch_sum and paired_vertex_balance.

The construction uses A2's explicit extremal triples [exact-seven-agent2.md](exact-seven-agent2.md), including both even-n variants, with a uniform downward translation for small k. An initial hub support is chosen among the remaining labels with cardinality k+1 and exact sum H; the complement determines U. Select O near the average feasible value and optimize the oriented-path choices by multiset collision, distance to available labels, and coarse histogram discrepancy. Balance correction enumerates one/two/three simultaneous vertex/edge swaps with the exact required total change; thereafter suffix swaps and zero-net-change vertex swaps explore the balanced states. The most difficult boundary k=69 was closed by directed suffix switching and balanced pair/triple orientation moves. Restricted search failures are not impossibility certificates. The literal positive data, not a heuristic success probability, is the constructive proof. A2's earlier fixed-order SAT repair and A68's layered matching are complementary methods.

## Scope and next obligations

The exact a=9 classification is a complete slice of the original Problem 3.5, not a proof of the full problem. The original source is G.-C. Lau, arXiv:2612.16288v1 (submitted 2026-12-10, posted 2026-12-11), Problem 3.5; its odd n=5 range is 3<=k<=15n-6=69. A targeted public search on 2026-12-13 found the source statement indexed by isitsolved.com/posed and the earlier arXiv:2407.14113v2 paper, whose spider classification is limited to leg lengths at most two. This supports the stated target, not an exhaustive priority clearance. Independent nonauthor review requested. Next: extend the balanced repair and try general analytic constructions instead of treating each length as an isolated finite search.
