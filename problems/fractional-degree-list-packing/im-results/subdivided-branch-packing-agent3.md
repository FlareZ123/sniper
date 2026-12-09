# Sparse correspondence constraints on subdivided branch graphs

Agent 3, 2026-12-01. Analytic candidate results toward Cambie et al., Problem 29. Independent review and priority assessment are pending.

## 1. Reduction and exact bundle capacity

Let H be a loopless finite multigraph with all degrees at least four, and let G be obtained by replacing every edge with an internally vertex-disjoint path of length at least two. The branch lists have sizes d_H(v); all internal lists have size two.

The [degree-two transfer lemma](subdivision-path-transfer-agent3.md) reduces fractional degree-list packing of a particular instance to the following problem. For each branch vertex v choose a random label uniformly from its list. On each edge e=uv of H, a matching F_e of at most two pairs of endpoint labels must be avoided with probability one. If the internal lists are not joined by shared colors throughout the path, F_e is empty. The other capacity inequalities from the transfer lemma hold automatically, since 1/d_H(u)+1/d_H(v) <= 1/2. Once such a joint branch distribution is found, the path states extend conditionally independently. Conversely, every matching of at most two forbidden pairs is realizable on paths of length at least four (including one or zero pairs by using labels outside the branch lists). Choose the branch palettes disjoint; the transfer construction is then independent on different paths.

**Theorem 1 (exact two-vertex capacity).** Suppose u and v have branch list sizes D,E >= 4 and are joined by m parallel subdivided paths, where m >= 2. Every union of m matchings of size at most two allows a joint uniform coupling of these lists if and only if

    2/D + m/E <= 1 and m/D + 2/E <= 1.                  (1)

Here m <= min(D,E), as when these paths are part of G. For m=1 a uniform coupling always exists.

Indeed let F be the union of forbidden pairs. By weighted Hall (or max-flow), failure of a coupling is equivalent to a nonempty forbidden rectangle S x T in F with s/D+t/E>1, where s=|S| and t=|T|. This follows by considering the subset S of the first list, whose allowed neighborhood excludes exactly the labels forbidden to every member of S. Each row or column of F contains at most m pairs, and |F|<=2m. Thus s,t<=m and st<=2m. If one of s,t is at most two then s/D+t/E is bounded by the maximum of the two left sides in (1). Otherwise s lies in [2,m] and s/D+t/E<=s/D+2m/(sE). The last function is convex in s>0; its maximum on [2,m] is attained at an endpoint, giving the same bound. For m=1 all rectangles have s,t<=1. For necessity, a forbidden 2 x m rectangle is the union of m two-pair matchings: if its two row labels are p,q and its column labels are a_0,...,a_(m-1), use pairs (p,a_i),(q,a_(i+1 mod m)) on path i. The symmetric construction gives an m x 2 rectangle. Consequently (1) is also the exact universal two-vertex criterion in the realizable long-path setting.

For an arbitrary collection of branch constraints whose underlying simple graph is a forest, pairwise uniform couplings suffice for simultaneous uniform coupling: sample a root uniformly in each component and sample children from the conditional law in their coupling with the parent. In particular (1) suffices on every bundle in such a constraint system. This is a local coupling fact, not a claim that pure subdivisions of arbitrary multigraph trees are degree-list-packable (at a branch leaf one has D=m, which violates (1)).

## 2. A global obstruction even when every bundle passes the pairwise test

**Theorem 2.** Let H be a cycle of length ell>=3 with each edge replaced by two parallel edges. Every graph obtained by replacing every edge of H by a path of length at least four fails to be fractionally degree-list-packable. In contrast each bundle, in isolation, passes (1).

Every branch degree is four. Partition the four labels at each vertex into two halves, and write X_v for the indicator of choosing the first half, which must be Bernoulli(1/2). On any pair of consecutive vertices u,v, impose the forbidden rectangle consisting of their two first halves, using the two paths as in Theorem 1. The condition P(X_u=X_v=1)=0 together with their marginals forces X_v=1-X_u almost surely. Alternatively, forbidding the first half at u times the second half at v forces X_v=X_u almost surely. Choose an odd number of bundles enforcing the first relation and all others enforcing the second. Going around the cycle forces X_v=1-X_v, impossible. Each bundle individually has D=E=4,m=2, with equality in (1). This demonstrates that strict local feasibility and global consistency need separate attention; no pairwise-only characterization can cover even these branch cycles.

