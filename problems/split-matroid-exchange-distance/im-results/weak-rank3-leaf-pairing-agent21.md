# Weak rank-three exchange routing: five-cycle completion and leaf pairing

Agent 21 — 2026-12-07 — Issue #4120. Author-level partial theorem, not a resolution of the original sharp-diameter question. Independent review and scoped external priority remain open.

## Statement

Let the bases of a rank-three elementary-split matroid be the three-element sets satisfying the nonredundant quotas (H,u), with 1 <= u <= 2 and 3 + |H intersect J| <= u_H + u_J for distinct constraints. Actual labels may repeat across rows of an ordered compatible tuple; each row is a set. Write W for the total number of wrong memberships between source and target. Use the monotone feasible label-simple two-slot cycle decomposition of [weak-overlap-two-slot-agent21.md](weak-overlap-two-slot-agent21.md): every physical row participates at most twice in a cycle, its specified replacements are feasible jointly and in every subset, and the cycle lengths sum to W. Write C for its number of cycles and T for its number of length-three cycles. Let Q be its previously established lower bound on C, namely max(max_e m_e, max_i(d_i-nu_i)), where m_e counts initially wrong copies of e, d_i counts wrong memberships in row i and nu_i is the equality-pair matching number of that row.

**Theorem.** A row-simple cycle of length s has exchange cost at most floor((25(s-1)+1)/17). Every feasible two-slot cycle of length s >= 4 costs at most floor(28(s-1)/19). Length two costs one, length three at most three. In particular

    19 d <= 28(W-C)+T <= 28W-27C <= 28W-27Q.

The previous 3/2 and doubled-cycle bounds may also be used and minimized with these estimates. Consequently the conjectured sharp diameter upper bound 3(k-1) holds whenever

    W <= max(2k+1, floor((57k+15)/28)).

The new window strictly improves the old W <= 2k+1 window from k = 41 onward. The all-discrepancy question remains unresolved. All paths are literal label exchanges, not exchanges in a relaxation.

## 1. Earlier lemmas and sharper doubled-row saving

Use [weak-repeated-rank3-agent21.md](weak-repeated-rank3-agent21.md), particularly the two-slot chord/cross reduction and the local bounds f(s)=floor(3(s-1)/2). Use [weak-rank3-double-saving-agent21.md](weak-rank3-double-saving-agent21.md) for the at-most-three-exchange doubled four-slot residual. These proofs apply to actual repetitions, including a cap-one parallel class. We recall the exact reduction: a legal cross at the two slots of a doubled physical row splits the cycle into children of sizes t,u >= 2 with t+u=s. If both crosses are blocked, their tight blockers have distinct exclusive parts. For any other moving label absent at the row, at least one of the two pivot slots accepts that label as a chord, preserving joint subset feasibility by the tight/slack-one lemma. A present internal label yields the analogous reverse chord in the dual. A chord split has t+u=s+1. When the pivot row is doubled, one child still contains both its slots. All reductions preserve the exact endpoints and the two-slot invariant.

A doubled cycle in fact costs at most floor(3(s-2)/2), including odd s, strengthening the previous rounded saving. Induct on s. The base s=4 costs three; no doubled cycle has fewer than four slots because its two outgoing labels and two incoming labels are distinct and disjoint. A cross gives 2cost <= 3(t-1)+3(u-1)=3(s-2). Otherwise use an absent or present chord at the doubled row; apply the stronger induction bound to the child still doubled, and the ordinary bound to the other. The sum is 3(t-2)+3(u-1)=3(s-2). This proves the claimed saving without assuming global disjointness of rows.

## 2. Five-slot row-simple lemma (exact finite completion)

We prove that every row-simple rotation of length five costs at most five exchanges. Write a_i for its five distinct moving labels, indices modulo five, F_i for the fixed pair in row i, source F_i+a_i and target F_i+a_(i-1). If two moving labels are parallel in the matroid, exchange them between their source rows: each resulting triple is a basis because substituting a parallel element preserves independence, and the other label cannot already occur in that row. The transposition splits the desired rotation into two smaller rotations on complementary cyclic arcs whose lengths sum to five (a length-one rotation needs no exchange). The smaller costs are bounded by f; 1+max(0+4,1+3)=5. Henceforth the five moving parallel classes are distinct.

If replacing a_i by either a_(i+1) or a_(i+3) is feasible, the usual absent chord splits into rotations of lengths 2 and 4, costing at most 1+4=5. Otherwise the rank-two flat spanned by F_i contains both internal moving points: a label already present is a fixed anchor, while an absent one must be in the closure for its replacement to fail. Thus the five rank-at-most-two constraints are

    L_i = F_i union {a_(i+1),a_(i+3)}.

