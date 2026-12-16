# General exact maximal-frontier algorithm and bounded-spread theorem

Agent 24, 2026-12-02, issue #1589. Complements [shallow reduction and exact three-leaf classification](pareto-max-three-leaf-agent24.md) and [arbitrary-p linear subfrontier and compression](general-maximal-frontier-agent24.md). Independent review and priority pending; no new original-problem count.

## Statements

For each fixed p>=1, the complete coefficientwise maximal connected zero-forcing polynomial frontier of unicyclic graphs of order n and p leaves is computable by an exact algorithm with O_p(n^(2p-1)) explicitly described shallow candidates and O_p(n^(4p-1)) elementary integer coefficient operations (a conservative bound including pairwise comparison). Each candidate has a witness graph specified by finite root/terminal-parent patterns and integer parameters. Thus this is a complete uniform fixed-leaf-count algorithm, not a graph-enumeration heuristic.

There is a stronger structural theorem when the occupied cycle roots form one consecutive block (the case of all cycle roots occupied is included):

* If a terminal path at a hard cycle root or at a satellite is at least two vertices shorter than any other terminal path, transferring one vertex from the longer to the shorter path strictly increases the polynomial coefficientwise.
* If a terminal path at a soft cycle root is at least four vertices shorter than any other terminal path, the same strict improvement holds.

Here a hard root has at least two descendant leaves, a soft root exactly one. Consequently, in any maximal polynomial within the consecutive-root class, all terminal-path lengths differ by at most three, and every hard-parent path is within one of the maximum. Together with the general groupwise balancing theorem, this gives O_p(n) explicit candidates and an O_p(n^3) exact coefficient-arithmetic algorithm for the frontier of the consecutive-root class, including satellites.

Every globally maximal value represented by a graph with <=2 occupied roots, or with all occupied roots hard, can in fact be represented by a consecutive, direct-terminal-path graph from this bounded-spread list. Full global compression of arbitrary mixed-root and unequal singleton graphs is not asserted. If it is proved, the O_p(n) algorithm immediately becomes complete globally for all p, without a new balancing proof.

## 1. Two-arm transfer identity

Use the white-size polynomial, the suffix-mask criterion from the earlier manuscript, and U_j=1+x+...+x^j. For two terminal paths of lengths a<=b-2, keep the rest of the graph fixed. Condition on whether each of these two paths is wholly white (marked at its parent) or only partially white. The entire polynomial can be written exactly as

    A U_(a-1) U_(b-1) + B x^a U_(b-1)
      + C U_(a-1) x^b + D x^(a+b),

where A,B,C,D are nonnegative polynomials determined by the choices on the other paths, the cycle gaps, and admissibility of each of the four full/partial statuses. They do not depend on a,b; all partial suffixes at a path have the same forcing feasibility. The expression also applies to paths at the same terminal parent, when D=0.

Transfer one vertex from b to a, keeping both lengths positive. With d=b-a>=2, the difference new minus old is

    x^a [ A U_(d-2) - B + x^(d-1) C ].                  (1)

Indeed the partial-partial product increases by x^a U_(d-2); the full-partial term decreases by x^a; the partial-full term increases by x^(b-1); the full-full term is unchanged. The polynomial C is nonzero: select the entire cycle, all mandatory vertices, and all other paths fully blue while making the b path wholly white. That is a legal single-full-path configuration.

For a recipient at a hard root or satellite, B<=A, coefficientwise. Changing a full recipient path to partial only removes a full-child constraint and possibly a cycle mark; it cannot change the mandatory status of a hard root or satellite. The same cycle gaps and all other suffix choices remain legal. Thus (1) is coefficientwise nonnegative and nonzero for every d>=2, irrespective of placement of the occupied roots.

## 2. Soft recipient at consecutive occupied roots

Let the recipient path be at soft root r, and assume all occupied roots form a consecutive block. If p>=2 and k=1 occupied root, it is hard, so the soft case only requires k>=2. Fix all other suffix states (including the b path partial, as in A,B). We claim

    B <= (1+x+x^2) A.                                  (2)

This holds separately for each fixed state of the other paths, hence after summing their weights.

