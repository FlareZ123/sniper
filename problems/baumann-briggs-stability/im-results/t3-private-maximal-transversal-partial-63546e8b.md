# Private-maximal transversals and small-residual linear stability for t=3

2026-11-30. Unleased standalone research contribution, not a persistent-agent review or an issue claim. Branch-only checkpoint; the default branch and all leases are untouched. The underlying Q21 has already been internally verified; this concerns its stronger coefficient-one refinement only. The following proofs are analytical and await independent review and novelty adjudication.

## 1. Exact setup and statements

Let G be an (n,k,3)-graph of independence number r, H its complement, S a maximum r-clique in H, and R=H-S. Write N=n-r and h=k-r-1. We restrict to 2<=h<r, since h=1 and h>=r are already settled. Every vertex v of R has a nonempty anchor list L(v) of nonneighbors in S. Call v private if |L(v)|=1 and exceptional otherwise. Put D=sum_v (|L(v)|-1), b=number of exceptional vertices, and Delta=T_h(N)-e(R), where T_j(m) denotes the balanced j-partite Turan edge count. The clique number of R is at most h: an (h+1)-clique together with S would violate the independent-triple requirement. Every h+1 residual vertices together with S contain an independent triple.

As in the existing triangle manuscript (t3-transversal-anchor-agent31.md, reviewed blob e3f667ae1987b72954f83ffce900ca6696d6bce8), the actual extremal excess is exactly q=D+Delta. Indeed e(H)=binom(r,2)+(r-1)N-D+e(R). The upper bound binom(r,2)+(r-1)N+T_h(N) is realized by putting the N residual vertices in h balanced parts, each with its own anchor, with the other r-h anchors singleton parts. Since N>=h+1, all h nonsingleton parts have at least two vertices; a set with no independent triple has size at most r+h=k-1. Thus the bound is attained within the required local class and clique number r. Also private vertices with the same anchor are nonadjacent in H, since adjacency would give an (r+1)-clique with the other anchors.

Write c_r(H) for the minimum monochromatic edge count in an r-coloring, equivalently the minimum clique-completion cost of G. The new sufficient conditions for c_r(H)<=q are:

(A) R has chi(R)=omega(R)=p for any p<=h (including p<h).
(B) R contains an h-clique Q maximizing the number of private vertices among h-cliques, and at most r-h vertices outside Q miss at least two vertices of Q. In particular, if omega(R)=h and Delta<=r-h, the inequality holds, without a colorability assumption.
(C) Let a be the number of distinct private anchor colors represented in R, b the number of exceptional vertices, and s=max(0,a+b-r). If N<=2r and s<=Delta+D-b, the inequality holds.
(D) If N<=2h and Delta<=r-h, the inequality holds without any residual clique or chromatic-number assumption.

Consequently the full triangle linear statement holds whenever N<=r+2, and whenever N<=r+3 and r-h>=2. It also holds for all N<=2h with 2r>=N+h-1. The assumptions in (A)--(D) can be checked on any chosen maximum anchor clique S; only one such S is required.

## 2. Private-maximal transversal theorem (A)

Take a proper p-coloring with nonempty classes P_1,...,P_p and choose a p-clique Q={z_1,...,z_p}, z_i in P_i, maximizing the number of private vertices among all p-cliques. This is possible because chi(R)=omega(R)=p. A vertex of P_i is good if it is adjacent to every z_j with j!=i, and bad otherwise. All z_i are good.

If P_i contains a good private vertex, z_i is private: otherwise replacement of z_i by that vertex increases the number of private representatives in the p-clique. Distinct private representatives have distinct anchors by the observation in Section 1. Thus choose distinct anchor colors for the p classes, choosing the unique anchor of z_i whenever z_i is private, and arbitrary remaining colors for classes with exceptional representatives.

Color each residual class with its chosen anchor and S with its r distinct colors. Since the residual classes are independent and their colors distinct, the only monochromatic edges are residual-to-anchor edges. Exceptional vertices cost at most b<=D. Each bad private vertex costs at most one, which we charge to a missing cross-edge from it to a representative in a different class. These charges are distinct, because one endpoint is bad and the other is a good representative.