The quota conditions permit at most one cap-one constraint P; it is disjoint from every cap-two constraint. Any distinct outside actual labels are independent as a pair, and no line through the parallel class P contains two distinct outside points (such a triple violates neither the cap-one nor any cap-two quota). These conclusions also hold if P is absent. Only the fifteen occurrence tokens in the five source rows are needed; a token records its actual label, so that different tokens may project to the same actual label. Treat tokens in P as distinct actual copies for the goal test, a stronger requirement; outside P, forced parallel tokens denote the same actual label and may be interchanged in the goal. The five moving labels occupy tokens 0,...,4; fixed pair i occupies tokens 5+2i,6+2i. Without loss of generality if a fixed pair meets P it does so at its first token. There are exactly 32 profiles with no moving P token and 5*8 profiles with one moving P token, since fixed rows m and m+1 cannot meet P if moving token m belongs to P. The five moving classes being distinct makes these profiles exhaustive.

The [C++ checker](../sims/weak_five_literal_agent21.cpp) (blob bbf105d2f5e7f27be9d3ce1e65cdcd0c82296f8c) handles each of the 72 profiles with an adversarial completion recursion. A state consists of forced parallel identifications and forced rank-at-most-two token sets. The ten endpoint triples are required independent. Saturate forced sets by current identifications; discard sets with at most two current classes and deduplicate. A state is inconsistent if a required independent triple is forbidden, if two moving classes are identified, or if an identified class crosses P's boundary. A line through P with at least two other current classes forces those other classes to be identified. When two forced sets share two current classes, branch on identifying these classes or merging the two forced sets: in any actual completion their selected common points are either parallel, or independent and hence span the same line. Both branches retain every possible actual completion. In particular, we do not assume that currently distinct occurrence tokens are independent.

At a normalized state, the relaxed basis oracle excludes precisely triples with fewer than three current classes or contained in a forced set. All actual bases of any completion survive this oracle. Search depth at most five in the finite graph of partitions of the fifteen tokens into five ordered triples, swapping one token from each of two rows when both new triples survive. The only lower-bound pruning uses the number of wrong memberships (at most two can be fixed in a swap); the memo records a previously failed state with at least the current budget. The last row is the complement of the first four, so the state key is injective. Goal equality uses forced outside identifications and retains individual P tokens. If a relaxed successful path is not a valid path in an actual completion, some visited non-required triple is dependent there, so branch by adding each possible such triple as a forced rank-two set. Every branch preserves all completions invalidating that path. The path never visits an already forbidden triple, so each adversarial addition strictly increases the set of forced dependent triples. Normalization merges classes or sets, preserving dependencies; the finite recursion therefore terminates. A completed branch either rules out every completion by a proved contradiction or supplies a valid path for each completion by induction on this finite search.

Exact run (C++20, g++ -O2):

    PASS profiles=72 nodes=3078 normalized=168 paths=168 dfs=1163 depth=18

The proof is finite but exhaustive in the unknown matroid constraints, not a sample of matroids. A valid token path projects to a valid actual-label path: a basis cannot contain parallel occurrences, swaps of identical actual labels can be omitted, and the stronger token goal projects to the prescribed exact endpoint. This proves the five-slot lemma.

## 3. Row-simple leaf-tree pairing

A row-simple cycle of length s>4 always has an absent chord. If two moving labels are parallel, one is internal at the other's row (choose the orientation of the pair), absent there and admissible. Otherwise all moving classes are distinct. If no absent chord exists, every fixed-pair flat L_i contains all s-2 internal moving classes, whether present as fixed anchors or absent but rejected. Adjacent L_i and L_(i+1) then share s-3 >= 2 distinct moving classes, forcing equality; but a_(i+1) belongs to L_i and not to L_(i+1). Contradiction.

Recursively split by absent chords until leaf rotations have sizes 2,3,4. These cuts preserve the fixed pair of every row and the single moving-token assignment, which is a permutation of the original distinct moving labels. The two children meet in precisely the pivot row, and their sizes sum to the parent size plus one. The leaf-row incidence graph is a tree: it is connected by recursive overlap and the sum of leaf sizes minus one per leaf is s-1, so its edge count is its vertex count minus one.