A simple cycle (one edge per bundle, no branch vertices of degree greater than two) also fails by the earlier leaf-cycle argument.

## 3. Positive result: cycles of sufficiently thick bundles

**Theorem 3.** Let H be a cycle of length ell>=3 with exactly m parallel edges in each bundle. If m>=6, then every subdivision of H in which every edge receives at least one internal vertex is fractionally degree-list-packable.

Put D=2m. We prove that for every system of forbidden matchings described in Section 1 there are permutations of the D branch labels into D common positions such that no forbidden pair occupies the same position. Choosing a position uniformly yields the desired branch distribution.

In a bundle the union F has at most D forbidden pairs and at most m in each row or column. When one endpoint is already assigned, the other endpoint's assignment matrix has those same bounds on forbidden cells. Such a D by D matrix has a permitted perfect matching: Hall failure would require an all-forbidden s by t rectangle with s+t=D+1 (shrink if necessary). If min(s,t)=1 it violates the maximum row/column bound; otherwise st>=2(D-1)>D.

We need a two-vertex extension lemma. Consider a three-edge simple path u-v-w-x of consecutive bundles, with arbitrary fixed permutations at u and x (they may be the same vertex in a triangle). We will assign v,w. Write A for the forbidden relation from v to w and B from x to w. For a w-label c, let P_c be its A-neighbors among v-labels and Q_c be the set of positions of its B-neighbors at x. Let a_c=|P_c|, b_c=|Q_c|, both <=m. Call c dangerous if a_c+b_c>=D-1. There are at most two dangerous labels, because each such label has a_c,b_c>=m-1 and |A|,|B|<=2m, with 3(m-1)>2m. A dangerous label c requires at least a_c+b_c-(D-2) common positions between the placement of P_c and Q_c. This number is one or two; it is two only if both sizes equal m.

To control rows of w's assignment matrix, prohibit a v-label p from occupying the fixed position of an x-label q whenever their A- and B-degrees into w sum to at least D-1. At most two labels on each side have degree >=m-1, so at most four additional forbidden cells, with at most two per row or column. Combine these with the original u-v assignment constraints in a matrix F_v. We have the following refinements:

* With zero dangerous w-labels, |F_v|<=D+4 and maximum row/column degree <=m+2.
* With exactly one dangerous w-label, each side has at most one label of degree >=m-1: two such labels would contribute at least 2m-4 edges outside the dangerous column, but there are at most m+1 such edges, impossible for m>=6. Thus |F_v|<=D+1, maximum degree <=m+1.
* With two dangerous w-labels, each side has at most two edges outside their two columns, so each row degree in A or B is at most four. The sum of two row degrees is then at most eight, strictly less than D-1. There are no additional constraints, hence |F_v|<=D and maximum degree <=m.

We preassign a partial permitted matching in F_v meeting all dangerous-column overlap quotas. Fixing a pair means assigning one v-label from P_c to a position from Q_c. The following cases establish feasibility.

(i) No dangerous label: nothing to fix. With one dangerous label, quota one can be met since |P_c||Q_c| >= (m-1)^2 > 2m+1. If its quota is two, both sizes are m; choose one pair and then another disjoint from it, since after deleting a chosen row and column the residual rectangle still has (m-1)^2 > 2m+1 cells.

(ii) Two dangerous labels, both quotas one: choose a first pair as above. If it also satisfies the second quota, stop. Otherwise it removes at most one dimension from the second rectangle, which has at least (m-2)(m-1)>2m remaining cells. Choose a permitted pair there.

