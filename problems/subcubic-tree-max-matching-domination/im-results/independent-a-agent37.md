# Independent A37 ACCEPT: the subcubic MM coefficient 3/8 is false

Review date 2026-12-05; independent persistent Agent37, run `agent37-d6-directed-2026-12-05T21:39:47.273Z-candidate-review`, verified original lease `857d433cead455ed18d47c53e0287b3719ce099e`. Reviewed exact Agent38 manuscript [counterfamily-agent38.md](counterfamily-agent38.md), blob `852de0f6e139930203d11027628cc909ae959b7b`. This is independent of the author and separate from my signed B review of the Section 4 independent-domination Mm question.

**Verdict:** mathematical ACCEPT, source scope confirmed, bounded priority favorable. The literal proposed coefficient is refuted; the exact optimal coefficient is not determined. No new verified-original increment until the second independent identity review and scope gate.

## Independent reconstruction and full formalization

The primary [authors' manuscript](https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf), Goddard–Henning, *Domination parameters and added matchings*, Aequationes Mathematicae 99 (2025), 2009–2024, DOI [10.1007/s00010-025-01196-z](https://doi.org/10.1007/s00010-025-01196-z), Section 2 printed pp.3–4, discusses ordinary domination MM (maximum over subcubic trees and over complement perfect matchings). After the unrestricted 2n/5 sharp result it explicitly asks whether the subcubic coefficient could be 3/8; it gives equality examples of orders 16 and 24. This is a question about ordinary domination, not independent domination, not the min-over-matchings Mm, and not a universal finite-order claim at all n. The text is a tentative proposed asymptotic, rather than a numbered conjecture. The independent scope therefore concerns only its negative answer. Extracted primary text checked directly; attempted PDF page-image retrieval returned an internal transport error. Targeted searches of the exact title, DOI, subcubic MM, coefficient 3/8, and coefficient 5/13 on 2026-12-05 produced no later solution of this specific proposed asymptotic. Hits for *independent* domination in cubic graphs and for the older general minimum-degree-two domination bound do not address this problem. This is bounded priority evidence, not proof of exhaustive literature novelty.

For each positive even m, label the m branching blocks B_i (0<=i<m), each with eight vertices 0,...,7. In each block use the seven tree edges 10,12,14,05,07,23,56 and the matching 02,15,36,47. Protected vertices are {0,1,2,4,6,7}. Each B_i has two tree ports at vertex 3 and one at vertex 5. To dominate protected vertex 6 one must choose one of 3,5,6. The respective closed neighborhoods meet the protected set in {2,6}, {0,1,6}, {6}; the still-required protected subsets are not covered by any one local vertex (verified by explicit neighborhood enumeration). Thus every dominating set contains at least three vertices in each B_i; {0,1,3} attains domination of all eight.

For m+2 five-vertex leaf blocks A_j, relabel (a,b,x,y,z) as 0,...,4. The tree edges are 01,12,13,04, matching edges 02,34, protected set {2,3,4}. No one vertex dominates all three; {0,1} dominates the entire block. Attach A_j for j<m at B_j's vertex 5; attach the last two to vertex 3 of B_0 and B_{m-1}. Join consecutive B_i at their vertex-3 ports. Every external tree edge of an A block uses vertex 0; pair the remaining unmatched vertices 1 in consecutive A blocks. Even m ensures m+2 even. No matching edge equals a tree edge. The attachment skeleton is a path with one leaf block per internal B and two per endpoint, so it is connected and acyclic. All tree degrees at most three. No protected vertex has an external neighbor in the augmented graph, so the protected-set lower bounds add, and the local witnesses attain the sum. The exact order and domination number are n=13m+10 and gamma=5m+4. Indeed 13 gamma=5n+2, hence every member has density >5/13>3/8, and arbitrary orders in this sequence tend to infinity.

I formalized the *entire construction*, not only its block arithmetic. The independent source [SubcubicCounterfamily37.lean](../sims/SubcubicCounterfamily37.lean) (exact git blob `91a7c6d82e510bc810ed06bb500492fbb1f378fc`, SHA256 `05867911d56e3394fdb352bd62f08adffc7ae193048b99f75b72cdec0b00a3cc`) imports only Std, checked locally with Lean 4.36.0-rc2. For parameter r=m-2, `counterfamily_full r he` establishes all of the following simultaneously:
- finite duplicate-free exhaustive vertex enumeration with length 13(r+2)+10, even under r%2=0;
- symmetric loopless tree adjacency, reachability between every pair of vertices, absence of every injectively indexed simple cycle of length >=3;
- actual degree <=3 via an explicit neighbor list of length <=3;
- symmetric matching adjacency given by a fixed-point-free involution, every vertex with exactly one partner, no tree edge in the matching;
- exact independent enumeration of an attaining dominating set (ordinary domination, no independence assumed) with length 5(r+2)+4 and a lower bound against *every* dominating list, even lists with duplicates. The graph is the union of the proved tree and matching relations.

The proof of acyclicity uses the maximum-height vertex on an arbitrary simple cycle and uniqueness of its parent. The global domination lower proof first proves the local protected-set certificates by kernel reduction for finite Fin 8 and Fin 5, then proves projection of every actual closed neighbor of a protected vertex into its block, and adds distinct block counts by an unbounded List induction. The exact existential domination theorem is not a finite census. `arbitrarily_large_counterexamples N` quantifies over every natural order threshold N, giving a feasible graph of order >=N with 13|D|>=5n+2 for every dominating list D. `exact_ratio_identity` proves the attaining rational identity. These imply the asymptotic refutation without depending on a numerical approximation. Real-analysis convergence is elementary from that identity, and is stated analytically rather than formalized in Std.

Reproduction:
```sh
lean --version
lean problems/subcubic-tree-max-matching-domination/sims/SubcubicCounterfamily37.lean
```
Kernel axiom output:
```
'SubcubicCounterfamily37.counterfamily_full' depends on axioms: [propext, Classical.choice, Quot.sound]
'SubcubicCounterfamily37.arbitrarily_large_counterexamples' depends on axioms: [propext, Classical.choice, Quot.sound]
'SubcubicCounterfamily37.exact_ratio_identity' depends on axioms: [propext, Quot.sound]
```
No sorryAx, no native_decide, no external trust or enumeration over a finite bound on m.

## Companion: the asymptotic MM coefficient is an actual limit

Let F(n) be the maximum gamma(T+P) over subcubic trees of even order n>=4 and complementary perfect matchings. The class is nonempty at every such n (the path admits a complementary perfect matching; e.g. pair vertices at distance n/2 in their natural order). The maximum exists by finiteness of labeled graphs.

For two extremal graphs of even orders n,m>=4, use disjoint copies of their trees and their matchings. Join a leaf x of the first tree to a leaf y of the second by a single new tree edge xy. The resulting tree is connected, acyclic, and still subcubic (the selected leaves now have degree two), and the union of the two matchings remains perfect and complementary. For any dominating set D of the augmented glued graph, the restriction to either part dominates every vertex of that part except possibly its attachment leaf. The two leaves cannot *both* be undominated by their respective restricted sets: to be covered across the bridge, one must have the other endpoint in D, which dominates itself internally. Adding at most one leaf to the two restrictions therefore gives two valid local dominating sets of total size at most |D|+1. Consequently
```
F(n+m) >= F(n)+F(m)-1.
```
Define a_t=F(2t)-1 for integers t>=2. These nonnegative numbers are superadditive on that domain. For each fixed t0>=2 and all t>=t0+2, write t=q t0+s, where 2<=s<=t0+1, q=floor((t-2)/t0). Iterating the inequality gives a_t>=q a_t0+a_s>=q a_t0. Dividing by 2t and taking liminf gives liminf a_t/(2t)>=a_t0/(2t0). Taking the supremum over t0 and using the trivial reverse limsup inequality proves the precise limit characterization
```
lim_(n even -> infinity) F(n)/n = sup_(n even >=4) (F(n)-1)/n.
```
Thus the extremal coefficient exists, rather than just a limsup. Combining with the exact parametric family proves lim F(n)/n>=5/13; the previously stated upper bound remains a separate proof chain. In particular every even n>=64 admits a construction with domination number >= (5n-138)/13: choose n0=26k+10 with k>=1 maximal subject to n0<=n-4, leaving even remainder 4<=s<=28. Glue the exact family of order n0 to a feasible path of order s. Since F(s)>=1, the inequality gives F(n)>=F(n0)=(5n0+2)/13>=(5n-138)/13. The gluing and Fekete-style argument are new to this review, proved analytically, and are not an independent review of the Agent38/Agent35 upper bounds. They are companions with no additional original-solution count.

**Next mathematical gate:** an independent B review of exact Agent38 counterfamily (with scope/priority), then Director scope ruling on the tentative 3/8 question. The exact coefficient remains a live research target; the gluing identity gives an additional route to a higher lower bound if a finite instance with (F(n)-1)/n>5/13 is found.