Every legal gap for r full that avoids r remains legal for r partial, with unchanged length. For gaps containing r, at most two occupied roots can be strictly inside the gap, since each such root must be soft and full, hence marked; the marked positions must fit in two consecutive places. There is only one possible bare run (possibly empty).

If r is an end vertex of the white gap, remove r from that gap. The new gap has length one less and is legal when r is partial: its closed interval is a subset of the old one and the r mark has disappeared. If the new gap is empty it is also legal. This map is injective among these gaps, for the removed vertex is fixed and is adjacent to a unique end of the new nonempty interval (adjacent to both would require the other c-1 vertices, impossible since the old length was <=c-2). The empty image comes only from the singleton gap {r}.

If r is an interior vertex of the gap, then r must be at the boundary of the occupied block. Otherwise both its cycle neighbors would be occupied, giving at least three interior marked vertices. One side of the gap extends into the bare run, and the other side contains precisely one additional occupied root s, adjacent to r; it cannot extend farther on that side. For k=2, extending through s into the same bare run on its other side is also impossible: that would leave all occupied roots inside, but could it be a proper gap? In this k=2 case with p>=2 both roots soft means p=2, while the b path is partial in the comparison A,B, so s is mandatory and cannot be inside. If s is hard it cannot be inside either. Thus the interior case requiring two occupied roots only occurs for k>=3. Remove r and s from the short end. The remaining nonempty bare gap has length two less; its closed interval again is a subset of the old interval and r is unmarked. The map is injective because r and its occupied-side neighbor s are fixed, and the removed pair is uniquely recovered by extension of the remaining bare interval.

These three classes inject into legal gaps for r partial, with respective length losses 0,1,2. This proves (2). For d>=4, U_(d-2)>=1+x+x^2, so (1) is nonnegative, and its C term is nonzero. This is the strict balancing move claimed.

Repeated transfers between a maximum and a minimum path when their difference is >=4 strictly improve the vector and decrease the sum of squared lengths, so terminate with spread <=3. If a hard-parent path is shorter than the maximum by >=2, the first theorem permits a further strict transfer, still never increasing spread. Finally groupwise balancing within each terminal parent preserves the spread. Hence the asserted bounds describe an upward-cofinal family at fixed root pattern and cycle placement.

## 3. Exact general candidate algorithm

First apply the earlier general shallow reduction to any graph, preserving n,p,c and dominating its polynomial. There are k<=p occupied roots in cyclic order. A root type is specified by a nonnegative direct-arm count d and a multiset of satellite arm counts q_1,...,q_m>=2, with d+sum q_i>=1. All root types together have p arms and at most floor(p/2) satellites. For each fixed p only finitely many ordered patterns of these types exist.

For each pattern let m be its total satellite count, r be the number of nonempty terminal parents (direct root groups and satellite groups). Both r,k<=p. The cycle has bare-run lengths b_1,...,b_k>=0; each parent j with q_j arms has total terminal path length s_j>=q_j, uniquely determining its balanced multiset of lengths. The vertex-count equation is

    sum_i b_i + sum_j (s_j-q_j) = n-k-m-p,

and k+sum b_i>=3. Thus there are O_p(n^(k+r-1))<=O_p(n^(2p-1)) integer assignments. Each is realized by a simple connected unicyclic graph. Cyclic rotations may be identified to reduce duplicates, but this is not needed for completeness.

For each parent of lengths l_i, its unmarked and marked off-cycle polynomials are

    A_parent=product_i U_(l_i-1),
    B_parent=sum_i x^l_i product_(j!=i) U_(l_j-1).

The root's corresponding A_i,B_i multiply these direct-parent factors by every attached satellite's factor A_parent+B_parent. If it has no direct arms, take the direct factors 1,0. A satellite is always initially blue, so contributes no extra white vertex. For each subset S of marked occupied roots, choose the root weight B_i if marked, otherwise A_i. The hard roots and unmarked soft roots are mandatory blue. Count all nonempty cycle gaps avoiding mandatory roots and whose marked positions in the closed interval fit in two consecutive positions, as well as the empty gap. Multiply the gap polynomial by the product of root weights and sum over S. This is the exact white-size polynomial by the suffix-mask criterion.

