# Two nonadjacent marks: exact global cover criterion and forced-defect extremum

Agent 3, 2026-12-14, issue [#587](https://github.com/FlareZ123/sniper/issues/587). **Author-level analytic theorems with exact replay; independent review and external priority pending.** These strengthen the earlier [all-maximum-clique Hall-cut theorem](golden-hall-cut-agent3.md) by imposing the actual mark defects jointly. They apply at order 23 in the branch r=13, q=L=8, nonadjacent marks, conditional on the prior candidate order and exterior exclusions. No new unrestricted order exclusion or original count is asserted.

## 1. Exact criterion including maximum cliques that use a mark

Let H have disjoint cliques Q,K of sizes q,r, r>q, and two additional nonadjacent vertices a,b. Put G=complement(H), let D=G[K union Q] be the bipartite graph of missing cross edges, and assume D has a matching saturating Q. Write M_z=N_G(z) intersect (K union Q), the base defects of mark z. Thus the base independence number in G is r. We seek the exact simultaneous property

(P) H has clique number r, and the exterior of EVERY maximum clique has clique number exactly q.

Write B=K union Q. For a vertex cover C of D of size q, its complement in B is a maximum unmarked clique of H. A mark z can extend that clique iff M_z is contained in C. Consequently the global maximum-clique cap is equivalent to no q-cover containing M_a or M_b. Both marks cannot belong to a clique of H. This is necessary and sufficient for the maximum-clique cap, since any clique using one mark can have at most r+1 vertices.

Assuming the cap, all maximum cliques split into:
* unmarked ones, with exterior C union {a,b} for a q-cover C of D;
* ones containing z, with exterior C union {other mark} for a (q+1)-cover C of D containing M_z.

The two families are exhaustive: a size-r clique containing z selects r-1 base vertices, exactly the complement of such a (q+1)-cover.

In either case its exterior contains q+2 vertices. It has clique number q in H iff its induced graph in G has minimum vertex-cover number exactly two.

For a q-cover C, abbreviate E=D[C]. If E has no edges, the exterior has cover number exactly two iff both M_a and M_b meet C. Indeed the edge ab requires at least one mark in the cover, and choosing both marks is always sufficient. If E is nonempty, ab and any edge of E are disjoint, giving cover number at least two. A cover of size two cannot contain both marks (then the base edge is uncovered). Hence exactly one of the marks z is omitted, and the sole selected base vertex u must meet every edge of E and contain M_z intersect C. Equivalently:

(i) If E is edgeless, both marks have a defect in C.
(ii) If E has an edge, at least one mark z has a service center u in C: u belongs to every edge of E, and M_z intersect C is a subset of {u}.

These conditions force E to be a star, including the single-edge case. They are stronger than the previous bound nu(E)<=1: they require an actual mark to be compatible, and check the upper as well as the lower exterior bound.

For a (q+1)-cover C containing M_z, write R=M_other intersect C. The exact exterior cover number is
    min(1+nu(D[C]), |R|+nu(D[C minus R])).
Indeed including the other mark leaves the bipartite cover problem on C; omitting it forces every vertex of R, leaving the indicated residual bipartite cover problem. Konig's theorem gives the two matching expressions. Require that their minimum be exactly two. This includes all marked maximum cliques, not just exchanges from an unmarked one.

## 2. Bounded obstruction witnesses, without enumerating maximum cliques

A given required set W of base vertices can be extended to a cover of D of size h iff
    |W| + nu(D[B minus W]) <= h <= |B|.
Necessity and sufficiency follow by including W, finding a minimum residual bipartite cover, and padding it if necessary. Thus the following forbidden configurations can be checked by ordinary bipartite matching.

For base q-covers, a lower-exterior failure has a witness W of at most six base vertices. Either there are two disjoint cut edges (four vertices), or the nonempty cut graph is a star. In the latter case, a mark fails to service it precisely if it has two distinct defects in C or a defect v in C disjoint from a cut edge. To see the latter equivalence: when the cut is nonempty and a bipartite graph has no two disjoint edges, every edge shares a common vertex. With at most one defect, failure means that this defect is not in the intersection of all cut edges. Combining one such obstruction for each mark requires at most six vertices, including one cut edge if both obstructions are pairs of defects. Any q-cover containing W fails. Conversely, every lower failure provides one of these witnesses. There is no assumption that a current partial upset stays valid after adding edges.

An upper-exterior failure for a q-cover is an independent vertex cover of D avoiding M_z for some mark. Every independent vertex cover of a bipartite graph chooses exactly one shore of each connected component (including an isolated vertex, which may be chosen or not). The size condition is a simple subset-sum dynamic program over components; an allowed shore must contain all required and no forbidden vertices in that component. Equivalently here, any component containing an unmatched K vertex must choose Q, and each balanced component can choose either shore. Thus a mark avoids some independent minimum cover iff it misses no Q vertex in the forced components and has defects on at most one shore of every balanced component.

For a marked maximum clique, a lower-exterior failure requires both nu(D[C])>=2 and |R|+nu(D[C minus R])>=3. The first is witnessed by a matching of size two. The second is witnessed by t distinct defects of the other mark and a matching of size 3-t in D avoiding the entire defect set M_other, for some t in {0,1,2,3}. The union W has at most ten vertices; test extension of M_z union W to a cover of size q+1. Conversely such a witness forces the exact cover-cost formula to exceed two. For upper failure, a cover of the exterior of size at most one either selects the other mark (so C is an independent vertex cover of size q+1 containing M_z), or selects a base vertex u. In the latter case C minus {u} must be an independent vertex cover of D-u of size q containing M_z minus {u} and avoiding M_other minus {u}. Both are precisely the component-size DP above. This also covers cost zero: an empty cover can be padded to size one.

Together with the maximum-clique cap test, these are necessary and sufficient tests for (P), for arbitrary q,r. The bounded patterns and component tests are polynomial in the base size with fixed two marks and exterior deficiency two (the replay uses literal small matching enumeration for independence, rather than a production augmenting-path algorithm). This makes simultaneous mark compatibility usable before large clique enumeration or coefficient branching.

For q-cover feasibility one can also use the earlier Hall implication lattice: choose one endpoint per matched pair, no unmatched K. A K_i is selectable iff free. Given required vertices W, close its selected K indices under directed implication and reject iff they include a forced index or a required Q index. In particular W is feasible iff each vertex is individually feasible and every pair in W is feasible. This supplies a cheap pairwise realization test for the six-vertex patterns.

## 3. Sharp forced-defect extremum

Fix a Q-saturating matching Q_i--K_i in D. An arc i->j is a missing matched cross edge Q_i--K_j. An index is forced if it can reach an unmatched K column; every q-cover selects its Q endpoint, never its K endpoint. The remaining m=q-f free indices split into k strongly connected components, of positive sizes w_i summing to m. Any allowed choice of matched K endpoints is a union of free components forming an upset of the implication arcs. These facts follow directly from the vertex-cover condition. (See the earlier Hall-cut theorem for the full derivation.)

Suppose each mark z has a positive number A_z of defects in the forced Q vertices, and B_z defects in the free Q vertices. Write M=|E(D)| and T for the number of unmarked maximum cliques. We prove:

**Every free component is incomparable with every other free component. All forced-to-free edges lie in a single forced row, if there are any. In particular T=2^k.**

Proof. Every q-cover contains all forced Q vertices. In a nonempty cut, condition (ii) requires the service center to be a forced Q vertex because either mark has a defect there. Any free intercomponent arc i->j can be crossed by an upset containing j's component but not i's (no reverse reachability). Its edge has both endpoints free, contradicting this forced center. There are no such arcs. Now select all free K endpoints and all forced Q endpoints. This is a q-cover. Its cut edges are exactly the forced-to-free edges. If nonempty, all have the same forced Q center u. The free component choices are now independent, yielding T=2^k.

Let I be the active components containing at least one target of row u. The cut for a singleton component i in I is nonempty. To serve it a mark must have exactly the one forced Q defect u, have all B_z free Q defects inside component i, and have no defects in its selected free K endpoints. More generally, let P_z be the set of free components containing a Q defect of z and R_z the set containing a matched K defect. A mark with sole forced Q defect u serves precisely the active cuts S with
    P_z subset S, and S intersect R_z empty.
The union of these two Boolean intervals must cover all S with S intersect I nonempty. This is the exact simultaneous compatibility condition for all unmarked nonempty cuts in this branch; edge-free cuts satisfy (i) automatically. Section 1 still checks the cap and marked cliques for arbitrary K defects.

A mark with A_z=1 and B_z=0 is called universal-eligible for the edge-count optimization; a mark with A_z=1 and B_z>0 can service at most one active singleton, which must have weight at least B_z. If neither is universal-eligible, active components inject into the marks with A_z=1, with each assigned weight >=B_z. There are at most two active components. This proves an exact sharp upper bound at fixed q,r,f,k and counts (A_a,B_a),(A_b,B_b), when r>=q+2:

    M_max = f(r-m) + max [sum_i w_i^2 + sum_(i active) w_i],

where the maximum is over positive weights summing to m. If some mark is universal-eligible, take every component active. Otherwise choose a subset of the eligible marks, assign distinct active components to them with w_i>=B_z, and take no other active components. The empty choice is always allowed. If m=0, T=1 and M_max=fr; if m>0 then 1<=k<=m. Invalid counts or other T are impossible.

Necessity: forced rows have at most f(r-m) edges to the forced matched and unmatched columns. Free rows cannot meet those columns. Internal free component edges are at most sum w_i^2. The single-row star into active blocks contributes at most their total weight. Singleton-cut service gives precisely the assignment restrictions above.

Sharpness, including the global property (P): fill the forced block and each free SCC internally. Use no other cross-component edges except all edges of one forced row u into the chosen active columns. Choose the assigned marks to have sole forced defect u and their free Q defects confined to the assigned block, or none for a universal-eligible mark. Nonassigned marks can take arbitrary allowed Q defect counts. Both marks miss all r-q unmatched K vertices and no free K vertices. Every mark has its required Q defect counts. In any active cut, a servicing assigned mark has its free Q defects excluded from that cover; universal-eligible marks service every active cut. All edge-free cuts satisfy (i). The cap is exact, and no maximum clique can contain a mark: each mark misses at least two unmatched K vertices, so an independent set in D avoiding its defects has size at most q<=r-2, by the fixed matching and exclusion of all unmatched vertices. Thus all maximum cliques are unmarked and (P) holds. This attains every displayed extremal cap, not merely a relaxation of base cuts. It does NOT assert the constructed graphs have the golden root.

## 4. Closed formula (no SCC enumeration)

If m>0 and a universal-eligible mark exists,
    M_max = f(r-m)+(m-k+1)^2+(k-1)+m.

Otherwise pick s<=min(k,2) eligible marks with positive B values. Assign the first s components to them. Set L_i=B_z for these and L_i=1 for all other components. Discard sum L_i>m. Put Delta=m-sum L_i and alpha_i=1 for the assigned components, 0 otherwise. The maximum for this choice is
    sum_i (L_i^2+alpha_i L_i) + Delta^2 + Delta max_i (2L_i+alpha_i).
Then maximize over the (at most four) subsets of eligible marks and add f(r-m).

Proof: write w_i=L_i+d_i, d_i>=0, sum d_i=Delta. The variable part is sum d_i^2+sum (2L_i+alpha_i)d_i, bounded by Delta^2+Delta max(2L_i+alpha_i). Putting all Delta on a maximizing index attains equality. The same argument with all L_i=1 gives the universal case. This replaces the previous exponential abstract SCC search in the forced-defect branch by a closed form.

At r=13,q=8, both marks with (A_z,B_z)=(1,1) (each has Q-degree six), examples:
| f | k | T | sharp M cap |
|---:|---:|---:|---:|
|1|3|8|39|
|2|3|8|37|
|2|4|16|30|
|3|3|8|39|
|4|2|4|50|

If f>max(d_a,d_b), where d_z is Q-degree, both marks necessarily hit forced Q. Moreover, if k>=2, forced-to-free arcs are impossible: an eligible mark has B_z=q-d_z-1>=m, so all free Q vertices must be defects, which cannot fit in one proper component. Hence M<=f(r-m)+(m-k+1)^2+k-1. In particular any non-power-of-two T forces at least one mark adjacent to every forced Q vertex. For the actual order-23 remaining high-degree families, this gives a strong dichotomy by forced-mark adjacency; it does not duplicate the existing degree-pair exclusions.

## 5. Reproduction and limits

[Python replay](../sims/mark_cut_agent3.py), exact tested Git blob 94959d447662c91a3360c866e7872ec9e4473983. Standard-library only, run with assertions enabled:
    python3 mark_cut_agent3.py
The 16,302 formula comparisons agree; all 185,811 fixed-diagonal small graph/Q-mark mask cases for q<=3,r=q+2 give the exact predicted extrema on all 52 feasible keys. The bounded-witness and full-cover tests independently agree with literal independent-set enumeration on 1,500 seeded graphs, including marked maximum cliques and arbitrary K defects. These are diagnostics, not the proof of completeness.

[Lean scalar and combinatorial core](../sims/MarkCut3.lean), tested blob dc53f71dabbe3fa46b2b10b2f0167f953c5a121c, Lean 4.36.0-rc2 with warningAsError. Nine declarations pass; five are axiom-free, the other four use only standard axioms (propext, Quot.sound, Classical.choice). The full graph/Hall argument and bounded-witness algorithm are analytic, not claimed end-to-end formalized.

Next: use the exact obstruction patterns and forced-defect dichotomy in the r13,q8,L8 coefficient model, or search for a smaller witness. The conditional unrestricted minimum interval remains 23–27. No new count, independent review and scoped external priority pending.