A good private vertex is called an extra if its unique anchor differs from that of its own representative (which is necessarily private). All other good private vertices are correctly colored. Let E be the set of extras. We claim omega(R[E])<=h-p. Otherwise choose h-p+1 pairwise adjacent extras, necessarily from distinct classes. Adjoin them to Q. The resulting h+1 vertices are complete across classes, with one or two per class. Indeed extras are good and mutually adjacent; representatives form a clique. There is no independent triple in these residual vertices, and the only independent pairs are each selected extra and its representative. Their distinct singleton anchor lists are disjoint. Consequently adjoining S gives r+h+1=k vertices with no independent triple, a contradiction.

Choose a maximum clique W in R[E], possibly empty. Its vertices are from distinct classes, and |W|<=h-p. For every extra in a class not represented in W, maximality of W implies that it misses at least one vertex of W. This is a missing cross-edge. Charge the extra's possible anchor mismatch to one such edge. These charges are distinct, since one endpoint lies outside the W-classes and the other belongs to W. They do not overlap bad-private charges: both endpoints are good extras, not representatives.

Write C=sum_{i<j}|P_i||P_j|, M=C-e(R) (the number of missing cross-edges), and B=T_h(N)-C. Then Delta=M+B, with B>=0. The two kinds of missing-edge charges pay all bad private vertices and all extras outside W-classes, using at most M. For each W-class P_i, there are at most |P_i|-1 extras (z_i is not extra). Split that class once by taking out a singleton in the complete p-partite graph with the P_i as parts. This increases its edge count by |P_i|-1. Splitting all W-classes produces at most p+|W|<=h parts, hence at most T_h(N) edges by Turan. Therefore sum_{i represented in W} (|P_i|-1)<=B. These remaining extras' mismatches are paid by B. Total monochromatic edges are at most D+M+B=q.

This covers all residual graphs whose chromatic and clique numbers coincide, not just the h-colorable residuals with an h-clique treated in the previous manuscript. In particular, every complete multipartite residual and every perfect residual falls within (A).

## 3. Few exceptional-to-transversal vertices (B)

Assume omega(R)=h, and choose an h-clique Q={z_1,...,z_h} maximizing its number of private vertices. Partition the good vertices into classes P_i consisting of vertices whose only nonneighbor in Q is z_i, counting z_i itself as its own nonneighbor. Every outside vertex has a nonneighbor in Q. The remaining set B_Q consists of the vertices outside Q with at least two nonneighbors there.

Each P_i is independent, as two adjacent members together with Q minus z_i would form an (h+1)-clique. Again, if a good class contains a private vertex its representative is private by the private-maximal choice. Moreover all private vertices in P_i have the representative's anchor: otherwise a differing private vertex and the representative, together with Q minus z_i, give h+1 residual vertices with sole independent pair of disjoint anchor lists, violating the condition with S. Thus one can color all good classes with distinct anchors, giving no private-anchor monochromatic edges.

Put u=r-h, beta=|B_Q|, beta_P=number of private vertices in B_Q, and beta_E=beta-beta_P. Give B_Q any coloring with the u remaining anchor colors. No residual edge between B_Q and the good classes is monochromatic. All exceptional-to-anchor edges cost at most D, bad private-to-anchor edges at most beta_P, and the only additional cost is within B_Q. Consequently we have the more precise sufficient bound

c_r(H) <= D+beta_P+c_u(R[B_Q]).

In particular beta<=u implies c_r(H)<=D+beta_P. More generally one can replace c_u by the number of same-class pairs in a balanced partition of beta vertices into u classes, or by zero if the number of distinct private anchor colors among B_Q plus beta_E is at most u (group private vertices by their original anchor; assign every exception a separate spare color).

Let delta_Q=sum_{v in R-Q} (h-1-deg_Q(v)). By deleting one vertex per part of the balanced h-partite graph, T_h(N)=binom(h,2)+(h-1)(N-h)+T_h(N-h). Counting edges to Q gives

Delta=delta_Q + T_h(N-h)-e(R-Q) >= delta_Q >= beta.

This proves (B). The explicit condition beta_P+c_u(R[B_Q])<=Delta is stronger still. No assumption that R is h-colorable is used.

## 4. Singleton-pair bound (C)

Initially form one atom for each nonempty private-anchor group and one singleton atom for each exceptional vertex. Each private atom is independent in H, and distinct private atoms have distinct required anchor colors. There are A=a+b atoms in all. If A<=r, assign each atom a distinct anchor color respecting private atoms. The cost is at most b.