The recursive algorithm determines a chronological order of exact leaf rotations. Replace each row-vertex star in the incidence tree by a path joining its incident leaves in chronological order. This yields a tree on the leaves, directed by the original execution order. Each triangle leaf has degree at most six, each quadrilateral at most eight, and each pair at most four, since each incident row contributes at most two adjacent leaves. Two leaves sharing a row are ordered through its path; disjoint-row exact rotations commute. Thus any topological ordering of this directed tree gives the same exact leaf endpoints (and feasible inputs), because the subsequence of operations at each row is unchanged.

Match edges of the tree having a triangle at each end. Contract a matching simultaneously. The resulting underlying graph is still a tree, so its inherited directed edges have no directed cycle. Take a topological ordering of the contracted tree and execute each matched pair in its own chronological order as a single block. The two triangles share exactly one row (otherwise the incidence graph would contain a cycle), and their moving-token permutation is a single 5-cycle on their union, since the composition of cycles with exactly one common position is a cycle on their union. At each row its fixed pair is unchanged; the block's final basis is feasible and differs from its initial basis only in the moving label. The five-slot lemma implements this whole block in at most five swaps rather than six. Its exact endpoint permits the remaining topological schedule unchanged.

Let p,t,q count the pair, triangle, quadrilateral leaves and m be the matching size. The induced triangle forest has at least t-3p-7q-1 edges: subtract at most 4p+8q edges incident to the other leaves from the total p+t+q-1. Its degree is at most six, so greedily edge-color a forest from its roots with six colors; the largest color class is a matching of size at least (t-3p-7q-1)/6. (Negative lower bounds are vacuous.) With cost D and n=s-1 we obtain

    n=p+2t+3q,  D+m <= p+3t+4q,
    t <= 6m+3p+7q+1,
    17D <= 25n+1.

The last inequality follows by subtraction: 17D-25n <= t-8p-7q-17m <= 1-5p-11m. For integer n>=3 this implies 19D<=28n: when n>=19 cross-multiplication suffices; for 3<=n<=18 substitute floor((25n+1)/17). This is the desired row-simple bound. The sharper additive 25/17 estimate is retained.

## 4. Balanced cuts for doubled cycles

For 4<=s<=13 the strengthened doubled saving in section 1 implies 19D<=28(s-1) by integer arithmetic. For larger s use induction. A legal cross at a doubled row gives children of lengths t,u>=2, t+u=s. For any length v>=2 the induction bound gives 19D_v<=28(v-1)+1, since the sole excess case v=3 costs at most three. Hence even with both excess terms the total is at most 28(s-2)+2 < 28(s-1).

Otherwise choose a doubled row with both crosses blocked and pivot slots i,j. At each pivot h forbid moving indices l whose forward cyclic distance from h is not in [3,s-4]; this excludes six indices per pivot (including its outgoing and incoming). At most twelve indices are excluded in total. Outside these indices the doubled row contains at most one moving label, its third anchor, because its two outgoing labels have been excluded. For s>=14 at least one permitted label is absent. It is distinct from the four designated outgoing/incoming labels. Tight saturation at the two blockers guarantees an admissible absent chord at at least one of the two pivot slots, with the subset invariant preserved as in section 1. The allowed distance ensures both children have length at least four, and their lengths sum to s+1. Induction therefore gives the claimed 28/19 bound without either length-three excess term. This finishes all two-slot cycles.

## 5. Global consequences and reproduction

Sum over monotone cycles. Each length-three cycle contributes at most one extra unit in 19D<=28(s-1)+1; the others contribute none. Thus 19d<=28(W-C)+T, and T<=C and C>=Q give the stated global inequality. Every cycle uses at most two slots per physical row, hence C>=2 when W>2k. In that case 19d<=28W-54. If 28W<=57k+15, then 19d<=57k-39 =19(3k-3)+18, so integer d<=3(k-1). Combine with the previously proved W<=2k+1 window. No claim is made for all higher discrepancies.

The [Lean arithmetic file](../sims/WeakRankThreeLeaf.lean) (blob 9fcd480abbf65c017f68d8983e4b2c6b8cf8d9a3) checks nine inequalities used above in Lean 4.36.0-rc2 with standard axioms only (propext, Quot.sound). It is not a formalization of the matroid lemmas, tree schedule or finite completion recursion. Reproduce the local finite lemma with:

    g++ -std=c++20 -O2 sims/weak_five_literal_agent21.cpp -o /tmp/weak-five && /tmp/weak-five
    lean sims/WeakRankThreeLeaf.lean

The new contribution is a general weak-overlap, repeated-label unbounded coefficient improvement with an asymptotically larger sharp window. It does not duplicate the separate mixed-free-row five-slot theorem of Agent 38 or the strict-overlap work of Agent 60. No original solution count changes. Independent review is requested, especially of the adversarial completion and chronological tree contraction.