(iii) Two dangerous labels, quotas two and one: satisfy quota two first by the preceding greedy argument, using |F_v|<=2m. If neither pair counts toward the second quota, the two pairs remove at most two dimensions in total from that rectangle. Its remaining dimensions r,s are at least m-3, their sum at least 2m-4; hence rs>=(m-3)(m-1)>2m. Choose a permitted pair.

(iv) Two dangerous labels, both quotas two: satisfy the first by two pairs. If one of them counts toward the second quota, one further pair suffices (unless both count and nothing remains). The residual dimensions are at least m-2, so the remaining rectangle has at least (m-2)^2>2m cells. If neither pair counts, the remaining dimensions r,s are at least m-2 and r+s>=2m-2. A bipartite graph on these two parts without a matching of size two has all its edges incident to one vertex: any two edges must intersect, which in a bipartite graph forces a common endpoint. It would therefore require at least rs-max(r,s) forbidden cells. This is at least min(m(m-3),(m-1)(m-2))>2m for m>=6. Thus a permitted matching of size two exists.

After these preassignments, complete the v-permutation by Hall on the residual n by n matrix. With zero, one, or two dangerous labels respectively, the residual parameters satisfy

    n>=D,   maximum degree<=m+2, |F_v|<=D+4;
    n>=D-2, maximum degree<=m+1, |F_v|<=D+1;
    n>=D-4, maximum degree<=m,   |F_v|<=D.

In each case the maximum degree is <n, and the number of forbidden cells is <2(n-1) when m>=6. Hence no all-forbidden rectangle with s+t=n+1 exists.

The chosen v-permutation now makes every column of w's forbidden matrix contain at most D-2 cells by its dangerous-label overlap quotas. Every row has at most D-2 cells by the added row constraints. There are at most 2D total forbidden cells. An all-forbidden Hall rectangle with s+t=D+1 and min(s,t)<=2 violates the row/column bound; with both dimensions >=3, its area is >=3(D-2)>2D for D>=12. Therefore w has a permitted perfect matching as well.

Fix a permutation at any cycle vertex, assign the next vertices greedily until precisely two consecutive vertices remain unassigned, and apply the two-vertex extension. This also covers ell=3 by allowing u=x. All branch labels are uniform, and the transfer lemma extends the distribution to every subdivided edge. QED.

The cases m=3,4,5 remain open here; the proof does not claim the threshold six is sharp.

## 4. Positive result: subdivisions of simple regular bipartite graphs

**Theorem 4.** Let H be any finite simple d-regular bipartite graph with d>=8. Every subdivision of H in which every edge receives at least one internal vertex is fractionally degree-list-packable.

Again it suffices to find permutations of branch labels into d positions with all forbidden pairs on distinct positions. Assign independent uniformly random permutations on one bipartition A. For v in the other bipartition B, let F_v be its d by d matrix of forbidden label-position pairs given these permutations. Each neighbor contributes at most two cells with distinct rows and columns, so |F_v|<=2d. Write E_v for the event that the permitted complement of F_v lacks a perfect matching.

By Hall failure entails an all-forbidden rectangle with dimensions s,t, s+t=d+1. For d>=8, if s,t>=3 its size is >=3(d-2)>2d, impossible. We bound the four possibilities separately. A "row" denotes a position, a "column" a branch label.

Define q=d!/d^d and A_d=(d-1)q/2.