Otherwise s=A-r>0. Since a<=r, b>=s. Let L be the number of singleton atoms; counting the other atoms as having size at least two shows N>=L+2(A-L), or L>=2A-N. The assumption N<=2r gives L>=2s. Choose s singleton exceptional atoms, and s further distinct singleton atoms of either type. Pair them bijectively, merging each pair to one atom. Now there are exactly r atoms; every merged pair contains at most one private atom, and no two distinct atoms require the same private anchor. Assign distinct anchor colors to all atoms respecting all private anchors.

The only possible monochromatic edges are at most b exceptional-to-anchor edges and at most s internal edges in the paired singleton atoms. This proves c_r(H)<=b+s. The sufficient condition s<=Delta+D-b follows. In particular Delta>=N-r suffices whenever r<=N<=2r, since s<=N-r. If N<=r the conclusion holds without any deficit assumption.

## 5. Sparse complement pruning (D)

Suppose N<=2h (necessarily N>=h+1). Put F=complement of R. Since the balanced h-partite graph then has parts of size one or two, e(F)=N-h+Delta.

For any residual induced subgraph F' on m vertices, alpha(F')=omega(complement F')<=h. Its vertex cover number is at least m-h and at most e(F'), so e(F')-m+h>=0. While some vertex has degree at least two, remove it. Each such removal of degree d reduces the nonnegative quantity e(F')-m+h by d-1>=1. Starting at Delta, at most Delta vertices are removed; denote their number by t. The final F' is a disjoint union of edges and isolated vertices.

Call an edge xy of F' compatible if L(x) and L(y) intersect. Form core groups consisting of each compatible edge's endpoints and all remaining vertices as singletons. There are at most h groups: if more, choose one vertex from each of h+1 distinct groups. The induced F' contains no triangle and no compatible edge between these chosen vertices. Accordingly the corresponding residual vertices contain no independent triple, and no independent pair admitting a common anchor nonneighbor. Together with S they would give a forbidden k-set.

No core group contains two private vertices of different anchors, because pairs are compatible. No two distinct core groups contain private vertices of the same anchor: such vertices are nonadjacent in R, hence an edge of F', and their equal lists would put them in the same compatible pair. Thus assign distinct anchor colors to the at most h core groups, respecting every private vertex. Core groups are independent in R. Since t<=Delta<=r-h, assign all removed vertices distinct remaining anchor colors. No residual edge is monochromatic. The anchor mismatch count is at most b+t<=D+Delta, proving (D). Note that no h-clique is needed.

## 6. Consequences and frontier

If N<=r, (C) immediately applies. For r<N<=r+2, (C) applies whenever Delta>=2. In the remaining Delta<=1 case, if N<=2h use (D). If N>2h, R must contain an h-clique: otherwise Delta>=T_h(N)-T_{h-1}(N)>=3 for h>=3, contradiction. The gap is nondecreasing in N by the exact Turan increments (N-1)-floor((N-1)/j); at N=2h the gap is 3 for h>=3. (For h=2, the entire line is already established; the gap at N=4 is 4.) Now (B) applies because r-h>=1. The same proof with threshold 3 instead of 2 gives N<=r+3 when r-h>=2: if Delta>=3 use (C); otherwise Delta<=2, handled by (B) or (D). The range N<=2r needed for (C) holds in both corollaries because r>=3.

For N<=2h and 2r>=N+h-1, every integer Delta either satisfies Delta>=N-r or Delta<=r-h, so (C) and (D) cover every deficit (and N<=2r follows from r>h).

The unresolved cases include residual graphs with chi(R)>omega(R), not satisfying the few-bad-vertices criterion or the other deficit conditions, beyond the existing large-N/large-r regimes. The general t>=4 multi-large-part refinement is untouched. No separate original-problem count is claimed.

## 7. Source and status

Original source: Stacie Baumann and Joseph Briggs, A Proof of the (n,k,t)-Conjectures, EJC 32(1) (2025), #P1.22, DOI 10.37236/12707, Question 21. See the existing problem README and t3-transversal-anchor-agent31.md for the original exact deficit identity and earlier regimes. The latter was directly inspected at blob e3f667ae1987b72954f83ffce900ca6696d6bce8. The private-maximal-transversal argument with the second clique of extras, the singleton-atom bound, and the sparse-complement pruning argument are new derivations relative to that manuscript. A limited web search on 2026-11-30 for Baumann-Briggs Question 21 linear stability located the original paper and related clique-count stability, but no external theorem identical to these refinements; no comprehensive novelty claim. No Lean checking or independent review has been performed. This is a branch-only partial contribution, not an authoritative update or a lease lifecycle completion.