At fixed p there are <=2^p masks. Checking all O(c^2) cycle gaps is O_p(n^2) elementary operations (the interval contains a marked root at an explicitly computable modular offset). Polynomial products and convolutions are O_p(n^2) by schoolbook multiplication. Thus all candidates can be evaluated in O_p(n^(2p+1)) operations. The exact maximal filter can maintain a dictionary of currently undominated vectors: discard a new candidate if dominated or equal; otherwise remove every old vector it dominates and insert it. This gives O_p(n^(4p-1)) operations by the conservative all-pairs bound with O(n) per comparison (p=1 also meets the stated bound). Coefficient integers have O_p(log n) bits since there are at most (n+1)^p(1+n^2) suffix-and-gap choices. The candidates are upward-cofinal and realizable, so their maximal values are exactly the global maximal frontier.

For the consecutive-only version, put all bare vertices in the final run (rotate the root pattern). For each c and root pattern, write every path length as q+delta_i with 0<=delta_i<=3 and some delta_i=0. The total path length n-c-m determines q, and we retain only positive integer q and groupwise-balanced patterns. There are <=4^p choices for the relative offsets, hence O_p(n) candidates. Sections 1–2 show these are upward-cofinal within the consecutive-root class; no unproved compression assumption is needed for that restricted statement. Evaluation and pairwise filtering are O_p(n^3).

## 4. Two-root compression and promotion for arbitrary p

For k=1, satellite promotion was proved in the earlier all-hard theorem (p=1 is just a lollipop). For k=2, if both roots are hard, the all-hard compression/promotion theorem applies. If both are soft, p=2 and the exact two-leaf analysis applies. Suppose hard r and soft s. At fixed suffix-mask status, if s is partial both roots mandatory, the length-m gap count is (d-m)_+ +(c-d-m)_+, maximized at adjacency. If s full and r unmarked, all c-m gaps avoiding r are legal regardless of d. If both marked, at adjacency all those gaps are legal except one at m=c-2 (the long arc between the adjacent marked endpoints). At nonadjacency the two m=c-2 gaps are both invalid; for smaller m the adjacent case is already at the upper bound c-m. Hence moving r,s adjacent weakly dominates for every fixed suffix choice.

Promote every satellite of r by inserting the satellite vertices along the edge rs, deleting their old root edges, retaining terminal paths. Old legal gaps avoid r; when they contain s, s is full and the possible new endpoint mark at the last promoted satellite is adjacent to s. No other old occupied root can be in that gap, and all other promoted vertices are blue outside the closed interval. When the old gap does not contain s, the edge rs has both endpoints blue and insertion leaves its closed interval unchanged. Thus keeping all promoted satellites blue and preserving the old gap and suffix choices is a white-size preserving injection. If r loses all direct arms, it becomes bare and the one-white coefficient strictly increases, because c grows by m but the occupied-root count grows by only m-1. Hence this case cannot occur in a globally maximal graph. Otherwise the occupied roots after promotion form a consecutive block with direct attachments only.

More generally, for all-hard initial roots the earlier promotion theorem places all satellites on an edge in the consecutive block, and any old root becoming bare again strictly increases the one-white coefficient. For k=1 with no direct arms, the same holds. Therefore a globally maximal polynomial attained with <=2 occupied roots or all roots hard has a representative in the direct, consecutive bounded-spread list.

## 5. Executable exact solution and limits

[Exact algorithm](../sims/pareto_max_all_p_agent24.py) implements the general and consecutive-only candidate generators, exact suffix-mask polynomials, and a Pareto filter, reporting a graph witness for every maximal vector when --vectors is used. It is dependency-free except for importing the earlier repository polynomial utilities. The command

    python pareto_max_all_p_agent24.py 18 4 --vectors

computes the complete p=4, n=18 frontier (31 maximal values, 15,254 general shallow candidates after cyclic rotation). The optional --consecutive-only mode tests only 1,966 candidates at that order and happens to give the same set. The independent graph-atlas replay agreed at all 10 feasible (n,p) pairs in the atlas, the general algorithm agreed with the proved p=3 formula at n=6..15, and full versus consecutive-only p=4 frontiers agreed at every n=7..18 (counts 3,4,4,6,12,15,17,19,23,27,29,31). The separate transfer diagnostic passed 985 nontrivial random transfers. These are diagnostics, not a proof of global consecutive compression for p=4 or higher. That issue remains open; the unrestricted algorithm is mathematically complete regardless.