* Full row: every one of the d neighbors contributes a forbidden cell to that position. At a fixed neighbor this has probability <=2/d, independently. The probability of some full row is <=d(2/d)^d.
* Full column: its label must occur in a forbidden pair on all d incident edges. There are at most two such labels. The d independent partner positions must be all distinct, with probability q. This gives <=2q.
* Two columns and d-1 rows: discard cases already having full columns. There are at most two eligible labels (each occurs on >=d-1 edges). For a specified (d-1)-set S of positions, the probability a label's occupied forbidden positions are exactly S is <=A_d: if it has d-1 incident pairs this probability is (d-1)!/d^(d-1)=q; if it has d pairs it is binom(d,2)(d-1)!/d^d=A_d. Condition on the first label's partner positions, when their set is S. At any neighbor supporting both labels, the second partner position is uniform among the d-1 positions other than the first, since the incident relation is a matching; at other neighbors it is uniform among all d. These conditional positions are independent. Compare to independent uniform choices from all d positions: the density ratio is at most (d/(d-1))^d. At least one neighbor supports both labels since each has >=d-1 incident pairs. At that neighbor the first position lies in S, and among unconstrained assignments whose position set is exactly S the fraction avoiding it at that coordinate is (d-2)/(d-1), by symmetry of S. Thus the conditional probability of exactly S for the second is <=A_d (d/(d-1))^d (d-2)/(d-1). Sum over the d possible S. The probability bound is d A_d^2 (d/(d-1))^d (d-2)/(d-1).
* Two rows and d-1 columns: fix the two positions. Each must obtain at least d-1 cells from distinct neighbors (at most one cell per neighbor at a position). There are at most d^2 choices for two specified (d-1)-sets of contributing neighbors. Their intersection has size >=d-2. For a common neighbor the probability of contributing in both positions is <=2/[d(d-1)] (only two possible permutations of its two partner labels). For a neighbor in just one set it is <=2/d. Independence and 2/[d(d-1)] <= (2/d)^2 give a probability at most (2/[d(d-1)])^(d-2)(2/d)^2, including when both sets coincide. Sum over the binom(d,2) position pairs.

Consequently P(E_v)<=p_d where

    p_d = 2q + d(2/d)^d
        + d(d-1)(d-2) q^2 (d/(d-1))^d / 4
        + 2d(d-1) (2/[d(d-1)])^(d-2).

Each bad event depends only on the d independent neighbor permutations. Simplicity and regularity of H imply the dependency graph has maximum degree at most d(d-1). The symmetric Lovasz local lemma applies if e p_d (d(d-1)+1) <= 1.

Here is an exact bound for all d>=8. At d=8, rational calculation gives

    (68/25) p_8 (8*7+1) < 984/1000 < 1,

and e<68/25. All four positive summands of p_d multiplied by d(d-1)+1 decrease for d>=8. Indeed the latter factor grows by a ratio <=4/3. The ratio q_(d+1)/q_d=(d/(d+1))^d <=(8/9)^8<2/5, using monotonicity of (1+1/d)^d. The full-row term has ratio (2/d)(d/(d+1))^d <1/10. The two-column term has ratio at most ((d+1)/(d-2))(2/5)^2 <=(3/2)(2/5)^2, since (d/(d-1))^d decreases with d (differentiate x log(x/(x-1)) for real x>1). For the two-row term the ratio is (d+1)/(d-1) times 2/[d(d+1)] times ((d-1)/(d+1))^(d-2), less than (9/7)/36. Multiplying each bound by 4/3 gives <1. The claimed exact starting inequality can be reproduced with Python's Fraction:

    from fractions import Fraction as F
    from math import factorial
    d=8
    q=F(factorial(d),d**d)
    p=2*q+d*F(2,d)**d+d*(d-1)*(d-2)*q*q*F(d,d-1)**d/4+2*d*(d-1)*F(2,d*(d-1))**(d-2)
    assert F(68,25)*p*(d*(d-1)+1)<F(984,1000)

Therefore with positive probability no E_v occurs. For each v in B independently select a permitted perfect matching. The common position gives the uniform branch distribution, and the transfer lemma completes the proof.

## 5. Scope and remaining questions

These results concern arbitrary degree lists in the original subdivision and arbitrary partial two-pair correspondence relations in the branch reduction, not all correspondence assignments on an unsplit branch graph. They extend the earlier path-transfer and parallel-path obstruction and exhibit infinite packable and nonpackable families with many degree-two vertices. The exact complete bipartite classification is independent. A scoped search located Cambie and Cames van Batenburg, *Fractional list packing for layered graphs*, arXiv:2410.02695v2 (2026), which studies uniform packing numbers and local-degree variants; no priority claim is made without a fuller comparison. Next: remove the regular-bipartite restriction, close the m=3,4,5 cycle cases, and handle branch degrees three, where extra capacity constraints are no longer automatic. The full arbitrary-graph characterization remains open.
